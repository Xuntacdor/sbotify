/// YIN-based engine for monophonic instruments.
library;

import 'dart:math' as math;

import 'package:audio_dsp/audio_dsp.dart';
import 'package:music_score/music_score.dart';

import 'instrument_profile.dart';
import 'pitch_candidate.dart';
import 'pitch_detection_engine.dart';

/// Tracks the single fundamental of a monophonic instrument.
class YinMonophonicEngine implements PitchDetectionEngine {
  YinMonophonicEngine({
    this.analysisSamples = 4096,
    this.minimumSamples = 1024,
    this.maxCentsError = 60,
  });

  /// Number of recent samples fed to YIN.
  final int analysisSamples;

  /// Do not analyse until this many samples have been captured.
  final int minimumSamples;

  /// Reject estimates further than this from equal temperament.
  final double maxCentsError;

  InstrumentProfile? _profile;
  FrameRateConverter? _converter;
  AudioRingBuffer? _buffer;

  @override
  InstrumentProfile? get profile => _profile;

  @override
  Future<void> initialize({required InstrumentProfile profile}) async {
    _profile = profile;
    _converter = FrameRateConverter(targetSampleRate: profile.preferredSampleRate);
    _buffer = AudioRingBuffer(math.max(analysisSamples, minimumSamples));
  }

  @override
  Future<List<PitchCandidate>> process(PcmAudioFrame frame) async {
    final profile = _profile;
    final converter = _converter;
    final buffer = _buffer;
    if (profile == null || converter == null || buffer == null) {
      throw StateError('initialize() must be called before process()');
    }

    final resampled = converter.convert(frame);
    buffer.write(resampled.samples);
    if (buffer.length < minimumSamples) return const [];

    final window = buffer.latest(math.min(analysisSamples, buffer.length));
    final estimate = yinPitch(
      window,
      sampleRate: profile.preferredSampleRate,
      minFrequency: midiToFrequency(profile.minMidi) * 0.97,
      maxFrequency: midiToFrequency(profile.maxMidi) * 1.03,
      silenceRms: profile.minAmplitude,
    );
    if (estimate == null) return const [];

    final midi = frequencyToMidi(estimate.frequency);
    if (midi < profile.minMidi || midi > profile.maxMidi) return const [];
    if (centsOffPitch(estimate.frequency, midi).abs() > maxCentsError) {
      return const [];
    }
    if (estimate.confidence < profile.confidenceThreshold) return const [];

    return <PitchCandidate>[
      PitchCandidate(
        midi: midi,
        frequency: estimate.frequency,
        confidence: estimate.confidence,
        amplitude: peakAmplitude(window).clamp(0.0, 1.0),
        timestampUs: frame.timestampUs,
      ),
    ];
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
  }
}
