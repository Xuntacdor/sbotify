/// The root domain object for a parsed piece of music.
library;

import 'package:meta/meta.dart';

import 'score_measure.dart';
import 'score_note.dart';
import 'score_part.dart';
import 'score_step.dart';
import 'time_signature.dart';

/// Origin format of an imported score.
enum ScoreFormat { musicXml, compressedMusicXml, midi, unknown }

/// A parsed, renderable and followable piece of music.
///
/// All timing is expressed in quarter notes ("beats") from the start of the
/// piece, independent of the written tempo.
@immutable
class MusicScore {
  MusicScore._({
    required this.title,
    required this.composer,
    required this.tempo,
    required this.timeSignature,
    required this.keySignature,
    required this.parts,
    required this.steps,
    required this.totalBeats,
    required this.format,
    required this.sourcePath,
  });

  factory MusicScore({
    String title = 'Untitled',
    String composer = '',
    double tempo = 120,
    MusicTimeSignature timeSignature = MusicTimeSignature.common,
    KeySignature keySignature = KeySignature.cMajor,
    required List<ScorePart> parts,
    ScoreFormat format = ScoreFormat.unknown,
    String? sourcePath,
  }) {
    final allNotes = parts.expand((part) => part.notes).toList(growable: false);
    final steps = buildScoreSteps(allNotes);
    var totalBeats = 0.0;
    for (final part in parts) {
      if (part.endBeat > totalBeats) totalBeats = part.endBeat;
    }
    for (final note in allNotes) {
      if (note.endBeat > totalBeats) totalBeats = note.endBeat;
    }
    return MusicScore._(
      title: title.trim().isEmpty ? 'Untitled' : title.trim(),
      composer: composer.trim(),
      tempo: tempo <= 0 ? 120 : tempo,
      timeSignature: timeSignature,
      keySignature: keySignature,
      parts: List<ScorePart>.unmodifiable(parts),
      steps: steps,
      totalBeats: totalBeats,
      format: format,
      sourcePath: sourcePath,
    );
  }

  /// A score without any part, used as an initial UI value.
  factory MusicScore.empty() => MusicScore(parts: const []);

  final String title;
  final String composer;

  /// Reference tempo in beats per minute as written in the file.
  final double tempo;

  final MusicTimeSignature timeSignature;
  final KeySignature keySignature;
  final List<ScorePart> parts;

  /// All chord groups of all parts, ordered by onset.
  final List<ScoreStep> steps;

  /// Length of the piece in quarter notes.
  final double totalBeats;

  final ScoreFormat format;
  final String? sourcePath;

  bool get isEmpty => parts.isEmpty || steps.isEmpty;

  bool get isNotEmpty => !isEmpty;

  /// True when the score contains written-to-sounding transposition, either
  /// declared by a `<transpose>` element or present on individual notes.
  bool get hasTransposition => parts.any(
    (part) =>
        part.transpositionSemitones != 0 ||
        part.soundingNotes.any((note) => note.isTransposed),
  );

  /// Flattened notes and rests of all parts.
  List<ScoreNote> get notes =>
      List<ScoreNote>.unmodifiable(parts.expand((part) => part.notes));

  /// Flattened sounding notes (no rests, no grace notes).
  List<ScoreNote> get soundingNotes => List<ScoreNote>.unmodifiable(
    parts.expand((part) => part.soundingNotes),
  );

  int get measureCount {
    var count = 0;
    for (final part in parts) {
      for (final measure in part.measures) {
        if (measure.number > count) count = measure.number;
      }
    }
    return count;
  }

  /// Duration of the piece in seconds at the written tempo.
  double get durationSeconds => totalBeats * 60 / tempo;

  ScorePart? partById(String id) {
    for (final part in parts) {
      if (part.id == id) return part;
    }
    return null;
  }

  /// Chord groups restricted to one part, re-indexed from zero.
  List<ScoreStep> stepsForPart(String partId) {
    final part = partById(partId);
    if (part == null) return const [];
    final partSteps = buildScoreSteps(part.soundingNotes);
    return List<ScoreStep>.unmodifiable(
      partSteps.indexed.map(
        (entry) => ScoreStep(
          index: entry.$1,
          startBeat: entry.$2.startBeat,
          durationBeats: entry.$2.durationBeats,
          measureNumber: entry.$2.measureNumber,
          notes: entry.$2.notes,
        ),
      ),
    );
  }

  ScoreMeasure? measureAtBeat(double beat, {String? partId}) {
    final part = partId != null ? partById(partId) : parts.firstOrNull;
    if (part != null) return part.measureAtBeat(beat);
    for (final measure in parts.expand((p) => p.measures.reversed)) {
      if (measure.containsBeat(beat)) return measure;
    }
    return null;
  }

  /// The step whose onset is nearest to [beat], if any.
  ScoreStep? nearestStep(double beat) {
    if (steps.isEmpty) return null;
    var best = steps.first;
    var bestDistance = (best.startBeat - beat).abs();
    for (final step in steps.skip(1)) {
      final distance = (step.startBeat - beat).abs();
      if (distance < bestDistance) {
        best = step;
        bestDistance = distance;
      }
    }
    return best;
  }

  MusicScore copyWith({
    String? title,
    String? composer,
    double? tempo,
    MusicTimeSignature? timeSignature,
    KeySignature? keySignature,
    List<ScorePart>? parts,
    ScoreFormat? format,
    String? sourcePath,
  }) {
    return MusicScore(
      title: title ?? this.title,
      composer: composer ?? this.composer,
      tempo: tempo ?? this.tempo,
      timeSignature: timeSignature ?? this.timeSignature,
      keySignature: keySignature ?? this.keySignature,
      parts: parts ?? this.parts,
      format: format ?? this.format,
      sourcePath: sourcePath ?? this.sourcePath,
    );
  }

  @override
  String toString() =>
      'MusicScore($title, $parts parts, ${steps.length} steps, '
      '$totalBeats beats)';
}
