/// Contract implemented by every score format parser.
library;

import '../models/music_score.dart';

abstract interface class ScoreParser {
  /// Parses [source] (XML text or decoded binary payload) into a score.
  ///
  /// [title] is used when the file does not carry one.
  MusicScore parse(String source, {String? title, String? sourcePath});
}
