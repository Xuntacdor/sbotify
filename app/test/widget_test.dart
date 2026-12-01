import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbotify/app.dart';
import 'package:sbotify/src/data/database.dart';
import 'package:sbotify/src/data/models/practice_session_record.dart';
import 'package:sbotify/src/data/models/stored_score.dart';
import 'package:sbotify/src/data/providers.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  List<StoredScore> scores = const <StoredScore>[],
}) async {
  final database = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(database.close);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
        libraryScoresProvider.overrideWith(
          (ref) => Stream<List<StoredScore>>.value(scores),
        ),
        historyProvider.overrideWith(
          (ref) => Stream<List<PracticeSessionRecord>>.value(
            const <PracticeSessionRecord>[],
          ),
        ),
      ],
      child: const SbotifyApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('starts on the library with an empty score list', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Library'), findsWidgets);
    expect(find.text('No scores yet'), findsOneWidget);
    expect(find.text('Piano'), findsWidgets);
  });

  testWidgets('lists imported scores', (tester) async {
    await _pumpApp(
      tester,
      scores: [
        StoredScore(
          id: 'score-1',
          title: 'Moonlight Sonata',
          composer: 'L. van Beethoven',
          format: 'musicXml',
          tempo: 72,
          totalBeats: 64,
          measureCount: 16,
          partCount: 1,
          timeSignatureNumerator: 4,
          timeSignatureDenominator: 4,
          importedAt: DateTime(2026, 5, 1),
          practiceCount: 2,
        ),
      ],
    );

    expect(find.text('No scores yet'), findsNothing);
    expect(find.text('Moonlight Sonata'), findsOneWidget);
    expect(find.text('L. van Beethoven'), findsOneWidget);
    expect(find.text('4/4 · 72 BPM · 16 measures'), findsOneWidget);
    expect(find.text('2×'), findsOneWidget);
  });

  testWidgets('offers practice, preview and demo actions for a score', (
    tester,
  ) async {
    await _pumpApp(
      tester,
      scores: [
        StoredScore(
          id: 'score-1',
          title: 'Moonlight Sonata',
          composer: 'L. van Beethoven',
          format: 'musicXml',
          tempo: 72,
          totalBeats: 64,
          measureCount: 16,
          partCount: 1,
          timeSignatureNumerator: 4,
          timeSignatureDenominator: 4,
          importedAt: DateTime(2026, 5, 1),
          practiceCount: 0,
        ),
      ],
    );

    await tester.tap(find.text('Moonlight Sonata'));
    await tester.pumpAndSettle();

    expect(find.text('Practise'), findsOneWidget);
    expect(find.text('Preview'), findsOneWidget);
    expect(find.text('Try demo'), findsOneWidget);
  });

  testWidgets('changes the practice instrument', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Change'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your instrument'), findsOneWidget);

    await tester.tap(find.text('Violin'));
    await tester.pumpAndSettle();
    expect(find.text('Violin'), findsWidgets);
  });

  testWidgets('navigates between library, history and settings', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing practised yet'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Works offline'), findsOneWidget);
    expect(find.byIcon(Icons.offline_bolt_outlined), findsOneWidget);
  });
}
