import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbotify/app.dart';

void main() {
  testWidgets('starts on the library with an empty score list', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SbotifyApp()));
    await tester.pumpAndSettle();

    expect(find.text('Library'), findsWidgets);
    expect(find.text('No scores yet'), findsOneWidget);
    expect(find.text('Piano'), findsWidgets);
  });

  testWidgets('changes the practice instrument', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SbotifyApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Change'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your instrument'), findsOneWidget);

    await tester.tap(find.text('Violin'));
    await tester.pumpAndSettle();
    expect(find.text('Violin'), findsWidgets);
  });

  testWidgets('navigates between library, history and settings', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SbotifyApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing practised yet'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Works offline'), findsOneWidget);
    expect(find.byIcon(Icons.offline_bolt_outlined), findsOneWidget);
  });
}
