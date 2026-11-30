/// Harmonic-aware spectral engine for polyphonic instruments.
library;

import 'dart:math' as math;

import 'package:audio_dsp/audio_dsp.dart';
import 'package:music_score/music_score.dart';

import 'instrument_profile.dart';
import 'pitch_candidate.dart';
import 'pitch_detection_engine.dart';

/// Detects several simultaneous notes from the magnitude spectrum.
///
/// Peaks are picked with parabolic interpolation, harmonics of stronger lower
/// partials are discarded, and nearby peaks are grouped into MIDI notes. This is
/// deliberately a classical DSP approach: it runs offline on any device and is
/// replaceable by an ONNX/TFLite model behind [PitchDetectionEngine].
class SpectralPolyphonicEngine implements PitchDetectionEngine {
  SpectralPolyphonicEngine({
    this.fftSize = 4096,
    this.minimumSamples = 2048,
    this.maxCentsError = 70,
    this.harmonicStrengthRatio = 0.35,
  });

  final int fftSize;
  final int minimumSamples;
  final double maxCentsError;
  final double harmonicStrengthRatio;

  InstrumentProfile? _profile;
  FrameRateConverter? _converter;
  AudioRingBuffer? _buffer;
  SpectrumAnalyzer? _analyzer;

  @override
  InstrumentProfile? get profile => _profile;

  @override
  Future<void> initialize({required InstrumentProfile profile}) async {
    _profile = profile;
    _converter = FrameRateConverter(targetSampleRate: profile.preferredSampleRate);
    _buffer = AudioRingBuffer(math.max(fftSize, minimumSamples));
    _analyzer = SpectrumAnalyzer(
      fftSize: fftSize,
      hopSize: fftSize,
      sampleRate: profile.preferredSampleRate,
    );
  }

  @override
  Future<List<PitchCandidate>> process(PcmAudioFrame frame) async {
    final profile = _profile;
    final converter = _converter;
    final buffer = _buffer;
    final analyzer = _analyzer;
    if (profile == null ||
        converter == null ||
        buffer == null ||
        analyzer == null) {
      throw StateError('initialize() must be called before process()');
    }

    final resampled = converter.convert(frame);
    buffer.write(resampled.samples);
    if (buffer.length < minimumSamples) return const [];

    final window = buffer.latest(fftSize);
    if (rootMeanSquare(window) < profile.minAmplitude) return const [];

    final spectrum = analyzer.analyzeSamples(
      window,
      timestampUs: frame.timestampUs,
      sampleRate: profile.preferredSampleRate,
    );

    final minFrequency = midiToFrequency(profile.minMidi) * 0.97;
    final maxFrequency = midiToFrequency(profile.maxMidi) * 1.03;
    final peaks = suppressHarmonics(
      spectrum.findPeaks(
        minFrequency: minFrequency,
        maxFrequency: maxFrequency,
        thresholdRatio: 0.08,
        minMagnitude: profile.minAmplitude * 0.5,
        maxPeaks: math.max(profile.expectedPolyphony * 4, 12),
        minSeparationHz: 20,
      ),
      strengthRatio: harmonicStrengthRatio,
      toleranceCents: 35,
    );
    if (peaks.isEmpty) return const [];

    // Group peaks that land on the same equal-tempered note.
    final grouped = <int, SpectralPeak>{};
    for (final peak in peaks) {
      final midi = frequencyToMidi(peak.frequency);
      if (midi < profile.minMidi || midi > profile.maxMidi) continue;
      if (centsOffPitch(peak.frequency, midi).abs() > maxCentsError) continue;
      final existing = grouped[midi];
      if (existing == null || peak.magnitude > existing.magnitude) {
        grouped[midi] = peak;
      }
    }
    if (grouped.isEmpty) return const [];

    final sorted = grouped.entries.toList()
      ..sort((a, b) => b.value.magnitude.compareTo(a.value.magnitude));

    final candidates = <PitchCandidate>[];
    for (final entry in sorted) {
      if (candidates.length >= profile.expectedPolyphony) break;
      final peak = entry.value;
      if (peak.prominence < profile.confidenceThreshold * 0.5) continue;
      candidates.add(
        PitchCandidate(
          midi: entry.key,
          frequency: peak.frequency,
          confidence: peak.prominence.clamp(0.0, 1.0),
          amplitude: peak.magnitude.clamp(0.0, 1.0),
          timestampUs: frame.timestampUs,
        ),
      );
    }
    candidates.sort((a, b) => a.midi.compareTo(b.midi));
    return candidates;
  }

  @override
  Future<void> reset() async {
    _converter?.reset();
    _buffer?.clear();
  }

  @override
  Future<void> dispose() async {
    _profile = null;
    _converter = null;
    _buffer = null;
    _analyzer = null;
  }
}
