/// Contract implemented by every pitch detection engine.
library;

import 'package:audio_dsp/audio_dsp.dart';

import 'instrument_profile.dart';
import 'pitch_candidate.dart';
import 'spectral_polyphonic_engine.dart';
import 'yin_monophonic_engine.dart';

abstract interface class PitchDetectionEngine {
  /// Applies an instrument profile. May be called again to switch instruments.
  Future<void> initialize({required InstrumentProfile profile});

  /// Analyses one captured block and returns zero or more candidates.
  Future<List<PitchCandidate>> process(PcmAudioFrame frame);

  /// Drops buffered audio and tracker state.
  Future<void> reset();

  /// Releases resources. The engine must not be used afterwards.
  Future<void> dispose();

  /// Profile currently in use, or `null` before [initialize].
  InstrumentProfile? get profile;
}

/// Builds the engine that matches [profile]'s detection strategy.
PitchDetectionEngine createPitchDetectionEngine(InstrumentProfile profile) {
  return switch (profile.strategy) {
    DetectionStrategy.monophonic => YinMonophonicEngine(),
    DetectionStrategy.spectralPolyphonic => SpectralPolyphonicEngine(),
  };
}
