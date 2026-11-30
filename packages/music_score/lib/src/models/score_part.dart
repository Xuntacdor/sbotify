/// A single staff/part of a score (e.g. the piano right hand).
library;

import 'package:meta/meta.dart';

import 'score_measure.dart';
import 'score_note.dart';

@immutable
class ScorePart {
  ScorePart({
    required this.id,
    required this.name,
    required List<ScoreMeasure> measures,
    this.instrument = 'piano',
    this.midiProgram,
    this.transpositionSemitones = 0,
  }) : measures = List<ScoreMeasure>.unmodifiable(measures),
       notes = _flatten(measures),
       soundingNotes = _sounding(measures);

  final String id;
  final String name;

  /// Free-form instrument name as written in the source file.
  final String instrument;

  /// General MIDI program number when available.
  final int? midiProgram;

  /// Written-to-sounding transposition in semitones read from the score.
  final int transpositionSemitones;

  final List<ScoreMeasure> measures;

  /// All notes and rests in timeline order.
  final List<ScoreNote> notes;

  /// Sounding notes only (rests excluded), in timeline order.
  final List<ScoreNote> soundingNotes;

  static List<ScoreNote> _flatten(List<ScoreMeasure> measures) =>
      List<ScoreNote>.unmodifiable(measures.expand((measure) => measure.notes));

  static List<ScoreNote> _sounding(List<ScoreMeasure> measures) =>
      List<ScoreNote>.unmodifiable(
        measures
            .expand((measure) => measure.notes)
            .where(
              (note) => !note.isRest && !note.isTieContinuation,
            ),
      );

  double get startBeat => measures.isEmpty ? 0 : measures.first.startBeat;

  double get endBeat => measures.isEmpty ? 0 : measures.last.endBeat;

  ScoreMeasure? measureAtBeat(double beat) {
    for (final measure in measures) {
      if (measure.containsBeat(beat)) return measure;
    }
    return measures.isEmpty ? null : measures.last;
  }

  @override
  String toString() => 'ScorePart($name, ${measures.length} measures)';
}
