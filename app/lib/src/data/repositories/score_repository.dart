import 'package:music_score/music_score.dart';

import '../database.dart';
import '../models/stored_score.dart';

/// Persistence boundary for imported scores.
class ScoreRepository {
  ScoreRepository(this._database);

  final AppDatabase _database;

  Stream<List<StoredScore>> watchScores() {
    return _database.watchScores().map(
      (rows) => rows.map(StoredScore.fromRow).toList(growable: false),
    );
  }

  Future<List<StoredScore>> allScores() async {
    final rows = await _database.allScores();
    return rows.map(StoredScore.fromRow).toList(growable: false);
  }

  Future<StoredScore?> findById(String id) async {
    final row = await _database.scoreById(id);
    return row == null ? null : StoredScore.fromRow(row);
  }

  Future<MusicScore?> loadScore(String id) => _database.loadScore(id);

  Future<void> saveScore(
    MusicScore score, {
    required String id,
    String? sourcePath,
    String? fileName,
    DateTime? importedAt,
  }) {
    return _database.saveScore(
      id,
      score,
      sourcePath: sourcePath,
      fileName: fileName,
      importedAt: importedAt,
    );
  }

  Future<void> deleteScore(String id) => _database.deleteScore(id);
}
