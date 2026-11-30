/// Pitch spelling and pitch/frequency conversion helpers.
library;

import 'dart:math' as math;

/// Diatonic step name of a written pitch.
enum StepName {
  c('C', 0),
  d('D', 2),
  e('E', 4),
  f('F', 5),
  g('G', 7),
  a('A', 9),
  b('B', 11);

  const StepName(this.label, this.semitone);

  /// Letter used in note names, e.g. `C`.
  final String label;

  /// Semitone offset from C within an octave.
  final int semitone;

  /// Parses a single letter (case insensitive). Returns `null` if invalid.
  static StepName? tryParse(String value) {
    final normalized = value.trim().toUpperCase();
    for (final step in StepName.values) {
      if (step.label == normalized) return step;
    }
    return null;
  }
}

/// A spelled pitch: diatonic step, octave and chromatic alteration.
///
/// The octave follows scientific pitch notation where middle C (MIDI 60) is C4.
class Pitch implements Comparable<Pitch> {
  const Pitch({
    required this.step,
    required this.octave,
    this.alter = 0,
  });

  /// Creates a pitch from a MIDI note number, choosing a sharp or flat spelling.
  factory Pitch.fromMidi(int midi, {bool preferFlats = false}) {
    final pitchClass = midi % 12;
    final octave = midi ~/ 12 - 1;
    if (preferFlats) {
      const table = <(StepName, int)>[
        (StepName.c, 0),
        (StepName.d, -1),
        (StepName.d, 0),
        (StepName.e, -1),
        (StepName.e, 0),
        (StepName.f, 0),
        (StepName.g, -1),
        (StepName.g, 0),
        (StepName.a, -1),
        (StepName.a, 0),
        (StepName.b, -1),
        (StepName.b, 0),
      ];
      final (step, alter) = table[pitchClass];
      return Pitch(step: step, octave: octave, alter: alter);
    }
    const table = <(StepName, int)>[
      (StepName.c, 0),
      (StepName.c, 1),
      (StepName.d, 0),
      (StepName.d, 1),
      (StepName.e, 0),
      (StepName.f, 0),
      (StepName.f, 1),
      (StepName.g, 0),
      (StepName.g, 1),
      (StepName.a, 0),
      (StepName.a, 1),
      (StepName.b, 0),
    ];
    final (step, alter) = table[pitchClass];
    return Pitch(step: step, octave: octave, alter: alter);
  }

  final StepName step;
  final int octave;

  /// Chromatic alteration in semitones: -2 double flat … +2 double sharp.
  final int alter;

  /// MIDI note number (C4 = 60).
  int get midi => (octave + 1) * 12 + step.semitone + alter;

  /// Frequency in Hz assuming A4 = 440 Hz equal temperament.
  double get frequency =>
      440.0 * math.pow(2, (midi - 69) / 12.0).toDouble();

  /// Accidental glyph used in note names.
  String get accidentalSymbol => switch (alter) {
    <= -2 => '𝄫',
    -1 => '♭',
    1 => '♯',
    >= 2 => '𝄪',
    _ => '',
  };

  /// Human readable name, e.g. `C♯4`.
  String get name => '${step.label}$accidentalSymbol$octave';

  /// ASCII name suitable for logs and accessibility labels, e.g. `C#4`.
  String get asciiName {
    final accidental = switch (alter) {
      <= -2 => 'bb',
      -1 => 'b',
      1 => '#',
      >= 2 => '##',
      _ => '',
    };
    return '${step.label}$accidental$octave';
  }

  @override
  int compareTo(Pitch other) => midi.compareTo(other.midi);

  @override
  bool operator ==(Object other) =>
      other is Pitch &&
      other.step == step &&
      other.octave == octave &&
      other.alter == alter;

  @override
  int get hashCode => Object.hash(step, octave, alter);

  @override
  String toString() => name;
}

/// Converts a frequency in Hz to the nearest MIDI note number.
///
/// Returns `-1` for non-positive frequencies so callers can treat it as silence.
int frequencyToMidi(double frequencyHz, {double a4 = 440.0}) {
  if (frequencyHz <= 0 || !frequencyHz.isFinite) return -1;
  final value = 69 + 12 * (math.log(frequencyHz / a4) / math.ln2);
  return value.round();
}

/// Converts a MIDI note number to its frequency in Hz.
double midiToFrequency(int midi, {double a4 = 440.0}) =>
    a4 * math.pow(2, (midi - 69) / 12.0).toDouble();

/// Difference in cents between [frequencyHz] and the equal-tempered [midi].
double centsOffPitch(double frequencyHz, int midi, {double a4 = 440.0}) {
  if (frequencyHz <= 0) return 0;
  return 1200 * (math.log(frequencyHz / midiToFrequency(midi, a4: a4)) / math.ln2);
}

/// ASCII note name for a MIDI number, e.g. `C#4`.
String midiToAsciiName(int midi, {bool preferFlats = false}) =>
    Pitch.fromMidi(midi, preferFlats: preferFlats).asciiName;
