import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:music_score/music_score.dart';
import 'package:test/test.dart';

import 'support/midi_fixture.dart';

const _xml = '''
<score-partwise>
  <part-list><score-part id="P1"><part-name>P</part-name></score-part></part-list>
  <part id="P1"><measure number="1">
    <attributes><divisions>1</divisions></attributes>
    <note><pitch><step>C</step><octave>4</octave></pitch><duration>1</duration><type>quarter</type></note>
  </measure></part>
</score-partwise>''';

void main() {
  const importer = ScoreImporter();

  test('imports plain MusicXML and infers the title', () {
    final score = importer.importBytes(
      Uint8List.fromList(utf8.encode(_xml)),
      fileName: 'my_song.musicxml',
    );
    expect(score.title, 'my song');
    expect(score.format, ScoreFormat.musicXml);
    expect(score.steps.single.midis, [60]);
  });

  test('imports compressed .mxl through META-INF/container.xml', () {
    final archive = Archive()
      ..add(
        ArchiveFile.typedData(
          'META-INF/container.xml',
          Uint8List.fromList(
            utf8.encode(
              '<?xml version="1.0"?><container><rootfiles>'
              '<rootfile full-path="score.musicxml"/></rootfiles></container>',
            ),
          ),
        ),
      )
      ..add(
        ArchiveFile.typedData(
          'score.musicxml',
          Uint8List.fromList(utf8.encode(_xml)),
        ),
      );
    final bytes = ZipEncoder().encodeBytes(archive);
    final score = importer.importBytes(
      bytes,
      fileName: 'song.mxl',
      title: 'Packed',
    );
    expect(score.title, 'Packed');
    expect(score.format, ScoreFormat.compressedMusicXml);
    expect(score.steps.single.midis, [60]);
  });

  test('falls back to the first XML file in an .mxl archive', () {
    final archive = Archive()
      ..add(
        ArchiveFile.typedData(
          'nested/piece.xml',
          Uint8List.fromList(utf8.encode(_xml)),
        ),
      );
    final score = importer.importBytes(
      ZipEncoder().encodeBytes(archive),
      fileName: 'song.mxl',
    );
    expect(score.steps.single.midis, [60]);
  });

  test('imports MIDI and detects it by content', () {
    final score = importer.importBytes(buildTestMidi(), fileName: 'unknown.bin');
    expect(score.format, ScoreFormat.midi);
    expect(score.steps, hasLength(3));
  });

  test('decodes UTF-16 MusicXML with a BOM', () {
    final units = <int>[0xFE, 0xFF];
    for (final unit in _xml.codeUnits) {
      units
        ..add((unit >> 8) & 0xFF)
        ..add(unit & 0xFF);
    }
    final score = importer.importBytes(
      Uint8List.fromList(units),
      fileName: 'utf16.xml',
    );
    expect(score.steps.single.midis, [60]);
  });

  test('decodes a UTF-8 BOM', () {
    final score = importer.importBytes(
      Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(_xml)]),
      fileName: 'bom.xml',
    );
    expect(score.title, 'bom');
    expect(score.steps.single.midis, [60]);
  });

  test('rejects unreadable archives', () {
    expect(
      () => importer.importBytes(
        Uint8List.fromList([0x50, 0x4B, 0x03, 0x04, 1, 2, 3]),
        fileName: 'broken.mxl',
      ),
      throwsA(isA<FormatException>()),
    );
  });
}
