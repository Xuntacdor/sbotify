import '../database.dart';

/// Lightweight metadata for a score held in the library.
class StoredScore {
  const StoredScore({
    required this.id,
    required this.title,
    required this.composer,
    required this.format,
    required this.tempo,
    required this.totalBeats,
    required this.measureCount,
    required this.partCount,
    required this.timeSignatureNumerator,
    required this.timeSignatureDenominator,
    required this.importedAt,
    required this.practiceCount,
    this.lastPracticedAt,
    this.sourcePath,
    this.fileName,
  });

  factory StoredScore.fromRow(Score row) {
    return StoredScore(
      id: row.id,
      title: row.title,
      composer: row.composer,
      format: row.format,
      tempo: row.tempo,
      totalBeats: row.totalBeats,
      measureCount: row.measureCount,
      partCount: row.partCount,
      timeSignatureNumerator: row.timeSignatureNumerator,
      timeSignatureDenominator: row.timeSignatureDenominator,
      importedAt: row.importedAt,
      lastPracticedAt: row.lastPracticedAt,
      practiceCount: row.practiceCount,
      sourcePath: row.sourcePath,
      fileName: row.fileName,
    );
  }

  final String id;
  final String title;
  final String composer;

  /// Serialized `ScoreFormat` name.
  final String format;

  final double tempo;
  final double totalBeats;
  final int measureCount;
  final int partCount;
  final int timeSignatureNumerator;
  final int timeSignatureDenominator;
  final DateTime importedAt;
  final DateTime? lastPracticedAt;
  final int practiceCount;
  final String? sourcePath;
  final String? fileName;

  bool get hasBeenPractised => practiceCount > 0;

  String get timeSignatureLabel =>
      '$timeSignatureNumerator/$timeSignatureDenominator';

  @override
  bool operator ==(Object other) =>
      other is StoredScore &&
      other.id == id &&
      other.title == title &&
      other.composer == composer &&
      other.format == format &&
      other.tempo == tempo &&
      other.totalBeats == totalBeats &&
      other.measureCount == measureCount &&
      other.partCount == partCount &&
      other.timeSignatureNumerator == timeSignatureNumerator &&
      other.timeSignatureDenominator == timeSignatureDenominator &&
      other.importedAt == importedAt &&
      other.lastPracticedAt == lastPracticedAt &&
      other.practiceCount == practiceCount &&
      other.sourcePath == sourcePath &&
      other.fileName == fileName;

  @override
  int get hashCode => Object.hash(
    id,
    title,
    composer,
    format,
    tempo,
    totalBeats,
    measureCount,
    partCount,
    timeSignatureNumerator,
    timeSignatureDenominator,
    importedAt,
    lastPracticedAt,
    practiceCount,
    sourcePath,
    fileName,
  );

  @override
  String toString() => 'StoredScore($id, $title)';
}
