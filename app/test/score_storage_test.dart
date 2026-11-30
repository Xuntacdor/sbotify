import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:music_score/music_score.dart';
import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:sbotify/src/data/database.dart' show AppDatabase;
import 'package:sbotify/src/data/repositories/practice_repository.dart';
import 'package:sbotify/src/data/repositories/score_repository.dart';
import 'package:score_following/score_following.dart';

MusicScore _buildScore() {
  return MusicScore(
    title: 'Nocturne in E-flat',
    composer: 'Frédéric Chopin',
    tempo: 72,
    timeSignature: const MusicTimeSignature(3, 4),
    keySignature: const KeySignature(fifths: -3, mode: 'major'),
    format: ScoreFormat.musicXml,
    sourcePath: '/music/nocturne.musicxml',
    parts: [
      ScorePart(
        id: 'P1',
        name: 'Piano',
        instrument: 'piano',
        midiProgram: 0,
        measures: [
          ScoreMeasure(
            index: 0,
            number: 1,
            startBeat: 0,
            durationBeats: 3,
            notes: [
              ScoreNote(
                id: 'n1',
                pitch: const Pitch(step: StepName.e, octave: 4, alter: -1),
                startBeat: 0,
                durationBeats: 1.5,
                measureNumber: 1,
                voice: 1,
                staff: 1,
                noteValue: NoteValue.quarter,
                dots: 1,
                tieStart: true,
                velocity: 92,
              ),
              ScoreNote(
                id: 'n2',
                pitch: const Pitch(step: StepName.g, octave: 4),
                startBeat: 1.5,
                durationBeats: 1.5,
                measureNumber: 1,
                isChordTone: true,
              ),
              ScoreNote(
                id: 'rest1',
                startBeat: 1.5,
                durationBeats: 0.5,
                measureNumber: 1,
              ),
            ],
          ),
          ScoreMeasure(
            index: 1,
            number: 2,
            startBeat: 3,
            durationBeats: 3,
            implicit: true,
            notes: [
              ScoreNote(
                id: 'n3',
                pitch: const Pitch(step: StepName.b, octave: 3, alter: -1),
                soundingMidi: 58,
                startBeat: 3,
                durationBeats: 3,
                measureNumber: 2,
                voice: 2,
                staff: 2,
                noteValue: NoteValue.half,
                dots: 1,
                tieStop: true,
                isTieContinuation: true,
                accidentalOverride: -1,
              ),
            ],
          ),
        ],
      ),
      ScorePart(
        id: 'P2',
        name: 'Violin',
        instrument: 'violin',
        midiProgram: 40,
        transpositionSemitones: -12,
        measures: [
          ScoreMeasure(
            index: 0,
            number: 1,
            startBeat: 0,
            durationBeats: 3,
            notes: [
              ScoreNote(
                id: 'n4',
                pitch: const Pitch(step: StepName.a, octave: 4),
                soundingMidi: 57,
                startBeat: 0,
                durationBeats: 3,
                measureNumber: 1,
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

PracticeSummary _buildSummary({
  required String title,
  required int startedAtUs,
  required int endedAtUs,
}) {
  return PracticeSummary(
    scoreTitle: title,
    expectedNotes: 10,
    correctNotes: 7,
    uncertainNotes: 1,
    missedNotes: 1,
    incorrectNotes: 2,
    startedAtUs: startedAtUs,
    endedAtUs: endedAtUs,
    timingMeanAbsMs: 38.5,
    timingStdDevMs: 12.25,
    measureSummaries: const [
      MeasureSummary(
        measureNumber: 1,
        expected: 10,
        correct: 7,
        incorrect: 2,
        missed: 1,
      ),
    ],
    partId: 'P1',
  );
}

void main() {
  late AppDatabase database;
  late ScoreRepository scores;
  late PracticeRepository practice;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    scores = ScoreRepository(database);
    practice = PracticeRepository(database);
  });

  tearDown(() => database.close());

  test('seeds the built-in instrument profiles', () async {
    final rows = await database.select(database.instruments).get();
    expect(rows.map((row) => row.id), containsAll(<String>['piano', 'violin']));
    expect(rows, hasLength(6));
  });

  test('round-trips a score with all timing and spelling details', () async {
    final original = _buildScore();
    final importedAt = DateTime.utc(2026, 5, 1, 9, 30);

    await scores.saveScore(
      original,
      id: 'score-1',
      fileName: 'nocturne.musicxml',
      importedAt: importedAt,
    );

    final stored = await scores.findById('score-1');
    expect(stored, isNotNull);
    expect(stored!.title, 'Nocturne in E-flat');
    expect(stored.composer, 'Frédéric Chopin');
    expect(stored.format, 'musicXml');
    expect(stored.tempo, 72);
    expect(stored.totalBeats, 6);
    expect(stored.measureCount, 2);
    expect(stored.partCount, 2);
    expect(stored.timeSignatureLabel, '3/4');
    expect(stored.fileName, 'nocturne.musicxml');
    expect(stored.sourcePath, '/music/nocturne.musicxml');
    expect(
      stored.importedAt.millisecondsSinceEpoch,
      importedAt.millisecondsSinceEpoch,
    );
    expect(stored.practiceCount, 0);

    final loaded = await scores.loadScore('score-1');
    expect(loaded, isNotNull);
    expect(loaded!.title, original.title);
    expect(loaded.composer, original.composer);
    expect(loaded.tempo, original.tempo);
    expect(loaded.timeSignature.numerator, 3);
    expect(loaded.timeSignature.denominator, 4);
    expect(loaded.keySignature.fifths, -3);
    expect(loaded.keySignature.mode, 'major');
    expect(loaded.format, ScoreFormat.musicXml);
    expect(loaded.sourcePath, '/music/nocturne.musicxml');
    expect(loaded.parts, hasLength(2));
    expect(loaded.totalBeats, original.totalBeats);

    final piano = loaded.partById('P1');
    expect(piano, isNotNull);
    expect(piano!.name, 'Piano');
    expect(piano.midiProgram, 0);
    expect(piano.measures, hasLength(2));
    expect(piano.measures[1].implicit, isTrue);

    final first = piano.measures[0].notes[0];
    expect(first.id, 'n1');
    expect(first.pitch!.asciiName, 'Eb4');
    expect(first.pitch!.alter, -1);
    expect(first.startBeat, 0);
    expect(first.durationBeats, 1.5);
    expect(first.noteValue, NoteValue.quarter);
    expect(first.dots, 1);
    expect(first.tieStart, isTrue);
    expect(first.velocity, 92);

    final rest = piano.measures[0].notes[2];
    expect(rest.isRest, isTrue);
    expect(rest.pitch, isNull);

    final continued = piano.measures[1].notes[0];
    expect(continued.soundingMidi, 58);
    expect(continued.midi, 58);
    expect(continued.voice, 2);
    expect(continued.staff, 2);
    expect(continued.tieStop, isTrue);
    expect(continued.isTieContinuation, isTrue);
    expect(continued.accidentalOverride, -1);

    final violin = loaded.partById('P2');
    expect(violin, isNotNull);
    expect(violin!.transpositionSemitones, -12);
    expect(violin.notes.single.soundingMidi, 57);
    expect(violin.notes.single.pitch!.asciiName, 'A4');
  });

  test('saving the same id replaces previous rows', () async {
    await scores.saveScore(_buildScore(), id: 'score-1');
    final shorter = MusicScore(
      title: 'Short',
      tempo: 90,
      parts: [
        ScorePart(
          id: 'P1',
          name: 'Piano',
          measures: const [
            ScoreMeasure(
              index: 0,
              number: 1,
              startBeat: 0,
              durationBeats: 4,
              notes: [
                ScoreNote(
                  id: 'only',
                  pitch: Pitch(step: StepName.c, octave: 4),
                  startBeat: 0,
                  durationBeats: 4,
                  measureNumber: 1,
                ),
              ],
            ),
          ],
        ),
      ],
    );

    await scores.saveScore(shorter, id: 'score-1');

    final loaded = await scores.loadScore('score-1');
    expect(loaded!.title, 'Short');
    expect(loaded.parts, hasLength(1));
    expect(loaded.parts.single.measures, hasLength(1));
    expect(loaded.notes, hasLength(1));
  });

  test('watches scores ordered by recent practice then import', () async {
    await scores.saveScore(
      _buildScore(),
      id: 'old',
      importedAt: DateTime.utc(2026, 1, 1),
    );
    await scores.saveScore(
      _buildScore().copyWith(title: 'Recent'),
      id: 'new',
      importedAt: DateTime.utc(2026, 2, 1),
    );

    final initial = await scores.watchScores().first;
    expect(initial.map((score) => score.id), ['new', 'old']);

    await database.incrementPracticeCount('old', DateTime.utc(2026, 3, 1));
    final watched = await scores.watchScores().first;
    expect(watched.map((score) => score.id), ['old', 'new']);
    expect(watched.first.practiceCount, 1);
    expect(
      watched.first.lastPracticedAt!.millisecondsSinceEpoch,
      DateTime.utc(2026, 3, 1).millisecondsSinceEpoch,
    );
  });

  test('deleting a score removes its children', () async {
    await scores.saveScore(_buildScore(), id: 'score-1');
    await scores.deleteScore('score-1');

    expect(await scores.loadScore('score-1'), isNull);
    final parts = await database.select(database.scoreParts).get();
    final measures = await database.select(database.scoreMeasures).get();
    final notes = await database.select(database.scoreNotes).get();
    expect(parts, isEmpty);
    expect(measures, isEmpty);
    expect(notes, isEmpty);
  });

  test('persists a practice session with note events and updates the score',
      () async {
    await scores.saveScore(
      _buildScore(),
      id: 'score-1',
      importedAt: DateTime.utc(2026, 5, 1),
    );

    final startedAtUs = DateTime.utc(2026, 5, 2, 10).microsecondsSinceEpoch;
    final endedAtUs = startedAtUs + 125000000;
    final summary = _buildSummary(
      title: 'Nocturne in E-flat',
      startedAtUs: startedAtUs,
      endedAtUs: endedAtUs,
    );
    final alignments = [
      const AlignmentResult(
        expectedNoteId: 'n1',
        detectedMidiNotes: [63, 67],
        status: AlignmentStatus.correct,
        confidence: 0.92,
        timingErrorMs: 14,
        currentMeasure: 1,
        stepIndex: 0,
        expectedMidi: 63,
        timestampUs: 1700000,
      ),
      const AlignmentResult(
        expectedNoteId: 'n2',
        detectedMidiNotes: [],
        status: AlignmentStatus.missed,
        confidence: 0.2,
        timingErrorMs: 0,
        currentMeasure: 1,
        stepIndex: 1,
        expectedMidi: 67,
        timestampUs: 1900000,
      ),
      const AlignmentResult(
        expectedNoteId: 'n3',
        detectedMidiNotes: [58],
        status: AlignmentStatus.incorrect,
        confidence: 0.8,
        timingErrorMs: -45,
        currentMeasure: 2,
        stepIndex: 2,
        expectedMidi: 57,
        timestampUs: 2100000,
      ),
      const AlignmentResult(
        expectedNoteId: 'pending',
        detectedMidiNotes: [],
        status: AlignmentStatus.pending,
        confidence: 0,
        timingErrorMs: 0,
        currentMeasure: 2,
        stepIndex: 3,
      ),
    ];

    await practice.saveSession(
      id: 'session-1',
      scoreId: 'score-1',
      instrumentId: 'piano',
      instrumentName: 'Piano',
      summary: summary,
      alignments: alignments,
    );

    final record = await practice.findSession('session-1');
    expect(record, isNotNull);
    expect(record!.scoreId, 'score-1');
    expect(record.scoreTitle, 'Nocturne in E-flat');
    expect(record.instrumentName, 'Piano');
    expect(record.expectedNotes, 10);
    expect(record.correctNotes, 7);
    expect(record.uncertainNotes, 1);
    expect(record.missedNotes, 1);
    expect(record.incorrectNotes, 2);
    expect(record.accuracyPercent, summary.accuracyPercent);
    expect(record.timingMeanAbsMs, 38.5);
    expect(record.timingStdDevMs, 12.25);
    expect(record.durationSeconds, 125);
    expect(record.completed, isTrue);

    final detail = await practice.loadDetail('session-1');
    expect(detail, isNotNull);
    expect(detail!.events, hasLength(3));
    expect(detail.events.map((event) => event.status), [
      AlignmentStatus.correct,
      AlignmentStatus.missed,
      AlignmentStatus.incorrect,
    ]);
    expect(detail.events.first.detectedMidis, [63, 67]);
    expect(detail.events.first.expectedMidi, 63);
    expect(detail.errors, hasLength(2));

    final storedScore = await scores.findById('score-1');
    expect(storedScore!.practiceCount, 1);
    expect(storedScore.lastPracticedAt, isNotNull);

    final history = await practice.watchSessions().first;
    expect(history.map((session) => session.id), ['session-1']);
  });

  test('deleting a score cascades to its practice sessions and events',
      () async {
    await scores.saveScore(_buildScore(), id: 'score-1');
    final startedAtUs = DateTime.utc(2026, 5, 2, 10).microsecondsSinceEpoch;
    await practice.saveSession(
      id: 'session-1',
      scoreId: 'score-1',
      instrumentId: 'piano',
      instrumentName: 'Piano',
      summary: _buildSummary(
        title: 'Nocturne in E-flat',
        startedAtUs: startedAtUs,
        endedAtUs: startedAtUs + 60000000,
      ),
      alignments: const [
        AlignmentResult(
          expectedNoteId: 'n1',
          detectedMidiNotes: [63],
          status: AlignmentStatus.correct,
          confidence: 0.9,
          timingErrorMs: 5,
          currentMeasure: 1,
          stepIndex: 0,
          expectedMidi: 63,
        ),
      ],
    );

    await scores.deleteScore('score-1');

    expect(await practice.findSession('session-1'), isNull);
    final events = await database.select(database.practiceEvents).get();
    expect(events, isEmpty);
  });

  test('deleting a session keeps the score but removes its events', () async {
    await scores.saveScore(_buildScore(), id: 'score-1');
    final startedAtUs = DateTime.utc(2026, 5, 2, 10).microsecondsSinceEpoch;
    await practice.saveSession(
      id: 'session-1',
      scoreId: 'score-1',
      instrumentId: 'piano',
      instrumentName: 'Piano',
      summary: _buildSummary(
        title: 'Nocturne in E-flat',
        startedAtUs: startedAtUs,
        endedAtUs: startedAtUs + 60000000,
      ),
      alignments: const [
        AlignmentResult(
          expectedNoteId: 'n1',
          detectedMidiNotes: [63],
          status: AlignmentStatus.correct,
          confidence: 0.9,
          timingErrorMs: 5,
          currentMeasure: 1,
          stepIndex: 0,
          expectedMidi: 63,
        ),
      ],
    );

    await practice.deleteSession('session-1');

    expect(await practice.findSession('session-1'), isNull);
    expect(await database.select(database.practiceEvents).get(), isEmpty);
    expect(await scores.findById('score-1'), isNotNull);
  });
}
