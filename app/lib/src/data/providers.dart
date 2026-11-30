import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_score/music_score.dart';

import 'database.dart';
import 'models/practice_session_detail.dart';
import 'models/practice_session_record.dart';
import 'models/stored_score.dart';
import 'repositories/practice_repository.dart';
import 'repositories/score_repository.dart';

/// Single application database. Closed when the root container is disposed.
final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final scoreRepositoryProvider = Provider<ScoreRepository>((ref) {
  return ScoreRepository(ref.watch(databaseProvider));
});

final practiceRepositoryProvider = Provider<PracticeRepository>((ref) {
  return PracticeRepository(ref.watch(databaseProvider));
});

/// Scores in the library, most recently practised first.
final libraryScoresProvider = StreamProvider<List<StoredScore>>((ref) {
  return ref.watch(scoreRepositoryProvider).watchScores();
});

/// Full domain score for a stored id.
final storedScoreProvider = FutureProvider.family<MusicScore?, String>((
  ref,
  id,
) {
  return ref.watch(scoreRepositoryProvider).loadScore(id);
});

/// Saved practice sessions, newest first.
final historyProvider = StreamProvider<List<PracticeSessionRecord>>((ref) {
  return ref.watch(practiceRepositoryProvider).watchSessions();
});

/// Saved session plus per-note events.
final practiceDetailProvider =
    FutureProvider.family<PracticeSessionDetail?, String>((ref, id) {
      return ref.watch(practiceRepositoryProvider).loadDetail(id);
    });
