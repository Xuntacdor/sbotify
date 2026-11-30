import 'dart:convert';
import 'dart:typed_data';

/// Minimal Standard MIDI File writer used by tests.
class MidiWriter {
  final _events = <int>[];

  void _varLen(int value) {
    var buffer = value & 0x7F;
    var rest = value >> 7;
    while (rest > 0) {
      buffer = (buffer << 8) | 0x80 | (rest & 0x7F);
      rest >>= 7;
    }
    while (true) {
      final byte = buffer & 0xFF;
      _events.add(byte);
      if (buffer & 0x80 != 0) {
        buffer >>= 8;
      } else {
        break;
      }
    }
  }

  void event(int delta, List<int> bytes) {
    _varLen(delta);
    _events.addAll(bytes);
  }

  void meta(int delta, int type, List<int> data) {
    _varLen(delta);
    _events
      ..add(0xFF)
      ..add(type);
    _varLen(data.length);
    _events.addAll(data);
  }

  List<int> build() {
    meta(0, 0x2F, const []);
    return _events;
  }
}

List<int> uint32(int value) => [
  (value >> 24) & 0xFF,
  (value >> 16) & 0xFF,
  (value >> 8) & 0xFF,
  value & 0xFF,
];

/// A two-track format-1 file: conductor metadata plus one piano channel.
Uint8List buildTestMidi() {
  final header = <int>[
    ...ascii.encode('MThd'),
    0,
    0,
    0,
    6,
    0,
    1,
    0,
    2,
    1,
    0xE0, // 480 ticks per quarter
  ];

  final conductor = MidiWriter();
  conductor.meta(0, 0x03, ascii.encode('Piano'));
  conductor.meta(0, 0x51, const [0x07, 0xA1, 0x20]); // 120 BPM
  conductor.meta(0, 0x58, const [4, 2, 24, 8]); // 4/4
  conductor.meta(0, 0x59, const [1, 0]); // G major
  final conductorData = conductor.build();

  final notes = MidiWriter();
  notes.event(0, const [0xC0, 0x00]); // program 0 -> piano
  notes.event(0, const [0x90, 60, 100]);
  notes.event(480, const [60, 0]); // running-status note-off
  notes.event(0, const [0x90, 64, 90]);
  notes.event(0, const [0x90, 67, 90]);
  notes.event(480, const [0x80, 64, 0]);
  notes.event(0, const [0x80, 67, 0]);
  notes.event(0, const [0x90, 72, 100]);
  notes.event(240, const [0x80, 72, 0]);
  final noteData = notes.build();

  return Uint8List.fromList([
    ...header,
    ...ascii.encode('MTrk'),
    ...uint32(conductorData.length),
    ...conductorData,
    ...ascii.encode('MTrk'),
    ...uint32(noteData.length),
    ...noteData,
  ]);
}
