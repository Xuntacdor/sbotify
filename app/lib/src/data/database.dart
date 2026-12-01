import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:music_score/music_score.dart' as domain;
import 'package:pitch_detection/pitch_detection.dart';

part 'database.g.dart';

class Scores extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get composer => text().withDefault(const Constant(''))();
  TextColumn get format => text().withDefault(const Constant('unknown'))();
  RealColumn get tempo => real().withDefault(const Constant(120))();
  RealColumn get totalBeats => real().withDefault(const Constant(0))();
  IntColumn get measureCount => integer().withDefault(const Constant(0))();
  IntColumn get partCount => integer().withDefault(const Constant(0))();
  IntColumn get timeSignatureNumerator =>
      integer().withDefault(const Constant(4))();
  IntColumn get timeSignatureDenominator =>
      integer().withDefault(const Constant(4))();
  IntColumn get keyFifths => integer().withDefault(const Constant(0))();
  TextColumn get keyMode => text().withDefault(const Constant('major'))();
  TextColumn get sourcePath => text().nullable()();
  TextColumn get fileName => text().nullable()();
  DateTimeColumn get importedAt => dateTime()();
  DateTimeColumn get lastPracticedAt => dateTime().nullable()();
  IntColumn get practiceCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class ScoreParts extends Table {
  TextColumn get scoreId =>
      text().references(Scores, #id, onDelete: KeyAction.cascade)();
  IntColumn get partIndex => integer()();
  TextColumn get partId => text()();
  TextColumn get name => text()();
  TextColumn get instrument => text().withDefault(const Constant(''))();
  IntColumn get midiProgram => integer().nullable()();
  IntColumn get transpositionSemitones =>
      integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{scoreId, partIndex};
}

class ScoreMeasures extends Table {
  TextColumn get scoreId =>
      text().references(Scores, #id, onDelete: KeyAction.cascade)();
  IntColumn get partIndex => integer()();
  IntColumn get measureIndex => integer()();
  IntColumn get number => integer()();
  RealColumn get startBeat => real()();
  RealColumn get durationBeats => real()();
  BoolColumn get implicit => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey =>
      <Column<Object>>{scoreId, partIndex, measureIndex};
}

class ScoreNotes extends Table {
  TextColumn get scoreId =>
      text().references(Scores, #id, onDelete: KeyAction.cascade)();
  IntColumn get partIndex => integer()();
  TextColumn get noteId => text()();
  IntColumn get measureIndex => integer()();
  IntColumn get noteIndex => integer()();
  IntColumn get midi => integer().nullable()();
  IntColumn get soundingMidi => integer().nullable()();
  TextColumn get step => text().nullable()();
  IntColumn get octave => integer().nullable()();
  IntColumn get alter => integer().withDefault(const Constant(0))();
  RealColumn get startBeat => real()();
  RealColumn get durationBeats => real()();
  IntColumn get measureNumber => integer()();
  IntColumn get velocity => integer().withDefault(const Constant(80))();
  IntColumn get voice => integer().withDefault(const Constant(1))();
  IntColumn get staff => integer().withDefault(const Constant(1))();
  TextColumn get noteValue => text().withDefault(const Constant('unknown'))();
  IntColumn get dots => integer().withDefault(const Constant(0))();
  BoolColumn get tieStart => boolean().withDefault(const Constant(false))();
  BoolColumn get tieStop => boolean().withDefault(const Constant(false))();
  BoolColumn get isTieContinuation =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isGrace => boolean().withDefault(const Constant(false))();
  BoolColumn get isChordTone => boolean().withDefault(const Constant(false))();
  IntColumn get accidentalOverride => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey =>
      <Column<Object>>{scoreId, partIndex, noteId};
}

class Instruments extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get minMidi => integer()();
  IntColumn get maxMidi => integer()();
  TextColumn get strategy => text()();
  IntColumn get expectedPolyphony => integer().withDefault(const Constant(1))();
  IntColumn get preferredSampleRate =>
      integer().withDefault(const Constant(44100))();
  RealColumn get confidenceThreshold =>
      real().withDefault(const Constant(0.6))();
  IntColumn get transpositionSemitones =>
      integer().withDefault(const Constant(0))();
  RealColumn get minAmplitude => real().withDefault(const Constant(0.005))();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class PracticeSessions extends Table {
  TextColumn get id => text()();
  TextColumn get scoreId =>
      text().references(Scores, #id, onDelete: KeyAction.cascade)();
  TextColumn get scoreTitle => text()();
  TextColumn get instrumentId => text()();
  TextColumn get instrumentName => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime()();
  RealColumn get durationSeconds => real().withDefault(const Constant(0))();
  IntColumn get expectedNotes => integer().withDefault(const Constant(0))();
  IntColumn get correctNotes => integer().withDefault(const Constant(0))();
  IntColumn get uncertainNotes => integer().withDefault(const Constant(0))();
  IntColumn get missedNotes => integer().withDefault(const Constant(0))();
  IntColumn get incorrectNotes => integer().withDefault(const Constant(0))();
  RealColumn get accuracyPercent => real().withDefault(const Constant(0))();
  RealColumn get timingMeanAbsMs => real().withDefault(const Constant(0))();
  RealColumn get timingStdDevMs => real().withDefault(const Constant(0))();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class PracticeEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessionId =>
      text().references(PracticeSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get expectedNoteId => text()();
  IntColumn get expectedMidi => integer().nullable()();
  TextColumn get detectedMidis => text().withDefault(const Constant(''))();
  TextColumn get status => text()();
  RealColumn get confidence => real().withDefault(const Constant(0))();
  RealColumn get timingErrorMs => real().withDefault(const Constant(0))();
  IntColumn get measureNumber => integer().withDefault(const Constant(0))();
  IntColumn get stepIndex => integer().withDefault(const Constant(0))();
  IntColumn get timestampUs => integer().withDefault(const Constant(0))();
}

@DriftDatabase(
  tables: <Type>[
    Scores,
    ScoreParts,
    ScoreMeasures,
    ScoreNotes,
    Instruments,
    PracticeSessions,
    PracticeEvents,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'sbotify'));

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await _seedInstruments();
    },
  );

  Future<void> _seedInstruments() async {
    for (final profile in InstrumentProfiles.all) {
      await into(instruments).insertOnConflictUpdate(
        InstrumentsCompanion.insert(
          id: profile.id,
          name: profile.name,
          minMidi: profile.minMidi,
          maxMidi: profile.maxMidi,
          strategy: profile.strategy.name,
          expectedPolyphony: Value(profile.expectedPolyphony),
          preferredSampleRate: Value(profile.preferredSampleRate),
          confidenceThreshold: Value(profile.confidenceThreshold),
          transpositionSemitones: Value(profile.transpositionSemitones),
          minAmplitude: Value(profile.minAmplitude),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Scores

  Future<void> saveScore(
    String id,
    domain.MusicScore score, {
    String? sourcePath,
    String? fileName,
    DateTime? importedAt,
  }) async {
    final now = importedAt ?? DateTime.now();
    await transaction(() async {
      await into(scores).insertOnConflictUpdate(
        ScoresCompanion.insert(
          id: id,
          title: score.title,
          composer: Value(score.composer),
          format: Value(score.format.name),
          tempo: Value(score.tempo),
          totalBeats: Value(score.totalBeats),
          measureCount: Value(score.measureCount),
          partCount: Value(score.parts.length),
          timeSignatureNumerator: Value(score.timeSignature.numerator),
          timeSignatureDenominator: Value(score.timeSignature.denominator),
          keyFifths: Value(score.keySignature.fifths),
          keyMode: Value(score.keySignature.mode),
          sourcePath: Value(sourcePath ?? score.sourcePath),
          fileName: Value(fileName),
          importedAt: now,
        ),
      );

      await (delete(scoreNotes)..where((t) => t.scoreId.equals(id))).go();
      await (delete(scoreMeasures)..where((t) => t.scoreId.equals(id))).go();
      await (delete(scoreParts)..where((t) => t.scoreId.equals(id))).go();

      final partRows = <ScorePartsCompanion>[];
      final measureRows = <ScoreMeasuresCompanion>[];
      final noteRows = <ScoreNotesCompanion>[];

      for (var partIndex = 0; partIndex < score.parts.length; partIndex++) {
        final part = score.parts[partIndex];
        partRows.add(
          ScorePartsCompanion.insert(
            scoreId: id,
            partIndex: partIndex,
            partId: part.id,
            name: part.name,
            instrument: Value(part.instrument),
            midiProgram: Value(part.midiProgram),
            transpositionSemitones: Value(part.transpositionSemitones),
          ),
        );
        for (
          var measureIndex = 0;
          measureIndex < part.measures.length;
          measureIndex++
        ) {
          final measure = part.measures[measureIndex];
          measureRows.add(
            ScoreMeasuresCompanion.insert(
              scoreId: id,
              partIndex: partIndex,
              measureIndex: measureIndex,
              number: measure.number,
              startBeat: measure.startBeat,
              durationBeats: measure.durationBeats,
              implicit: Value(measure.implicit),
            ),
          );
          for (
            var noteIndex = 0;
            noteIndex < measure.notes.length;
            noteIndex++
          ) {
            final note = measure.notes[noteIndex];
            noteRows.add(
              ScoreNotesCompanion.insert(
                scoreId: id,
                partIndex: partIndex,
                noteId: note.id,
                measureIndex: measureIndex,
                noteIndex: noteIndex,
                midi: Value(note.pitch?.midi),
                soundingMidi: Value(note.soundingMidi),
                step: Value(note.pitch?.step.name),
                octave: Value(note.pitch?.octave),
                alter: Value(note.pitch?.alter ?? 0),
                startBeat: note.startBeat,
                durationBeats: note.durationBeats,
                measureNumber: note.measureNumber,
                velocity: Value(note.velocity),
                voice: Value(note.voice),
                staff: Value(note.staff),
                noteValue: Value(note.noteValue.name),
                dots: Value(note.dots),
                tieStart: Value(note.tieStart),
                tieStop: Value(note.tieStop),
                isTieContinuation: Value(note.isTieContinuation),
                isGrace: Value(note.isGrace),
                isChordTone: Value(note.isChordTone),
                accidentalOverride: Value(note.accidentalOverride),
              ),
            );
          }
        }
      }

      await batch((batch) {
        batch.insertAll(scoreParts, partRows);
        batch.insertAll(scoreMeasures, measureRows);
        batch.insertAll(scoreNotes, noteRows);
      });
    });
  }

  Stream<List<Score>> watchScores() {
    return (select(scores)
          ..orderBy([
            (t) => OrderingTerm.desc(t.lastPracticedAt),
            (t) => OrderingTerm.desc(t.importedAt),
          ]))
        .watch();
  }

  Future<List<Score>> allScores() {
    return (select(scores)
          ..orderBy([(t) => OrderingTerm.desc(t.importedAt)]))
        .get();
  }

  Future<Score?> scoreById(String id) {
    return (select(scores)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> deleteScore(String id) async {
    await (delete(scores)..where((t) => t.id.equals(id))).go();
  }

  Future<void> incrementPracticeCount(String scoreId, DateTime at) async {
    await customUpdate(
      'UPDATE scores SET practice_count = practice_count + 1, '
      'last_practiced_at = ? WHERE id = ?',
      variables: <Variable<Object>>[
        Variable<DateTime>(at),
        Variable<String>(scoreId),
      ],
      updates: {scores},
      updateKind: UpdateKind.update,
    );
  }

  /// Rebuilds the domain score from its rows. Returns `null` when [id] is
  /// unknown.
  Future<domain.MusicScore?> loadScore(String id) async {
    final row = await scoreById(id);
    if (row == null) return null;

    final partRows =
        await (select(scoreParts)
              ..where((t) => t.scoreId.equals(id))
              ..orderBy([(t) => OrderingTerm.asc(t.partIndex)]))
            .get();
    final measureRows =
        await (select(scoreMeasures)
              ..where((t) => t.scoreId.equals(id))
              ..orderBy([
                (t) => OrderingTerm.asc(t.partIndex),
                (t) => OrderingTerm.asc(t.measureIndex),
              ]))
            .get();
    final noteRows =
        await (select(scoreNotes)
              ..where((t) => t.scoreId.equals(id))
              ..orderBy([
                (t) => OrderingTerm.asc(t.partIndex),
                (t) => OrderingTerm.asc(t.measureIndex),
                (t) => OrderingTerm.asc(t.noteIndex),
              ]))
            .get();

    final parts = <domain.ScorePart>[];
    for (final partRow in partRows) {
      final measures = <domain.ScoreMeasure>[];
      final partMeasures = measureRows.where(
        (m) => m.partIndex == partRow.partIndex,
      );
      for (final measureRow in partMeasures) {
        final notes = noteRows
            .where(
              (n) =>
                  n.partIndex == partRow.partIndex &&
                  n.measureIndex == measureRow.measureIndex,
            )
            .map(_noteFromRow)
            .toList(growable: false);
        measures.add(
          domain.ScoreMeasure(
            index: measureRow.measureIndex,
            number: measureRow.number,
            startBeat: measureRow.startBeat,
            durationBeats: measureRow.durationBeats,
            notes: notes,
            implicit: measureRow.implicit,
          ),
        );
      }
      parts.add(
        domain.ScorePart(
          id: partRow.partId,
          name: partRow.name,
          instrument: partRow.instrument,
          midiProgram: partRow.midiProgram,
          transpositionSemitones: partRow.transpositionSemitones,
          measures: measures,
        ),
      );
    }

    return domain.MusicScore(
      title: row.title,
      composer: row.composer,
      tempo: row.tempo,
      timeSignature: domain.MusicTimeSignature(
        row.timeSignatureNumerator,
        row.timeSignatureDenominator,
      ),
      keySignature: domain.KeySignature(
        fifths: row.keyFifths,
        mode: row.keyMode,
      ),
      parts: parts,
      format: domain.ScoreFormat.values.firstWhere(
        (format) => format.name == row.format,
        orElse: () => domain.ScoreFormat.unknown,
      ),
      sourcePath: row.sourcePath,
    );
  }

  domain.ScoreNote _noteFromRow(ScoreNote row) {
    final midi = row.midi;
    final pitch = midi == null
        ? null
        : domain.Pitch(
            step: domain.StepName.values.firstWhere(
              (step) => step.name == row.step,
              orElse: () => domain.Pitch.fromMidi(midi).step,
            ),
            octave: row.octave ?? (midi ~/ 12 - 1),
            alter: row.alter,
          );
    return domain.ScoreNote(
      id: row.noteId,
      startBeat: row.startBeat,
      durationBeats: row.durationBeats,
      measureNumber: row.measureNumber,
      pitch: pitch,
      soundingMidi: row.soundingMidi,
      velocity: row.velocity,
      partId: '',
      voice: row.voice,
      staff: row.staff,
      noteValue: domain.NoteValue.values.firstWhere(
        (value) => value.name == row.noteValue,
        orElse: () => domain.NoteValue.unknown,
      ),
      dots: row.dots,
      tieStart: row.tieStart,
      tieStop: row.tieStop,
      isTieContinuation: row.isTieContinuation,
      isGrace: row.isGrace,
      isChordTone: row.isChordTone,
      accidentalOverride: row.accidentalOverride,
    );
  }

  // ---------------------------------------------------------------------------
  // Practice history

  Future<void> savePracticeSession(
    PracticeSessionsCompanion session,
    List<PracticeEventsCompanion> events, {
    String? scoreId,
    DateTime? practicedAt,
  }) async {
    await transaction(() async {
      await into(practiceSessions).insertOnConflictUpdate(session);
      await (delete(practiceEvents)
            ..where((t) => t.sessionId.equals(session.id.value)))
          .go();
      if (events.isNotEmpty) {
        await batch((batch) => batch.insertAll(practiceEvents, events));
      }
      if (scoreId != null && practicedAt != null) {
        await incrementPracticeCount(scoreId, practicedAt);
      }
    });
  }

  Stream<List<PracticeSession>> watchPracticeSessions() {
    return (select(practiceSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .watch();
  }

  Future<List<PracticeSession>> allPracticeSessions() {
    return (select(practiceSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .get();
  }

  Future<PracticeSession?> practiceSessionById(String id) {
    return (select(practiceSessions)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<PracticeEvent>> eventsForSession(String sessionId) {
    return (select(practiceEvents)
          ..where((t) => t.sessionId.equals(sessionId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.timestampUs),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  Future<void> deletePracticeSession(String id) async {
    await (delete(practiceSessions)..where((t) => t.id.equals(id))).go();
  }
}
