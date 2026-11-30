/// FFT / STFT analysis and spectral peak picking.
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fftea/fftea.dart';

import 'pcm_audio_frame.dart';
import 'window.dart';

/// A local maximum of a magnitude spectrum.
class SpectralPeak {
  const SpectralPeak({
    required this.frequency,
    required this.magnitude,
    required this.bin,
    required this.prominence,
  });

  final double frequency;
  final double magnitude;

  /// Fractional FFT bin after parabolic interpolation.
  final double bin;

  /// Magnitude relative to the strongest peak of the frame, 0…1.
  final double prominence;

  @override
  String toString() =>
      'SpectralPeak(${frequency.toStringAsFixed(1)}Hz, '
      '${magnitude.toStringAsFixed(3)})';
}

/// Magnitude spectrum of a single analysis window.
class SpectralFrame {
  SpectralFrame({
    required Float32List magnitudes,
    required this.fftSize,
    required double sampleRate,
    required this.timestampUs,
    required this.sequence,
  }) : magnitudes = Float32List.fromList(magnitudes),
       _sampleRate = sampleRate;

  /// Amplitude-normalized magnitudes for bins `0 … fftSize / 2`.
  final Float32List magnitudes;
  final int fftSize;
  final int timestampUs;
  final int sequence;
  final double _sampleRate;

  double get sampleRate => _sampleRate;

  double get binWidth => _sampleRate / fftSize;

  int get binCount => magnitudes.length;

  double frequencyAt(num bin) => bin * binWidth;

  int binForFrequency(double frequency) =>
      (frequency / binWidth).round().clamp(0, binCount - 1);

  double get peakMagnitude {
    var peak = 0.0;
    for (final value in magnitudes) {
      if (value > peak) peak = value;
    }
    return peak;
  }

  /// Total energy of the bins between [minFrequency] and [maxFrequency].
  double bandEnergy(double minFrequency, double maxFrequency) {
    final start = binForFrequency(minFrequency);
    final end = binForFrequency(maxFrequency);
    var sum = 0.0;
    for (var bin = start; bin <= end && bin < binCount; bin++) {
      sum += magnitudes[bin] * magnitudes[bin];
    }
    return sum;
  }

  /// Amplitude-weighted spectral centroid in Hz, useful for timbre hints.
  double get spectralCentroid {
    var weighted = 0.0;
    var total = 0.0;
    for (var bin = 0; bin < binCount; bin++) {
      final magnitude = magnitudes[bin];
      weighted += bin * binWidth * magnitude;
      total += magnitude;
    }
    return total == 0 ? 0 : weighted / total;
  }

  /// Finds prominent local maxima, refined with parabolic interpolation.
  List<SpectralPeak> findPeaks({
    double minFrequency = 40,
    double maxFrequency = 5000,
    double thresholdRatio = 0.12,
    double minMagnitude = 0.002,
    int maxPeaks = 12,
    double minSeparationHz = 15,
  }) {
    if (binCount < 3) return const [];
    final start = binForFrequency(minFrequency);
    final end = math.min(binForFrequency(maxFrequency), binCount - 2);
    if (end <= start) return const [];

    var frameMax = 0.0;
    for (var bin = start; bin <= end; bin++) {
      final value = magnitudes[bin];
      if (value > frameMax) frameMax = value;
    }
    if (frameMax < minMagnitude) return const [];
    final threshold = math.max(frameMax * thresholdRatio, minMagnitude);

    final candidates = <SpectralPeak>[];
    for (var bin = math.max(1, start); bin <= end; bin++) {
      final previous = magnitudes[bin - 1];
      final current = magnitudes[bin];
      final next = magnitudes[bin + 1];
      if (current < threshold || current < previous || current < next) {
        continue;
      }
      if (current == previous && current == next) continue;

      final denominator = previous - 2 * current + next;
      var shift = 0.0;
      if (denominator.abs() > 1e-12) {
        shift = 0.5 * (previous - next) / denominator;
        shift = shift.clamp(-0.5, 0.5);
      }
      final refinedBin = bin + shift;
      final refinedMagnitude = current - 0.25 * (previous - next) * shift;
      candidates.add(
        SpectralPeak(
          frequency: refinedBin * binWidth,
          magnitude: refinedMagnitude,
          bin: refinedBin,
          prominence: refinedMagnitude / frameMax,
        ),
      );
    }

    candidates.sort((a, b) => b.magnitude.compareTo(a.magnitude));
    final selected = <SpectralPeak>[];
    for (final candidate in candidates) {
      final tooClose = selected.any(
        (peak) =>
            (peak.frequency - candidate.frequency).abs() < minSeparationHz,
      );
      if (tooClose) continue;
      selected.add(candidate);
      if (selected.length >= maxPeaks) break;
    }
    selected.sort((a, b) => a.frequency.compareTo(b.frequency));
    return selected;
  }

  @override
  String toString() =>
      'SpectralFrame($fftSize bins@${binWidth.toStringAsFixed(1)}Hz)';
}

/// Chunked short-time Fourier transform with hop support.
class SpectrumAnalyzer {
  SpectrumAnalyzer({
    required this.fftSize,
    required this.hopSize,
    this.window = WindowFunction.hann,
    this.sampleRate = 44100,
  }) : assert(fftSize > 1),
       assert(hopSize > 0),
       _fft = FFT(fftSize),
       _window = window.coefficients(fftSize),
       _windowSum = _sum(window.coefficients(fftSize));

  final int fftSize;
  final int hopSize;
  final WindowFunction window;

  /// Sample rate used by [analyzeSamples], which has no frame to read it from.
  final int sampleRate;

  final FFT _fft;
  final Float64List _window;
  final double _windowSum;

  int get binCount => fftSize ~/ 2 + 1;

  /// Analyzes [frame]; produces one spectrum per hop, zero-padding the tail.
  List<SpectralFrame> analyze(PcmAudioFrame frame) {
    final samples = frame.samples;
    if (samples.isEmpty) return const [];

    final result = <SpectralFrame>[];
    var start = 0;
    var index = 0;
    while (start < samples.length) {
      final chunk = Float64List(fftSize);
      final available = math.min(fftSize, samples.length - start);
      for (var i = 0; i < available; i++) {
        chunk[i] = samples[start + i];
      }
      final offsetUs = (start * 1000000 / frame.sampleRate).round();
      result.add(
        _transform(
          chunk,
          sampleRate: frame.sampleRate.toDouble(),
          timestampUs: frame.timestampUs + offsetUs,
          sequence: frame.sequence * 1000 + index,
        ),
      );
      index++;
      if (start + fftSize >= samples.length) break;
      start += hopSize;
    }
    return result;
  }

  /// Transforms exactly one window of [samples] (padded when shorter).
  SpectralFrame analyzeSamples(
    Float32List samples, {
    int timestampUs = 0,
    int sequence = 0,
    int? sampleRate,
  }) {
    final chunk = Float64List(fftSize);
    final count = math.min(fftSize, samples.length);
    for (var i = 0; i < count; i++) {
      chunk[i] = samples[i];
    }
    return _transform(
      chunk,
      sampleRate: (sampleRate ?? this.sampleRate).toDouble(),
      timestampUs: timestampUs,
      sequence: sequence,
    );
  }

  SpectralFrame _transform(
    Float64List chunk, {
    required double sampleRate,
    required int timestampUs,
    required int sequence,
  }) {
    for (var i = 0; i < fftSize; i++) {
      chunk[i] *= _window[i];
    }
    final spectrum = _fft.realFft(chunk);
    final raw = spectrum.magnitudes();
    final bins = Float32List(binCount);
    final scale = _windowSum == 0 ? 1.0 : 2 / _windowSum;
    for (var bin = 0; bin < binCount; bin++) {
      bins[bin] = (raw[bin] * scale).toDouble();
    }
    return SpectralFrame(
      magnitudes: bins,
      fftSize: fftSize,
      sampleRate: sampleRate,
      timestampUs: timestampUs,
      sequence: sequence,
    );
  }

  static double _sum(Float64List values) {
    var sum = 0.0;
    for (final value in values) {
      sum += value;
    }
    return sum;
  }
}

/// Streaming short-time Fourier transform.
///
/// Keeps an internal buffer across calls so consecutive [process] calls produce
/// a spectrum every [hopSize] samples without losing phase alignment.
class Stft {
  Stft({
    required this.fftSize,
    required this.hopSize,
    this.window = WindowFunction.hann,
    this.sampleRate = 44100,
  }) : assert(fftSize > 1),
       assert(hopSize > 0),
       _analyzer = SpectrumAnalyzer(
         fftSize: fftSize,
         hopSize: hopSize,
         window: window,
         sampleRate: sampleRate,
       );

  final int fftSize;
  final int hopSize;
  final WindowFunction window;
  final int sampleRate;
  final SpectrumAnalyzer _analyzer;

  final List<double> _pending = <double>[];
  int _nextTimestampUs = 0;
  int _sequence = 0;

  /// Appends [samples] and returns every complete analysis window.
  List<SpectralFrame> process(
    Float32List samples, {
    int timestampUs = 0,
    bool replaceTimestamp = true,
  }) {
    if (replaceTimestamp || _pending.isEmpty) {
      _nextTimestampUs = timestampUs;
    }
    _pending.addAll(samples);
    final frames = <SpectralFrame>[];
    while (_pending.length >= fftSize) {
      final windowSamples = Float32List.fromList(
        _pending.sublist(0, fftSize),
      );
      frames.add(
        _analyzer.analyzeSamples(
          windowSamples,
          timestampUs: _nextTimestampUs,
          sequence: _sequence++,
          sampleRate: sampleRate,
        ),
      );
      _pending.removeRange(0, hopSize);
      _nextTimestampUs += (hopSize * 1000000 / sampleRate).round();
    }
    return frames;
  }

  /// Discards buffered samples and resets the sequence counter.
  void reset() {
    _pending.clear();
    _nextTimestampUs = 0;
    _sequence = 0;
  }

  int get bufferedSampleCount => _pending.length;
}

/// Removes spectral peaks that are likely harmonics of stronger lower peaks.
///
/// Used by the polyphonic engine to avoid reporting a fifth above a note as a
/// separate pitch when it is just the 3rd harmonic of the fundamental.
List<SpectralPeak> suppressHarmonics(
  List<SpectralPeak> peaks, {
  double toleranceCents = 45,
  double strengthRatio = 0.3,
}) {
  final sorted = List<SpectralPeak>.of(peaks)
    ..sort((a, b) => b.magnitude.compareTo(a.magnitude));
  final kept = <SpectralPeak>[];
  for (final candidate in sorted) {
    var harmonic = false;
    for (final stronger in kept) {
      if (stronger.frequency >= candidate.frequency * 0.9) continue;
      if (stronger.magnitude < candidate.magnitude * strengthRatio) continue;
      final ratio = candidate.frequency / stronger.frequency;
      final nearest = ratio.round();
      if (nearest < 2) continue;
      final cents = 1200 * (math.log(ratio / nearest) / math.ln2);
      if (cents.abs() <= toleranceCents) {
        harmonic = true;
        break;
      }
    }
    if (!harmonic) kept.add(candidate);
  }
  kept.sort((a, b) => a.frequency.compareTo(b.frequency));
  return kept;
}
