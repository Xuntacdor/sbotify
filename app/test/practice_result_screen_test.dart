import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:sbotify/src/features/results/practice_result_screen.dart';

PracticeSummary _summary() {
  return const PracticeSummary(
    scoreTitle: 'Moonlight Sonata',
    expectedNotes: 4,
    correctNotes: 3,
    uncertainNotes: 0,
    missedNotes: 1,
    incorrectNotes: 0,
    startedAtUs: 0,
    endedAtUs: 60000000,
    timingMeanAbsMs: 24,
    timingStdDevMs: 5,
    measureSummaries: [
      MeasureSummary(
        measureNumber: 1,
        expected: 2,
        correct: 2,
        incorrect: 0,
        missed: 0,
      ),
      MeasureSummary(
        measureNumber: 2,
        expected: 2,
        correct: 1,
        incorrect: 0,
        missed: 1,
      ),
    ],
  );
}

void main() {
  testWidgets('shows the score, stats and measure breakdown', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: PracticeResultScreen(
          summary: _summary(),
          instrumentName: 'Piano',
        ),
      ),
    );

    expect(find.text('75'), findsOneWidget);
    expect(find.text('accuracy'), findsOneWidget);
    expect(find.text('Take complete'), findsOneWidget);
    expect(find.text('Moonlight Sonata'), findsOneWidget);
    expect(find.text('on Piano'), findsOneWidget);
    expect(find.text('3/4'), findsOneWidget);
    expect(find.text('1'), findsWidgets);
    expect(find.text('24 ms'), findsOneWidget);
    expect(find.text('M1'), findsOneWidget);
    expect(find.text('M2'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Done'), 300);
    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('shows a warning when the result could not be saved', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: PracticeResultScreen(
          summary: _summary(),
          completed: false,
          saveError: 'disk full',
        ),
      ),
    );

    expect(find.text('Take stopped early'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('This result could not be saved'),
      300,
    );
    expect(
      find.textContaining('This result could not be saved'),
      findsOneWidget,
    );
  });
}
