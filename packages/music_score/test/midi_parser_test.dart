import 'dart:typed_data';

import 'package:music_score/music_score.dart';
import 'package:test/test.dart';

import 'support/midi_fixture.dart';

void main() {
  const parser = MidiScoreParser();
  final score = parser.parseBytes(buildTestMidi(), title: 'Midi Test');

  test('reads header, tempo, meter and key', () {
    expect(score.title, 'Midi Test');
    expect(score.tempo, closeTo(120, 0.001));
    expect(score.timeSignature, const MusicTimeSignature(4, 4));
    expect(score.keySignature.fifths, 1);
    expect(score.format, ScoreFormat.midi);
  });

  test('merges note on/off pairs into chord groups', () {
    expect(score.steps.map((step) => step.midis).toList(), [
      [60],
      [64, 67],
      [72],
    ]);
    expect(score.steps.map((step) => step.startBeat).toList(), [0, 1, 2]);
    expect(score.steps[0].notes.single.durationBeats, 1);
    expect(score.steps[2].notes.single.durationBeats, 0.5);
  });

  test('groups by channel and reads instrument metadata', () {
    expect(score.parts, hasLength(1));
    final part = score.parts.single;
    expect(part.name, 'Piano');
    expect(part.instrument, 'Acoustic Grand Piano');
    expect(part.midiProgram, 1);
    expect(part.measures.single.notes, hasLength(4));
  });

  test('handles notes without an explicit note-off', () {
    final dangling = MidiWriter()
      ..event(0, const [0x90, 60, 100])
      ..event(480, const [0x90, 62, 100]);
    final data = dangling.build();
    final bytes = Uint8List.fromList([
      ...'MThd'.codeUnits,
      0,
      0,
      0,
      6,
      0,
      0,
      0,
      1,
      0,
      96,
      ...'MTrk'.codeUnits,
      ...uint32(data.length),
      ...data,
    ]);
    final parsed = parser.parseBytes(bytes);
    expect(parsed.steps, isNotEmpty);
    expect(parsed.steps.first.notes.single.durationBeats, greaterThan(0));
  });

  test('rejects invalid files', () {
    expect(
      () => parser.parseBytes(Uint8List.fromList([1, 2, 3, 4])),
      throwsA(isA<FormatException>()),
    );
  });
}
