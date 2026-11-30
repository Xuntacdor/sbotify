/// Core audio value types shared by capture, DSP and detection.
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// A block of captured audio in the internal float format.
///
/// Samples are mono ([channelCount] is 1 after capture down-mixing) and
/// normalized to the −1…1 range. [timestampUs] is the capture time of the first
/// sample, so analysis results can be mapped back onto the score timeline.
class PcmAudioFrame {
  PcmAudioFrame({
    required Float32List samples,
    required this.sampleRate,
    required this.timestampUs,
    required this.sequence,
    this.channelCount = 1,
  }) : samples = Float32List.fromList(samples);

  final Float32List samples;
  final int sampleRate;
  final int channelCount;
  final int timestampUs;
  final int sequence;

  int get sampleCount => samples.length;

  bool get isEmpty => samples.isEmpty;

  /// Duration of the block in microseconds.
  int get durationUs =>
      sampleRate == 0 ? 0 : (samples.length * 1000000 / sampleRate).round();

  /// Timestamp immediately after the last sample.
  int get endTimestampUs => timestampUs + durationUs;

  double get rms => rootMeanSquare(samples);

  PcmAudioFrame copyWith({
    Float32List? samples,
    int? sampleRate,
    int? timestampUs,
    int? sequence,
    int? channelCount,
  }) {
    return PcmAudioFrame(
      samples: samples ?? this.samples,
      sampleRate: sampleRate ?? this.sampleRate,
      timestampUs: timestampUs ?? this.timestampUs,
      sequence: sequence ?? this.sequence,
      channelCount: channelCount ?? this.channelCount,
    );
  }

  @override
  String toString() =>
      'PcmAudioFrame(${samples.length} @ ${sampleRate}Hz, t=${timestampUs}us, #$sequence)';
}

/// Root mean square amplitude of [samples] (0 when empty).
double rootMeanSquare(List<double> samples) {
  if (samples.isEmpty) return 0;
  var sum = 0.0;
  for (final sample in samples) {
    sum += sample * sample;
  }
  return math.sqrt(sum / samples.length);
}

/// Largest absolute sample value.
double peakAmplitude(List<double> samples) {
  var peak = 0.0;
  for (final sample in samples) {
    final value = sample.abs();
    if (value > peak) peak = value;
  }
  return peak;
}

/// Converts a linear amplitude to decibels, flooring at [floorDb].
double amplitudeToDb(double amplitude, {double floorDb = -120}) {
  if (amplitude <= 0) return floorDb;
  final db = 20 * math.log(amplitude) / math.ln10;
  return db < floorDb ? floorDb : db;
}

/// Converts decibels back to a linear amplitude.
double dbToAmplitude(double db) => math.pow(10, db / 20).toDouble();

/// Down-mixes interleaved [channels] samples to mono.
Float32List downmixToMono(Float32List interleaved, int channels) {
  if (channels <= 1) return Float32List.fromList(interleaved);
  final frames = interleaved.length ~/ channels;
  final mono = Float32List(frames);
  for (var frame = 0; frame < frames; frame++) {
    var sum = 0.0;
    for (var channel = 0; channel < channels; channel++) {
      sum += interleaved[frame * channels + channel];
    }
    mono[frame] = sum / channels;
  }
  return mono;
}

/// Converts 16-bit little-endian PCM bytes to normalized floats.
Float32List pcm16ToFloat32(Uint8List bytes, {int channels = 1}) {
  final sampleCount = bytes.length ~/ 2;
  final samples = Float32List(sampleCount);
  for (var i = 0; i < sampleCount; i++) {
    var value = bytes[i * 2] | (bytes[i * 2 + 1] << 8);
    if (value >= 0x8000) value -= 0x10000;
    samples[i] = value / 32768.0;
  }
  return channels > 1 ? downmixToMono(samples, channels) : samples;
}
