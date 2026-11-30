/// Standard MIDI File parser.
///
/// Reads format 0/1 files with PPQ timing, merges note-on/note-off pairs across
/// tracks, keeps tempo/time-signature metadata and groups notes into parts by
/// MIDI channel.
library;

import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import '../models/music_score.dart';
import '../models/pitch.dart';
import '../models/score_measure.dart';
import '../models/score_note.dart';
import '../models/score_part.dart';
import '../models/time_signature.dart';

/// General MIDI program names (program numbers are 1-based here).
const _programNames = <String>[
  'Acoustic Grand Piano',
  'Bright Acoustic Piano',
  'Electric Grand Piano',
  'Honky-tonk Piano',
  'Electric Piano 1',
  'Electric Piano 2',
  'Harpsichord',
  'Clavinet',
  'Celesta',
  'Glockenspiel',
  'Music Box',
  'Vibraphone',
  'Marimba',
  'Xylophone',
  'Tubular Bells',
  'Dulcimer',
  'Drawbar Organ',
  'Percussive Organ',
  'Rock Organ',
  'Church Organ',
  'Reed Organ',
  'Accordion',
  'Harmonica',
  'Tango Accordion',
  'Acoustic Guitar (nylon)',
  'Acoustic Guitar (steel)',
  'Electric Guitar (jazz)',
  'Electric Guitar (clean)',
  'Electric Guitar (muted)',
  'Overdriven Guitar',
  'Distortion Guitar',
  'Guitar Harmonics',
  'Acoustic Bass',
  'Electric Bass (finger)',
  'Electric Bass (pick)',
  'Fretless Bass',
  'Slap Bass 1',
  'Slap Bass 2',
  'Synth Bass 1',
  'Synth Bass 2',
  'Violin',
  'Viola',
  'Cello',
  'Contrabass',
  'Tremolo Strings',
  'Pizzicato Strings',
  'Orchestral Harp',
  'Timpani',
  'String Ensemble 1',
  'String Ensemble 2',
  'Synth Strings 1',
  'Synth Strings 2',
  'Choir Aahs',
  'Voice Oohs',
  'Synth Voice',
  'Orchestra Hit',
  'Trumpet',
  'Trombone',
  'Tuba',
  'Muted Trumpet',
  'French Horn',
  'Brass Section',
  'Synth Brass 1',
  'Synth Brass 2',
  'Soprano Sax',
  'Alto Sax',
  'Tenor Sax',
  'Baritone Sax',
  'Oboe',
  'English Horn',
  'Bassoon',
  'Clarinet',
  'Piccolo',
  'Flute',
  'Recorder',
  'Pan Flute',
  'Blown Bottle',
  'Shakuhachi',
  'Whistle',
  'Ocarina',
  'Lead 1 (square)',
  'Lead 2 (sawtooth)',
  'Lead 3 (calliope)',
  'Lead 4 (chiff)',
  'Lead 5 (charang)',
  'Lead 6 (voice)',
  'Lead 7 (fifths)',
  'Lead 8 (bass + lead)',
  'Pad 1 (new age)',
  'Pad 2 (warm)',
  'Pad 3 (polysynth)',
  'Pad 4 (choir)',
  'Pad 5 (bowed)',
  'Pad 6 (metallic)',
  'Pad 7 (halo)',
  'Pad 8 (sweep)',
  'FX 1 (rain)',
  'FX 2 (soundtrack)',
  'FX 3 (crystal)',
  'FX 4 (atmosphere)',
  'FX 5 (brightness)',
  'FX 6 (goblins)',
  'FX 7 (echoes)',
  'FX 8 (sci-fi)',
  'Sitar',
  'Banjo',
  'Shamisen',
  'Koto',
  'Kalimba',
  'Bagpipe',
  'Fiddle',
  'Shanai',
  'Tinkle Bell',
  'Agogo',
  'Steel Drums',
  'Woodblock',
  'Taiko Drum',
  'Melodic Tom',
  'Synth Drum',
  'Reverse Cymbal',
  'Guitar Fret Noise',
  'Breath Noise',
  'Seashore',
  'Bird Tweet',
  'Telephone Ring',
  'Helicopter',
  'Applause',
  'Gunshot',
];

/// Parses Standard MIDI Files.
class MidiScoreParser {
  const MidiScoreParser();

  MusicScore parseBytes(
    Uint8List bytes, {
    String? title,
    String? sourcePath,
  }) {
    final reader = _Cursor(bytes);
    if (!reader.matchAscii('MThd')) {
      throw const FormatException('Not a Standard MIDI File (missing MThd).');
    }
    final headerLength = reader.readUint32();
    if (headerLength < 6) {
      throw const FormatException('Invalid MIDI header length.');
    }
    final format = reader.readUint16();
    final declaredTracks = reader.readUint16();
    final division = reader.readUint16();
    if (headerLength > 6) reader.skip(headerLength - 6);
    if (format > 2) {
      throw FormatException('Unsupported MIDI format $format.');
    }

    if (division & 0x8000 != 0) {
      throw const FormatException(
        'SMPTE-timed MIDI files are not supported; export with PPQ timing.',
      );
    }
    final ticksPerQuarter = division;
    if (ticksPerQuarter <= 0) {
      throw const FormatException('Invalid MIDI division.');
    }

    final trackCount = math.max(declaredTracks, 1);
    final tempos = <int>[];
    var firstTimeSignature = MusicTimeSignature.common;
    var firstKey = KeySignature.cMajor;
    var sawTimeSignature = false;
    var sawKey = false;
    var longestTick = 0;

    final notes = <_RawNote>[];
    final trackNames = <int, String>{};
    final programs = <int, int>{};

    for (var trackIndex = 0; trackIndex < trackCount; trackIndex++) {
      if (!reader.matchAscii('MTrk')) break;
      final length = reader.readUint32();
      final trackReader = _Cursor(reader.readBytes(length));
      _parseTrack(
        trackReader,
        ticksPerQuarter: ticksPerQuarter,
        notes: notes,
        tempos: tempos,
        onTimeSignature: (signature) {
          if (!sawTimeSignature) {
            firstTimeSignature = signature;
            sawTimeSignature = true;
          }
        },
        onKey: (key) {
          if (!sawKey) {
            firstKey = key;
            sawKey = true;
          }
        },
        onTrackName: (name) => trackNames.putIfAbsent(trackIndex, () => name),
        onProgram: (channel, program) =>
            programs.putIfAbsent(channel, () => program),
        onTick: (tick) {
          if (tick > longestTick) longestTick = tick;
        },
      );
    }

    // Close hanging notes at the end of the file.
    for (final note in notes) {
      if (note.endTick <= note.startTick) {
        note.endTick = math.max(note.startTick + 1, longestTick);
      }
    }

    notes.removeWhere(
      (note) => note.midi < 0 || note.midi > 127 || note.channel == 9,
    );

    final byChannel = <int, List<_RawNote>>{};
    for (final note in notes) {
      byChannel.putIfAbsent(note.channel, () => []).add(note);
    }

    final channels = byChannel.keys.toList()..sort();
    final parts = <ScorePart>[];
    for (var index = 0; index < channels.length; index++) {
      final channel = channels[index];
      final channelNotes = byChannel[channel]!
        ..sort((a, b) {
          final byStart = a.startTick.compareTo(b.startTick);
          return byStart != 0 ? byStart : a.midi.compareTo(b.midi);
        });
      final program = programs[channel];
      final instrumentName = program != null && program < _programNames.length
          ? _programNames[program]
          : 'Instrument ${channel + 1}';

      var partName = trackNames.values.firstWhere(
        (name) => name.isNotEmpty,
        orElse: () => instrumentName,
      );
      if (partName.trim().isEmpty) partName = instrumentName;

      parts.add(
        _buildPart(
          id: 'ch$channel',
          name: partName,
          instrument: instrumentName,
          program: program == null ? null : program + 1,
          notes: channelNotes,
          ticksPerQuarter: ticksPerQuarter,
          timeSignature: firstTimeSignature,
          partIndex: index,
        ),
      );
    }

    final tempo = tempos.isEmpty ? 120.0 : 60000000 / tempos.first;

    return MusicScore(
      title: title ?? 'Untitled',
      tempo: tempo.clamp(10.0, 400.0),
      timeSignature: firstTimeSignature,
      keySignature: firstKey,
      parts: parts,
      format: ScoreFormat.midi,
      sourcePath: sourcePath,
    );
  }

  ScorePart _buildPart({
    required String id,
    required String name,
    required String instrument,
    required int? program,
    required List<_RawNote> notes,
    required int ticksPerQuarter,
    required MusicTimeSignature timeSignature,
    required int partIndex,
  }) {
    final measureLength = timeSignature.measureLengthInQuarterNotes;
    final maxBeat = notes.fold<double>(
      0,
      (value, note) =>
          math.max(value, note.endTick / ticksPerQuarter),
    );
    final measureCount = math.max(1, (maxBeat / measureLength).ceil());
    final byMeasure = <int, List<ScoreNote>>{};

    for (var index = 0; index < notes.length; index++) {
      final raw = notes[index];
      final startBeat = raw.startTick / ticksPerQuarter;
      final endBeat = raw.endTick / ticksPerQuarter;
      final duration = math.max(endBeat - startBeat, 1e-4);
      final measureIndex = math.min(
        math.max((startBeat / measureLength).floor(), 0),
        measureCount - 1,
      );
      final scoreNote = ScoreNote(
        id: 'p$partIndex-m${measureIndex + 1}-n$index',
        pitch: Pitch.fromMidi(raw.midi),
        startBeat: startBeat,
        durationBeats: duration,
        measureNumber: measureIndex + 1,
        velocity: raw.velocity,
        partId: id,
        noteValue: NoteValue.fromDuration(duration),
      );
      byMeasure.putIfAbsent(measureIndex, () => []).add(scoreNote);
    }

    final measures = <ScoreMeasure>[
      for (var measureIndex = 0; measureIndex < measureCount; measureIndex++)
        ScoreMeasure(
          index: measureIndex,
          number: measureIndex + 1,
          startBeat: measureIndex * measureLength,
          durationBeats: measureLength,
          notes: List<ScoreNote>.unmodifiable(
            (byMeasure[measureIndex] ?? const <ScoreNote>[])
              ..sort((a, b) => a.startBeat.compareTo(b.startBeat)),
          ),
        ),
    ];

    return ScorePart(
      id: id,
      name: name,
      instrument: instrument,
      midiProgram: program,
      measures: measures,
    );
  }

  void _parseTrack(
    _Cursor reader, {
    required int ticksPerQuarter,
    required List<_RawNote> notes,
    required List<int> tempos,
    required void Function(MusicTimeSignature) onTimeSignature,
    required void Function(KeySignature) onKey,
    required void Function(String) onTrackName,
    required void Function(int channel, int program) onProgram,
    required void Function(int tick) onTick,
  }) {
    var tick = 0;
    var runningStatus = 0;
    final openNotes = <String, List<_OpenNote>>{};

    while (reader.remaining > 0) {
      final delta = reader.readVarLen();
      tick += delta;
      onTick(tick);

      var status = reader.peekUint8();
      if (status >= 0x80) {
        reader.skip(1);
        runningStatus = status;
      } else {
        status = runningStatus;
        if (status == 0) {
          throw const FormatException('MIDI running status without status.');
        }
      }

      if (status == 0xFF) {
        final type = reader.readUint8();
        final length = reader.readVarLen();
        final data = reader.readBytes(length);
        runningStatus = 0;
        switch (type) {
          case 0x51:
            if (length >= 3) {
              final micros = (data[0] << 16) | (data[1] << 8) | data[2];
              if (micros > 0) tempos.add(micros);
            }
            break;
          case 0x58:
            if (length >= 2) {
              final numerator = data[0];
              final denominator = 1 << data[1];
              if (numerator > 0 && denominator > 0) {
                onTimeSignature(
                  MusicTimeSignature(numerator, denominator),
                );
              }
            }
            break;
          case 0x59:
            if (length >= 2) {
              final sf = data[0] > 127 ? data[0] - 256 : data[0];
              onKey(
                KeySignature(
                  fifths: sf,
                  mode: data[1] == 1 ? 'minor' : 'major',
                ),
              );
            }
            break;
          case 0x03:
            onTrackName(
              utf8.decode(data, allowMalformed: true).trim(),
            );
            break;
          case 0x2F:
            break;
          default:
            break;
        }
        continue;
      }

      if (status == 0xF0 || status == 0xF7) {
        final length = reader.readVarLen();
        reader.skip(length);
        runningStatus = 0;
        continue;
      }

      final messageType = status & 0xF0;
      final channel = status & 0x0F;

      switch (messageType) {
        case 0x80:
          final note = reader.readUint8();
          reader.readUint8(); // velocity
          _closeNote(openNotes, channel, note, tick, notes);
          break;
        case 0x90:
          final note = reader.readUint8();
          final velocity = reader.readUint8();
          if (velocity == 0) {
            _closeNote(openNotes, channel, note, tick, notes);
          } else {
            final key = '$channel:$note';
            openNotes.putIfAbsent(key, () => []).add(
              _OpenNote(
                startTick: tick,
                midi: note,
                velocity: velocity,
                channel: channel,
              ),
            );
          }
          break;
        case 0xA0:
          reader.skip(2);
          break;
        case 0xB0:
          reader.skip(2);
          break;
        case 0xC0:
          onProgram(channel, reader.readUint8());
          break;
        case 0xD0:
          reader.skip(1);
          break;
        case 0xE0:
          reader.skip(2);
          break;
        default:
          throw FormatException(
            'Unsupported MIDI status byte 0x${status.toRadixString(16)}',
          );
      }
    }

    // Track ended without note-off: close at the last tick.
    for (final entry in openNotes.entries) {
      for (final open in entry.value) {
        open.endTick = math.max(open.startTick + 1, tick);
        notes.add(open.toNote());
      }
    }
  }

  void _closeNote(
    Map<String, List<_OpenNote>> openNotes,
    int channel,
    int note,
    int tick,
    List<_RawNote> notes,
  ) {
    final key = '$channel:$note';
    final stack = openNotes[key];
    if (stack == null || stack.isEmpty) return;
    final open = stack.removeLast();
    if (stack.isEmpty) openNotes.remove(key);
    open.endTick = tick;
    notes.add(open.toNote());
  }
}

class _OpenNote {
  _OpenNote({
    required this.startTick,
    required this.midi,
    required this.velocity,
    required this.channel,
  });

  final int startTick;
  int endTick = 0;
  final int midi;
  final int velocity;
  final int channel;

  _RawNote toNote() => _RawNote(
    startTick: startTick,
    endTick: endTick,
    midi: midi,
    velocity: velocity,
    channel: channel,
  );
}

class _RawNote {
  _RawNote({
    required this.startTick,
    required this.endTick,
    required this.midi,
    required this.velocity,
    required this.channel,
  });

  final int startTick;
  int endTick;
  final int midi;
  final int velocity;
  final int channel;
}

class _Cursor {
  _Cursor(this._bytes);

  final Uint8List _bytes;
  int _offset = 0;

  int get remaining => _bytes.length - _offset;

  int peekUint8() {
    if (remaining <= 0) {
      throw const FormatException('Unexpected end of MIDI data.');
    }
    return _bytes[_offset];
  }

  int readUint8() {
    final value = peekUint8();
    _offset++;
    return value;
  }

  int readUint16() => (readUint8() << 8) | readUint8();

  int readUint32() =>
      (readUint8() << 24) |
      (readUint8() << 16) |
      (readUint8() << 8) |
      readUint8();

  int readVarLen() {
    var value = 0;
    for (var i = 0; i < 4; i++) {
      final byte = readUint8();
      value = (value << 7) | (byte & 0x7F);
      if (byte & 0x80 == 0) return value;
    }
    throw const FormatException('Invalid MIDI variable-length quantity.');
  }

  Uint8List readBytes(int count) {
    if (count < 0 || count > remaining) {
      throw const FormatException('Unexpected end of MIDI data.');
    }
    final result = Uint8List.sublistView(_bytes, _offset, _offset + count);
    _offset += count;
    return result;
  }

  void skip(int count) {
    if (count < 0 || count > remaining) {
      throw const FormatException('Unexpected end of MIDI data.');
    }
    _offset += count;
  }

  bool matchAscii(String text) {
    if (remaining < text.length) return false;
    for (var i = 0; i < text.length; i++) {
      if (_bytes[_offset + i] != text.codeUnitAt(i)) return false;
    }
    _offset += text.length;
    return true;
  }
}
