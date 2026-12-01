import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbotify/src/data/database.dart' show AppDatabase;
import 'package:sbotify/src/data/repositories/score_repository.dart';
import 'package:sbotify/src/features/library/score_import_service.dart';

const _musicXml = '''
<?xml version="1.0" encoding="UTF-8"?>
<score-partwise version="4.0">
  <work><work-title>Inner Title</work-title></work>
  <identification><creator type="composer">A. Composer</creator></identification>
  <part-list>
    <score-part id="P1">
      <part-name>Piano</part-name>
      <score-instrument id="I1"><instrument-name>Piano</instrument-name></score-instrument>
      <midi-instrument id="I1"><midi-program>1</midi-program></midi-instrument>
    </score-part>
  </part-list>
  <part id="P1">
    <measure number="1">
      <attributes>
        <divisions>1</divisions>
        <key><fifths>0</fifths><mode>major</mode></key>
        <time><beats>4</beats><beat-type>4</beat-type></time>
      </attributes>
      <direction>
        <direction-type>
          <metronome><beat-unit>quarter</beat-unit><per-minute>96</per-minute></metronome>
        </direction-type>
      </direction>
      <note>
        <pitch><step>C</step><octave>4</octave></pitch>
        <duration>2</duration><voice>1</voice><type>half</type>
      </note>
      <note>
        <pitch><step>G</step><octave>4</octave></pitch>
        <duration>2</duration><voice>1</voice><type>half</type>
      </note>
    </measure>
  </part>
</score-partwise>
''';

void main() {
  late AppDatabase database;
  late ScoreRepository repository;
  late Directory storage;
  late ScoreImportService service;
  var sequence = 0;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = ScoreRepository(database);
    storage = await Directory.systemTemp.createTemp('sbotify-import-');
    sequence = 0;
    service = ScoreImportService(
      repository: repository,
      storageDirectory: () async => storage,
      idGenerator: () => 'score-${++sequence}',
      clock: () => DateTime.utc(2026, 6, 1, 8),
    );
  });

  tearDown(() async {
    await database.close();
    if (await storage.exists()) await storage.delete(recursive: true);
  });

  test('parses, copies and stores a MusicXML score', () async {
    final imported = await service.import(
      ImportedScoreFile(
        bytes: Uint8List.fromList(utf8.encode(_musicXml)),
        fileName: 'Moonlight.MUSICXML',
      ),
    );

    expect(imported.id, 'score-1');
    expect(imported.title, 'Inner Title');
    expect(imported.composer, 'A. Composer');
    expect(imported.format, 'musicXml');
    expect(imported.tempo, 96);
    expect(imported.measureCount, 1);
    expect(imported.partCount, 1);
    expect(imported.fileName, 'Moonlight.MUSICXML');
    expect(imported.sourcePath, isNotNull);
    expect(
      imported.importedAt.millisecondsSinceEpoch,
      DateTime.utc(2026, 6, 1, 8).millisecondsSinceEpoch,
    );

    final copy = File(imported.sourcePath!);
    expect(await copy.exists(), isTrue);
    expect(copy.path, endsWith('score-1.musicxml'));
    expect(await copy.readAsString(), _musicXml);

    final loaded = await repository.loadScore('score-1');
    expect(loaded, isNotNull);
    expect(loaded!.sourcePath, copy.path);
    expect(loaded.notes, hasLength(2));
    expect(loaded.notes.map((note) => note.midi), [60, 67]);
  });

  test('creates a fresh id and copy for every import', () async {
    final file = ImportedScoreFile(
      bytes: Uint8List.fromList(utf8.encode(_musicXml)),
      fileName: 'moonlight.musicxml',
    );

    final first = await service.import(file);
    final second = await service.import(file);

    expect(first.id, isNot(second.id));
    expect(first.sourcePath, isNot(second.sourcePath));
    expect(await File(first.sourcePath!).exists(), isTrue);
    expect(await File(second.sourcePath!).exists(), isTrue);
    expect(await repository.allScores(), hasLength(2));
  });

  test('rejects malformed files without storing anything', () async {
    await expectLater(
      service.import(
        ImportedScoreFile(
          bytes: utf8.encode('this is not music'),
          fileName: 'broken.musicxml',
        ),
      ),
      throwsA(isA<ScoreImportException>()),
    );

    expect(await repository.allScores(), isEmpty);
    expect(await storage.list().toList(), isEmpty);
  });

  test('rejects empty files before touching storage', () async {
    await expectLater(
      service.import(
        ImportedScoreFile(bytes: Uint8List(0), fileName: 'empty.xml'),
      ),
      throwsA(isA<ScoreImportException>()),
    );

    expect(await repository.allScores(), isEmpty);
    expect(await storage.list().toList(), isEmpty);
  });
}
