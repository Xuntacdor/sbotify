/// A measure of a score part.
library;

import 'package:meta/meta.dart';

import 'score_note.dart';

@immutable
class ScoreMeasure {
  const ScoreMeasure({
    required this.index,
    required this.number,
    required this.startBeat,
    required this.durationBeats,
    required this.notes,
    this.implicit = false,
  });

  /// Zero-based index of the measure inside its part.
  final int index;

  /// Printed measure number (can repeat or start above 1 for pickups).
  final int number;

  final double startBeat;
  final double durationBeats;
  final List<ScoreNote> notes;

  /// True for a pickup measure or a measure without a printed number.
  final bool implicit;

  double get endBeat => startBeat + durationBeats;

  bool containsBeat(double beat) => beat >= startBeat && beat < endBeat;

  @override
  String toString() => 'ScoreMeasure($number, $startBeat +$durationBeats)';
}
