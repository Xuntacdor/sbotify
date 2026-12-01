import 'package:flutter_test/flutter_test.dart';
import 'package:music_score/music_score.dart';
import 'package:sbotify/src/features/score_view/score_layout.dart';

ScoreNote _note(
  String id,
  int midi,
  double startBeat, {
  int measureNumber = 1,
  int staff = 1,
  double duration = 1,
}) {
  return ScoreNote(
    id: id,
    pitch: Pitch.fromMidi(midi),
    startBeat: startBeat,
    durationBeats: duration,
    measureNumber: measureNumber,
    staff: staff,
  );
}

ScorePart _singlePart({int measures = 2, int staff = 1}) {
  return ScorePart(
    id: 'P1',
    name: 'Piano',
    measures: [
      for (var i = 0; i < measures; i++)
        ScoreMeasure(
          index: i,
          number: i + 1,
          startBeat: i * 4,
          durationBeats: 4,
          notes: [
            _note(
              'm${i + 1}a',
              60 + (i % 3),
              i * 4,
              measureNumber: i + 1,
              staff: staff,
            ),
            _note(
              'm${i + 1}b',
              64 + (i % 3),
              i * 4 + 1,
              measureNumber: i + 1,
              staff: staff,
            ),
            ScoreNote(
              id: 'm${i + 1}rest',
              startBeat: i * 4 + 2,
              durationBeats: 2,
              measureNumber: i + 1,
              staff: staff,
            ),
          ],
        ),
    ],
  );
}

void main() {
  const engine = ScoreLayoutEngine();

  test('places every note id and keeps them inside their measure', () {
    final score = MusicScore(title: 'Layout', parts: [_singlePart()]);
    final layout = engine.layout(score, const ScoreLayoutConfig(maxWidth: 360));

    expect(layout.size.width, 360);
    expect(layout.systems, isNotEmpty);
    expect(
      layout.noteBounds.keys,
      containsAll(<String>['m1a', 'm1b', 'm1rest']),
    );
    expect(layout.notes, hasLength(6));
    expect(layout.noteBounds, hasLength(6));

    for (final note in layout.notes) {
      final measure = layout.measures[note.measureIndex];
      expect(measure.bounds.contains(note.center), isTrue);
      expect(layout.boundsForNote(note.note.id), note.bounds);
    }

    expect(layout.measureLayoutByNumber(1), isNotNull);
    expect(layout.measureLayoutByNumber(2), isNotNull);
    expect(layout.measureLayoutByNumber(99), isNull);
  });

  test('orders pitches from high to low on the staff', () {
    final score = MusicScore(
      title: 'Pitch order',
      parts: [
        ScorePart(
          id: 'P1',
          name: 'Piano',
          measures: [
            ScoreMeasure(
              index: 0,
              number: 1,
              startBeat: 0,
              durationBeats: 4,
              notes: [_note('low', 60, 0), _note('high', 72, 1)],
            ),
          ],
        ),
      ],
    );
    final layout = engine.layout(score, const ScoreLayoutConfig(maxWidth: 360));
    final low = layout.noteLayoutById('low')!;
    final high = layout.noteLayoutById('high')!;

    expect(high.center.dy, lessThan(low.center.dy));
    expect(high.center.dx, greaterThan(low.center.dx));
  });

  test('wraps measures into systems that fit the available width', () {
    final score = MusicScore(title: 'Long', parts: [_singlePart(measures: 10)]);
    final layout = engine.layout(
      score,
      const ScoreLayoutConfig(maxWidth: 360, maxMeasuresPerSystem: 3),
    );

    expect(layout.systems, hasLength(4));
    expect(layout.measures, hasLength(10));
    expect(
      layout.systems.every((system) => system.bounds.right <= 360),
      isTrue,
    );
    expect(
      layout.systems.every((system) => system.measureIndices.length <= 3),
      isTrue,
    );
    expect(layout.boundsForNote('m10a'), isNotNull);
  });

  test('restricts layout to the requested part', () {
    final score = MusicScore(
      title: 'Parts',
      parts: [
        ScorePart(
          id: 'P1',
          name: 'Piano',
          measures: [
            ScoreMeasure(
              index: 0,
              number: 1,
              startBeat: 0,
              durationBeats: 4,
              notes: [_note('p1', 60, 0)],
            ),
          ],
        ),
        ScorePart(
          id: 'P2',
          name: 'Violin',
          measures: [
            ScoreMeasure(
              index: 0,
              number: 1,
              startBeat: 0,
              durationBeats: 4,
              notes: [_note('p2', 67, 0)],
            ),
          ],
        ),
      ],
    );

    final first = engine.layout(score, const ScoreLayoutConfig(maxWidth: 360));
    final second = engine.layout(
      score,
      const ScoreLayoutConfig(maxWidth: 360, partId: 'P2'),
    );

    expect(first.partId, 'P1');
    expect(first.noteBounds.keys, ['p1']);
    expect(second.partId, 'P2');
    expect(second.noteBounds.keys, ['p2']);
  });

  test('creates a grand staff when notes use staff 2', () {
    final score = MusicScore(
      title: 'Grand staff',
      parts: [
        ScorePart(
          id: 'P1',
          name: 'Piano',
          measures: [
            ScoreMeasure(
              index: 0,
              number: 1,
              startBeat: 0,
              durationBeats: 4,
              notes: [
                _note('treble', 72, 0, staff: 1),
                _note('bass', 48, 1, staff: 2),
              ],
            ),
          ],
        ),
      ],
    );
    final layout = engine.layout(score, const ScoreLayoutConfig(maxWidth: 360));

    expect(layout.systems.single.staffTops, hasLength(2));
    final treble = layout.noteLayoutById('treble')!;
    final bass = layout.noteLayoutById('bass')!;
    expect(treble.staffIndex, 0);
    expect(bass.staffIndex, 1);
    expect(bass.staffTop, greaterThan(treble.staffTop));
    expect(bass.center.dy, greaterThan(treble.center.dy));
  });

  test('is deterministic for the same score and config', () {
    final score = MusicScore(title: 'Stable', parts: [_singlePart()]);
    const config = ScoreLayoutConfig(maxWidth: 320);

    final first = engine.layout(score, config);
    final second = engine.layout(score, config);

    expect(first.size, second.size);
    expect(first.noteBounds, second.noteBounds);
  });

  test('returns an empty layout for an empty score', () {
    final layout = engine.layout(
      MusicScore.empty(),
      const ScoreLayoutConfig(maxWidth: 300),
    );

    expect(layout.isEmpty, isTrue);
    expect(layout.noteBounds, isEmpty);
    expect(layout.size.width, 300);
  });
}
