/// Instrument profiles that tune detection for a single practice instrument.
library;

import 'package:meta/meta.dart';

/// Detection strategy chosen for an instrument.
enum DetectionStrategy {
  /// YIN fundamental tracking; one note at a time.
  monophonic,

  /// Harmonic-aware spectral peak picking; several notes at once.
  spectralPolyphonic,
}

/// Everything the detection engines need to know about an instrument.
@immutable
class InstrumentProfile {
  const InstrumentProfile({
    required this.id,
    required this.name,
    required this.minMidi,
    required this.maxMidi,
    required this.strategy,
    this.preferredSampleRate = 44100,
    this.expectedPolyphony = 1,
    this.confidenceThreshold = 0.6,
    this.transpositionSemitones = 0,
    this.minAmplitude = 0.006,
  }) : assert(minMidi <= maxMidi),
       assert(expectedPolyphony > 0);

  final String id;
  final String name;

  /// Lowest sounding MIDI note the instrument can produce.
  final int minMidi;

  /// Highest sounding MIDI note the instrument can produce.
  final int maxMidi;

  final DetectionStrategy strategy;

  /// Sample rate the analysis windows are designed for; capture frames are
  /// resampled when the device runs at a different rate.
  final int preferredSampleRate;

  /// Maximum number of simultaneously sounding notes to report.
  final int expectedPolyphony;

  /// Minimum engine confidence for a candidate to be reported.
  final double confidenceThreshold;

  /// Written-to-sounding transposition in semitones, matching MusicXML
  /// semantics (sounding = written + transposition).
  final int transpositionSemitones;

  /// Frames quieter than this RMS are treated as silence.
  final double minAmplitude;

  bool get isPolyphonic => strategy == DetectionStrategy.spectralPolyphonic;

  /// Converts a detected sounding MIDI note to the written pitch the player
  /// reads on the page.
  int toWrittenMidi(int soundingMidi) =>
      soundingMidi - transpositionSemitones;

  /// Converts a written MIDI note to the pitch the microphone hears.
  int toSoundingMidi(int writtenMidi) =>
      writtenMidi + transpositionSemitones;

  @override
  String toString() => 'InstrumentProfile($id, $minMidi…$maxMidi)';
}

/// Built-in profiles for the instruments supported by the MVP.
abstract final class InstrumentProfiles {
  static const piano = InstrumentProfile(
    id: 'piano',
    name: 'Piano',
    minMidi: 21,
    maxMidi: 108,
    strategy: DetectionStrategy.spectralPolyphonic,
    expectedPolyphony: 6,
    confidenceThreshold: 0.3,
    minAmplitude: 0.004,
  );

  static const acousticGuitar = InstrumentProfile(
    id: 'acoustic-guitar',
    name: 'Acoustic guitar',
    minMidi: 40,
    maxMidi: 88,
    strategy: DetectionStrategy.spectralPolyphonic,
    expectedPolyphony: 4,
    confidenceThreshold: 0.35,
    transpositionSemitones: -12,
    minAmplitude: 0.005,
  );

  static const electricGuitar = InstrumentProfile(
    id: 'electric-guitar',
    name: 'Electric guitar',
    minMidi: 40,
    maxMidi: 88,
    strategy: DetectionStrategy.spectralPolyphonic,
    expectedPolyphony: 4,
    confidenceThreshold: 0.35,
    transpositionSemitones: -12,
    minAmplitude: 0.005,
  );

  static const violin = InstrumentProfile(
    id: 'violin',
    name: 'Violin',
    minMidi: 55,
    maxMidi: 103,
    strategy: DetectionStrategy.monophonic,
    confidenceThreshold: 0.6,
    minAmplitude: 0.005,
  );

  static const flute = InstrumentProfile(
    id: 'flute',
    name: 'Flute',
    minMidi: 60,
    maxMidi: 96,
    strategy: DetectionStrategy.monophonic,
    confidenceThreshold: 0.6,
    minAmplitude: 0.005,
  );

  static const saxophone = InstrumentProfile(
    id: 'alto-saxophone',
    name: 'Alto saxophone',
    minMidi: 49,
    maxMidi: 90,
    strategy: DetectionStrategy.monophonic,
    confidenceThreshold: 0.6,
    transpositionSemitones: -9,
    minAmplitude: 0.005,
  );

  /// All profiles shown in the instrument picker, in display order.
  static const all = <InstrumentProfile>[
    piano,
    acousticGuitar,
    electricGuitar,
    violin,
    flute,
    saxophone,
  ];

  /// Looks a profile up by [id], returning `null` when unknown.
  static InstrumentProfile? byId(String id) {
    for (final profile in all) {
      if (profile.id == id) return profile;
    }
    return null;
  }
}
