/// A pitch observed in one analysis frame.
library;

import 'package:music_score/music_score.dart';

class PitchCandidate {
  const PitchCandidate({
    required this.midi,
    required this.frequency,
    required this.confidence,
    required this.amplitude,
    this.timestampUs = 0,
  });

  /// MIDI note number after conversion to the equal-tempered scale.
  final int midi;

  /// Measured frequency in Hz.
  final double frequency;

  /// 0…1 confidence from the detection engine.
  final double confidence;

  /// 0…1 linear amplitude.
  final double amplitude;

  /// Capture timestamp of the analysed block.
  final int timestampUs;

  /// Deviation from the equal-tempered pitch in cents.
  double centsOff(int referenceMidi) =>
      centsOffPitch(frequency, referenceMidi);

  @override
  String toString() =>
      'PitchCandidate($midi, ${frequency.toStringAsFixed(1)}Hz, '
      'confidence ${confidence.toStringAsFixed(2)})';
}
