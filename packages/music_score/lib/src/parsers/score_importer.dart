/// Format detection, `.mxl` decompression and parser dispatch.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import '../models/music_score.dart';
import 'midi_parser.dart';
import 'musicxml_parser.dart';

/// Imports score files from bytes, selecting the right parser automatically.
///
/// Supports `.musicxml`, `.xml`, `.mxl`, `.mid` and `.midi`.
class ScoreImporter {
  const ScoreImporter({
    this.musicXmlParser = const MusicXmlScoreParser(),
    this.midiParser = const MidiScoreParser(),
  });

  final MusicXmlScoreParser musicXmlParser;
  final MidiScoreParser midiParser;

  MusicScore importBytes(
    Uint8List bytes, {
    required String fileName,
    String? title,
    String? sourcePath,
  }) {
    final extension = _extension(fileName);
    final inferredTitle = title ?? _titleFromFileName(fileName);

    if (extension == 'mxl' || _looksLikeZip(bytes)) {
      final xml = _extractMusicXml(bytes);
      final score = musicXmlParser.parse(
        xml,
        title: inferredTitle,
        sourcePath: sourcePath ?? fileName,
      );
      return score.copyWith(format: ScoreFormat.compressedMusicXml);
    }

    if (extension == 'mid' ||
        extension == 'midi' ||
        _looksLikeMidi(bytes)) {
      return midiParser.parseBytes(
        bytes,
        title: inferredTitle,
        sourcePath: sourcePath ?? fileName,
      );
    }

    final source = decodeText(bytes);
    return musicXmlParser.parse(
      source,
      title: inferredTitle,
      sourcePath: sourcePath ?? fileName,
    );
  }

  /// Decodes XML bytes, honouring UTF-8 / UTF-16 BOMs and falling back to
  /// Latin-1 when the payload is not valid UTF-8.
  static String decodeText(Uint8List bytes) {
    if (bytes.length >= 2) {
      if (bytes[0] == 0xFE && bytes[1] == 0xFF) {
        return _decodeUtf16(bytes, littleEndian: false);
      }
      if (bytes[0] == 0xFF && bytes[1] == 0xFE) {
        return _decodeUtf16(bytes, littleEndian: true);
      }
    }
    var offset = 0;
    if (bytes.length >= 3 &&
        bytes[0] == 0xEF &&
        bytes[1] == 0xBB &&
        bytes[2] == 0xBF) {
      offset = 3;
    }
    final decoded = utf8.decode(
      Uint8List.sublistView(bytes, offset),
      allowMalformed: true,
    );
    if (decoded.contains('\uFFFD')) {
      return latin1.decode(bytes);
    }
    return decoded;
  }

  static String _decodeUtf16(Uint8List bytes, {required bool littleEndian}) {
    final units = <int>[];
    for (var i = 2; i + 1 < bytes.length; i += 2) {
      units.add(
        littleEndian
            ? bytes[i] | (bytes[i + 1] << 8)
            : (bytes[i] << 8) | bytes[i + 1],
      );
    }
    return String.fromCharCodes(units);
  }

  static String _extractMusicXml(Uint8List bytes) {
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes);
    } on Object catch (error) {
      throw FormatException('Invalid .mxl archive: $error');
    }

    String? rootPath;
    final container = archive.findFile('META-INF/container.xml') ??
        archive.files
            .where(
              (file) =>
                  file.name.toLowerCase() == 'meta-inf/container.xml',
            )
            .firstOrNull;
    if (container != null) {
      final containerBytes = container.readBytes();
      if (containerBytes != null) {
        final document = XmlDocument.parse(decodeText(containerBytes));
        final rootFile = document.descendantElements
            .where((element) => element.name.local == 'rootfile')
            .firstOrNull;
        rootPath = rootFile?.getAttribute('full-path');
      }
    }

    ArchiveFile? musicXmlFile;
    if (rootPath != null) {
      musicXmlFile =
          archive.findFile(rootPath) ??
          archive.files
              .where(
                (file) => file.name.toLowerCase() == rootPath!.toLowerCase(),
              )
              .firstOrNull;
    }
    musicXmlFile ??= archive.files.firstWhereOrNull(
      (file) =>
          !file.isDirectory &&
          (file.name.toLowerCase().endsWith('.musicxml') ||
              file.name.toLowerCase().endsWith('.xml')) &&
          !file.name.toLowerCase().startsWith('meta-inf/'),
    );

    if (musicXmlFile == null) {
      throw const FormatException('No MusicXML document inside .mxl archive.');
    }
    final data = musicXmlFile.readBytes();
    if (data == null) {
      throw const FormatException('Could not read MusicXML from .mxl archive.');
    }
    return decodeText(data);
  }

  static bool _looksLikeZip(Uint8List bytes) =>
      bytes.length >= 4 && bytes[0] == 0x50 && bytes[1] == 0x4B;

  static bool _looksLikeMidi(Uint8List bytes) =>
      bytes.length >= 4 &&
      bytes[0] == 0x4D &&
      bytes[1] == 0x54 &&
      bytes[2] == 0x68 &&
      bytes[3] == 0x64;

  static String _extension(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot < 0 || dot == fileName.length - 1) return '';
    return fileName.substring(dot + 1).toLowerCase();
  }

  static String _titleFromFileName(String fileName) {
    final base = fileName.split(RegExp(r'[\\/]')).last;
    final dot = base.lastIndexOf('.');
    final title = dot > 0 ? base.substring(0, dot) : base;
    return title.replaceAll('_', ' ').trim();
  }
}

extension on Iterable<ArchiveFile> {
  ArchiveFile? get firstOrNull {
    for (final file in this) {
      return file;
    }
    return null;
  }

  ArchiveFile? firstWhereOrNull(bool Function(ArchiveFile) test) {
    for (final file in this) {
      if (test(file)) return file;
    }
    return null;
  }
}

extension on Iterable<XmlElement> {
  XmlElement? get firstOrNull {
    for (final element in this) {
      return element;
    }
    return null;
  }
}


