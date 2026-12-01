import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import 'score_import_service.dart';

/// Imports selected files into the private score library.
final scoreImportServiceProvider = Provider<ScoreImportService>((ref) {
  return ScoreImportService(
    repository: ref.watch(scoreRepositoryProvider),
    storageDirectory: defaultScoreStorageDirectory,
  );
});
