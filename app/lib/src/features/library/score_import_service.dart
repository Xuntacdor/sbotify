import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:music_score/music_score.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../data/models/stored_score.dart';
import '../../data/repositories/score_repository.dart';

/// Extensions accepted by the library import flow.
const supportedScoreExtensions = <String>[
  'xml',
  'musicxml',
  'mxl',
  'mid',
  'midi',
];

/// A score file selected by the user, independent of the platform storage.
class ImportedScoreFile {
  const ImportedScoreFile({required this.bytes, required this.fileName});

  final Uint8List bytes;
  final String fileName;
}

/// Opens the native picker and returns the selected score bytes.
typedef ScoreFilePicker = Future<ImportedScoreFile?> Function();

Future<ImportedScoreFile?> pickScoreFileFromDevice() async {
  final file = await FilePicker.pickFile(
    dialogTitle: 'Import a score',
    type: FileType.custom,
    allowedExtensions: supportedScoreExtensions,
  );
  if (file == null) return null;
  return ImportedScoreFile(
    bytes: await file.readAsBytes(),
    fileName: file.name,
  );
}

/// Raised when a selected file cannot be parsed into a usable score.
class ScoreImportException implements Exception {
  const ScoreImportException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'ScoreImportException: $message';
}

/// Parses an imported file, stores a private copy and persists its metadata.
class ScoreImportService {
  ScoreImportService({
    required ScoreRepository repository,
    required Future<Directory> Function() storageDirectory,
    ScoreImporter importer = const ScoreImporter(),
    String Function()? idGenerator,
    DateTime Function()? clock,
  }) : _repository = repository,
       _storageDirectory = storageDirectory,
       _importer = importer,
       _idGenerator = idGenerator ?? const Uuid().v4,
       _clock = clock ?? DateTime.now;

  final ScoreRepository _repository;
  final Future<Directory> Function() _storageDirectory;
  final ScoreImporter _importer;
  final String Function() _idGenerator;
  final DateTime Function() _clock;

  Future<StoredScore> import(ImportedScoreFile file) async {
    if (file.bytes.isEmpty) {
      throw const ScoreImportException('The selected file is empty.');
    }

    final MusicScore parsed;
    try {
      parsed = _importer.importBytes(file.bytes, fileName: file.fileName);
    } on Object catch (error) {
      throw ScoreImportException(
        'Could not read ${file.fileName}. Check that it is a valid '
        'MusicXML, .mxl or MIDI file.',
        error,
      );
    }

    if (parsed.isEmpty) {
      throw const ScoreImportException(
        'The file does not contain any notes to practise.',
      );
    }

    final id = _idGenerator();
    final directory = await _storageDirectory();
    await directory.create(recursive: true);
    final destination = File(
      p.join(directory.path, '$id${_safeExtension(file.fileName)}'),
    );
    await destination.writeAsBytes(file.bytes, flush: true);

    try {
      await _repository.saveScore(
        parsed.copyWith(sourcePath: destination.path),
        id: id,
        sourcePath: destination.path,
        fileName: file.fileName,
        importedAt: _clock(),
      );
    } on Object {
      await _deleteQuietly(destination);
      rethrow;
    }

    final stored = await _repository.findById(id);
    if (stored == null) {
      await _deleteQuietly(destination);
      throw const ScoreImportException(
        'The score could not be saved to the library.',
      );
    }
    return stored;
  }

  static String _safeExtension(String fileName) {
    final extension = p.extension(fileName).toLowerCase();
    final withoutDot = extension.startsWith('.')
        ? extension.substring(1)
        : extension;
    return supportedScoreExtensions.contains(withoutDot)
        ? '.$withoutDot'
        : '.musicxml';
  }

  static Future<void> _deleteQuietly(File file) async {
    try {
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // The library row is the source of truth; a stray copy is harmless.
    }
  }
}

/// Directory under the app documents folder that holds imported scores.
Future<Directory> defaultScoreStorageDirectory() async {
  final documents = await getApplicationDocumentsDirectory();
  return Directory(p.join(documents.path, 'scores'));
}
