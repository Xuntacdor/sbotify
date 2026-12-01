import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:music_score/music_score.dart';
import 'package:sbotify/src/features/score_view/score_renderer.dart';
import 'package:sbotify/src/features/score_view/score_view.dart';

MusicScore _longScore({int measures = 12}) {
  return MusicScore(
    title: 'Long score',
    parts: [
      ScorePart(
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
                ScoreNote(
                  id: 'n${i + 1}',
                  pitch: Pitch.fromMidi(60 + (i % 12)),
                  startBeat: i * 4,
                  durationBeats: 1,
                  measureNumber: i + 1,
                  noteValue: NoteValue.quarter,
                ),
              ],
            ),
        ],
      ),
    ],
  );
}

void main() {
  testWidgets('renders a staff score with note highlights', (tester) async {
    final score = _longScore(measures: 2);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            height: 400,
            child: ScoreView(
              score: score,
              highlights: const {
                'n1': NoteHighlight.active,
                'n2': NoteHighlight.correct,
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ScoreView), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('auto-scrolls toward the followed note', (tester) async {
    final score = _longScore();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            height: 300,
            child: ScoreView(score: score, followNoteId: 'n12'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final scrollable = tester.state<ScrollableState>(
      find.descendant(
        of: find.byType(ScoreView),
        matching: find.byType(Scrollable),
      ),
    );
    expect(scrollable.position.pixels, greaterThan(0));
  });

  testWidgets('shows a message for a score without notes', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            height: 400,
            child: ScoreView(score: MusicScore.empty()),
          ),
        ),
      ),
    );

    expect(find.text('This score has no notes to display.'), findsOneWidget);
  });
}
