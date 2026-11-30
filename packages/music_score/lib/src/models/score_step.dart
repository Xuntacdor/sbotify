/// Grouping of simultaneous notes (a single note or a chord) on the score
/// timeline. This is the unit the score follower aligns against.
library;

import 'package:meta/meta.dart';

import 'score_note.dart';

@immutable
class ScoreStep {
  const ScoreStep({
    required this.index,
    required this.startBeat,
    required this.durationBeats,
    required this.measureNumber,
    required this.notes,
  });

  /// Position of the step in the sorted timeline.
  final int index;

  final double startBeat;
  final double durationBeats;
  final int measureNumber;

  /// Sounding notes starting at [startBeat], sorted by MIDI number.
  final List<ScoreNote> notes;

  List<int> get midis => List<int>.unmodifiable(notes.map((n) => n.midi!));

  List<String> get noteIds =>
      List<String>.unmodifiable(notes.map((note) => note.id));

  double get endBeat => startBeat + durationBeats;

  /// Number of quarter notes until [other].
  double beatsUntil(ScoreStep other) => other.startBeat - startBeat;

  @override
  String toString() =>
      'ScoreStep($index @ $startBeat, ${notes.map((n) => n.pitch?.asciiName).join('+')})';
}

/// Builds chord groups from a flat note list.
///
/// Rests are ignored. Notes whose onsets differ by less than one micro-beat are
/// treated as simultaneous.
List<ScoreStep> buildScoreSteps(Iterable<ScoreNote> notes) {
  final groups = <int, List<ScoreNote>>{};
  for (final note in notes) {
    if (note.isRest || note.isGrace || note.isTieContinuation) continue;
    final key = (note.startBeat * 1000000).round();
    groups.putIfAbsent(key, () => <ScoreNote>[]).add(note);
  }

  final keys = groups.keys.toList()..sort();
  final steps = <ScoreStep>[];
  for (var index = 0; index < keys.length; index++) {
    final group = groups[keys[index]]!..sort((a, b) => a.midi!.compareTo(b.midi!));
    final startBeat = group.first.startBeat;
    final duration = group.fold<double>(
      0,
      (max, note) => note.durationBeats > max ? note.durationBeats : max,
    );
    steps.add(
      ScoreStep(
        index: index,
        startBeat: startBeat,
        durationBeats: duration,
        measureNumber: group.first.measureNumber,
        notes: List<ScoreNote>.unmodifiable(group),
      ),
    );
  }
  return List<ScoreStep>.unmodifiable(steps);
}
