/// MusicXML (partwise) parser.
///
/// The timeline is walked with an explicit `divisions` cursor so every note
/// receives an absolute onset in quarter notes, independent of the notated
/// tempo. This is what makes tempo-independent score following possible.
library;

import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:xml/xml.dart';

import '../models/music_score.dart';
import '../models/pitch.dart';
import '../models/score_measure.dart';
import '../models/score_note.dart';
import '../models/score_part.dart';
import '../models/time_signature.dart';
import 'score_parser.dart';

/// Parses uncompressed MusicXML (`.musicxml` / `.xml`).
///
/// Supported notation: sharps/flats, key signatures, accidentals, octaves,
/// grace notes, chords, ties, rests, multiple voices, multiple staves,
/// backup/forward moves and tempo/time signature changes.
class MusicXmlScoreParser implements ScoreParser {
  const MusicXmlScoreParser();

  @override
  MusicScore parse(String source, {String? title, String? sourcePath}) {
    final document = XmlDocument.parse(source);
    final root = _scoreRoot(document);

    if (root.name.local == 'score-timewise') {
      throw const FormatException(
        'score-timewise MusicXML is not supported yet; export as score-partwise.',
      );
    }

    final titleText =
        _text(root, 'movement-title') ??
        _text(_child(root, 'work'), 'work-title') ??
        title ??
        'Untitled';

    final composer = _creators(root)
        .where((creator) => creator.getAttribute('type') == 'composer')
        .map((creator) => creator.innerText.trim())
        .firstWhere((value) => value.isNotEmpty, orElse: () => '');

    final partInfos = _parsePartList(root);
    final partElements = _children(root, 'part').toList(growable: false);
    if (partElements.isEmpty) {
      throw const FormatException('MusicXML file does not contain any <part>.');
    }

    final parts = <ScorePart>[];
    var firstTimeSignature = MusicTimeSignature.common;
    var firstKey = KeySignature.cMajor;
    var tempo = 0.0;
    var sawTimeSignature = false;
    var sawKey = false;

    for (var partIndex = 0; partIndex < partElements.length; partIndex++) {
      final element = partElements[partIndex];
      final id = element.getAttribute('id') ?? 'P${partIndex + 1}';
      final info = partInfos[id];
      final parsed = _PartParser().parse(
        element,
        partId: id,
        partIndex: partIndex,
        tempoAccumulator: (value) {
          if (tempo == 0) tempo = value;
        },
      );

      if (!sawTimeSignature) {
        firstTimeSignature = parsed.timeSignature;
        sawTimeSignature = true;
      }
      if (!sawKey) {
        firstKey = parsed.keySignature;
        sawKey = true;
      }

      parts.add(
        ScorePart(
          id: id,
          name: info?.name ?? 'Part ${partIndex + 1}',
          instrument: info?.instrument ?? 'piano',
          midiProgram: info?.midiProgram,
          transpositionSemitones: parsed.transpositionSemitones,
          measures: parsed.measures,
        ),
      );
    }

    if (tempo <= 0) tempo = 120;

    return MusicScore(
      title: titleText,
      composer: composer,
      tempo: tempo,
      timeSignature: firstTimeSignature,
      keySignature: firstKey,
      parts: parts,
      format: ScoreFormat.musicXml,
      sourcePath: sourcePath,
    );
  }

  // ---------------------------------------------------------------------------
  // Document helpers
  // ---------------------------------------------------------------------------

  XmlElement _scoreRoot(XmlDocument document) {
    final root = document.rootElement;
    if (root.name.local == 'score-partwise' ||
        root.name.local == 'score-timewise') {
      return root;
    }
    for (final element in root.descendantElements) {
      if (element.name.local == 'score-partwise' ||
          element.name.local == 'score-timewise') {
        return element;
      }
    }
    throw const FormatException(
      'Not a MusicXML file: missing <score-partwise> root element.',
    );
  }

  List<XmlElement> _creators(XmlElement root) {
    final identification = _child(root, 'identification');
    if (identification == null) return const [];
    return _children(identification, 'creator').toList(growable: false);
  }

  Map<String, _PartInfo> _parsePartList(XmlElement root) {
    final result = <String, _PartInfo>{};
    final partList = _child(root, 'part-list');
    if (partList == null) return result;
    for (final scorePart in _children(partList, 'score-part')) {
      final id = scorePart.getAttribute('id');
      if (id == null) continue;
      final midiInstrument = _children(scorePart, 'midi-instrument');
      final scoreInstruments = _children(scorePart, 'score-instrument').toList(
        growable: false,
      );
      final programText = midiInstrument.isEmpty
          ? null
          : _text(midiInstrument.first, 'midi-program');
      String? instrumentName;
      for (final instrument in scoreInstruments) {
        final name = _text(instrument, 'instrument-name');
        if (name != null && name.isNotEmpty) {
          instrumentName = name;
          break;
        }
      }
      result[id] = _PartInfo(
        name:
            _text(scorePart, 'part-name') ??
            _text(_child(scorePart, 'part-name-display'), 'display-text') ??
            'Part',
        instrument: instrumentName ?? 'piano',
        midiProgram: int.tryParse(programText ?? ''),
      );
    }
    return result;
  }

  static String? _text(XmlElement? element, String childName) {
    if (element == null) return null;
    final child = _child(element, childName);
    final value = child?.innerText.trim();
    return value == null || value.isEmpty ? null : value;
  }

  static XmlElement? _child(XmlElement? element, String localName) {
    if (element == null) return null;
    for (final child in element.childElements) {
      if (child.name.local == localName) return child;
    }
    return null;
  }

  static Iterable<XmlElement> _children(XmlElement? element, String localName) {
    if (element == null) return const [];
    return element.childElements.where(
      (child) => child.name.local == localName,
    );
  }

  static Iterable<XmlElement> _descendants(
    XmlElement element,
    String localName,
  ) => element.descendantElements.where((e) => e.name.local == localName);
}

class _PartInfo {
  const _PartInfo({
    required this.name,
    required this.instrument,
    this.midiProgram,
  });

  final String name;
  final String instrument;
  final int? midiProgram;
}

class _ParsedPart {
  const _ParsedPart({
    required this.measures,
    required this.timeSignature,
    required this.keySignature,
    required this.transpositionSemitones,
  });

  final List<ScoreMeasure> measures;
  final MusicTimeSignature timeSignature;
  final KeySignature keySignature;
  final int transpositionSemitones;
}

class _MeasureMeta {
  _MeasureMeta({
    required this.number,
    required this.startBeat,
    required this.implicit,
  });

  final int number;
  final double startBeat;
  final bool implicit;
  double durationBeats = 0;
  final List<int> noteIndices = <int>[];
}

class _PartParser {
  double _divisions = 1;
  MusicTimeSignature _timeSignature = MusicTimeSignature.common;
  KeySignature _keySignature = KeySignature.cMajor;
  int _transposition = 0;

  _ParsedPart parse(
    XmlElement partElement, {
    required String partId,
    required int partIndex,
    required void Function(double tempo) tempoAccumulator,
  }) {
    final notes = <ScoreNote>[];
    final measuresMeta = <_MeasureMeta>[];
    final openTies = <String, int>{};
    var cursor = 0.0;
    var noteCounter = 0;

    final measureElements = _children(partElement, 'measure').toList(
      growable: false,
    );

    for (var measureIndex = 0; measureIndex < measureElements.length; measureIndex++) {
      final measureElement = measureElements[measureIndex];
      final measureNumber = _measureNumber(
        measureElement.getAttribute('number'),
        measureIndex + 1,
      );
      final meta = _MeasureMeta(
        number: measureNumber,
        startBeat: cursor,
        implicit:
            measureElement.getAttribute('implicit') == 'yes' ||
            measureNumber == 0,
      );
      final measureStart = cursor;
      var maxCursor = cursor;
      double? previousOnset;
      double previousDuration = 0;

      for (final child in measureElement.childElements) {
        switch (child.name.local) {
          case 'attributes':
            _applyAttributes(child);
            break;
          case 'note':
            final known = notes.length;
            final parsed = _parseNote(
              child,
              partId: partId,
              partIndex: partIndex,
              measureNumber: measureNumber,
              index: noteCounter,
              isChord: MusicXmlScoreParser._child(child, 'chord') != null,
              previousOnset: previousOnset,
              previousDuration: previousDuration,
              cursor: cursor,
              divisions: _divisions,
            );
            if (parsed == null) break;
            noteCounter++;
            final isGrace = parsed.note.isGrace;
            if (!parsed.isChord) {
              previousOnset = parsed.note.startBeat;
              previousDuration = parsed.note.durationBeats;
              if (!isGrace) {
                cursor = parsed.note.endBeat;
                if (cursor > maxCursor) maxCursor = cursor;
              }
            } else {
              final chordEnd = parsed.note.endBeat;
              if (chordEnd > maxCursor) maxCursor = chordEnd;
            }

            final tieKey =
                '${parsed.note.voice}:${parsed.note.staff}:${parsed.note.midi}';
            final tieTarget =
                parsed.tieStop && !isGrace ? openTies[tieKey] : null;
            if (tieTarget != null && tieTarget < known) {
              final previous = notes[tieTarget];
              final mergedDuration = math.max(
                previous.durationBeats,
                parsed.note.endBeat - previous.startBeat,
              );
              notes[tieTarget] = previous.copyWith(
                durationBeats: mergedDuration,
                tieStart: parsed.tieStart || previous.tieStart,
              );
              if (!parsed.tieStart) openTies.remove(tieKey);
              meta.noteIndices.add(notes.length);
              notes.add(
                parsed.note.copyWith(
                  isTieContinuation: true,
                  velocity: previous.velocity,
                ),
              );
              break;
            }

            meta.noteIndices.add(notes.length);
            notes.add(parsed.note);
            if (parsed.tieStart && !isGrace) {
              openTies[tieKey] = notes.length - 1;
            }
            break;
          case 'backup':
            final duration = _durationValue(child, _divisions);
            cursor = math.max(measureStart, cursor - duration);
            break;
          case 'forward':
            cursor += _durationValue(child, _divisions);
            if (cursor > maxCursor) maxCursor = cursor;
            break;
          case 'direction':
            final tempo = _parseTempo(child);
            if (tempo != null) tempoAccumulator(tempo);
            break;
          default:
            break;
        }
      }

      meta.durationBeats = math.max(
        maxCursor - measureStart,
        _emptyMeasureLength(measureElement, meta),
      );
      if (meta.durationBeats <= 0) {
        meta.durationBeats = _timeSignature.measureLengthInQuarterNotes;
      }
      cursor = math.max(cursor, measureStart + meta.durationBeats);
      measuresMeta.add(meta);
    }

    final measures = <ScoreMeasure>[];
    for (var index = 0; index < measuresMeta.length; index++) {
      final meta = measuresMeta[index];
      final measureNotes = <ScoreNote>[
        for (final noteIndex in meta.noteIndices) notes[noteIndex],
      ];
      measures.add(
        ScoreMeasure(
          index: index,
          number: meta.number,
          startBeat: meta.startBeat,
          durationBeats: meta.durationBeats,
          notes: List<ScoreNote>.unmodifiable(measureNotes),
          implicit: meta.implicit,
        ),
      );
    }

    return _ParsedPart(
      measures: List<ScoreMeasure>.unmodifiable(measures),
      timeSignature: _timeSignature,
      keySignature: _keySignature,
      transpositionSemitones: _transposition,
    );
  }

  double _emptyMeasureLength(XmlElement measure, _MeasureMeta meta) {
    // Pickup measures keep their actual length; empty regular measures take the
    // full time signature so layout and following stay stable.
    if (meta.implicit) return 0;
    if (MusicXmlScoreParser._children(measure, 'note').isEmpty &&
        MusicXmlScoreParser._children(measure, 'forward').isEmpty &&
        MusicXmlScoreParser._children(measure, 'backup').isEmpty) {
      return _timeSignature.measureLengthInQuarterNotes;
    }
    return 0;
  }

  void _applyAttributes(XmlElement attributes) {
    final divisions = MusicXmlScoreParser._text(attributes, 'divisions');
    final parsedDivisions = int.tryParse(divisions ?? '');
    if (parsedDivisions != null && parsedDivisions > 0) {
      _divisions = parsedDivisions.toDouble();
    }

    final key = MusicXmlScoreParser._child(attributes, 'key');
    if (key != null) {
      final fifths = int.tryParse(
        MusicXmlScoreParser._text(key, 'fifths') ?? '',
      );
      if (fifths != null) {
        _keySignature = KeySignature(
          fifths: fifths,
          mode: MusicXmlScoreParser._text(key, 'mode') ?? 'major',
        );
      }
    }

    final time = MusicXmlScoreParser._child(attributes, 'time');
    if (time != null) {
      final beatsText = MusicXmlScoreParser._text(time, 'beats');
      final beatType = int.tryParse(
        MusicXmlScoreParser._text(time, 'beat-type') ?? '',
      );
      final beats = _sumCompoundBeats(beatsText);
      if (beats != null && beatType != null && beatType > 0) {
        _timeSignature = MusicTimeSignature(beats, beatType);
      }
    }

    final transpose = MusicXmlScoreParser._child(attributes, 'transpose');
    if (transpose != null) {
      final chromatic = MusicXmlScoreParser._text(transpose, 'chromatic');
      final value = int.tryParse(chromatic ?? '') ?? 0;
      _transposition = value;
    }
  }

  double? _parseTempo(XmlElement direction) {
    final sound = MusicXmlScoreParser._child(direction, 'sound');
    final tempoAttribute = sound?.getAttribute('tempo');
    if (tempoAttribute != null) {
      final value = double.tryParse(tempoAttribute);
      if (value != null && value >= 10 && value <= 400) return value;
    }
    final metronome = MusicXmlScoreParser._descendants(
      direction,
      'metronome',
    ).firstOrNull;
    if (metronome != null) {
      final perMinute = double.tryParse(
        MusicXmlScoreParser._text(metronome, 'per-minute') ?? '',
      );
      if (perMinute == null) return null;
      final unit = MusicXmlScoreParser._text(metronome, 'beat-unit');
      final dots =
          MusicXmlScoreParser._children(metronome, 'beat-unit-dot').length;
      final factor = switch (unit) {
        'whole' => 4.0,
        'half' => 2.0,
        'eighth' => 0.5,
        '16th' => 0.25,
        '32nd' => 0.125,
        _ => 1.0,
      };
      final dottedFactor = dots > 0 ? factor * (2 - math.pow(0.5, dots)) : factor;
      final bpm = perMinute * dottedFactor;
      if (bpm >= 10 && bpm <= 400) return bpm;
    }
    return null;
  }

  _ParsedNote? _parseNote(
    XmlElement element, {
    required String partId,
    required int partIndex,
    required int measureNumber,
    required int index,
    required bool isChord,
    required double? previousOnset,
    required double previousDuration,
    required double cursor,
    required double divisions,
  }) {
    final isGrace = MusicXmlScoreParser._child(element, 'grace') != null;
    final durationText = MusicXmlScoreParser._text(element, 'duration');
    final durationDivisions = int.tryParse(durationText ?? '') ?? 0;
    final durationBeats = isGrace ? 0.0 : durationDivisions / divisions;

    final onset = isChord
        ? previousOnset ?? cursor
        : cursor;
    final effectiveDuration = isGrace
        ? 0.0
        : (durationBeats == 0 && isChord ? previousDuration : durationBeats);

    final pitchElement = MusicXmlScoreParser._child(element, 'pitch');
    Pitch? pitch;
    if (pitchElement != null) {
      final stepName = StepName.tryParse(
        MusicXmlScoreParser._text(pitchElement, 'step') ?? '',
      );
      final octave = int.tryParse(
        MusicXmlScoreParser._text(pitchElement, 'octave') ?? '',
      );
      if (stepName != null && octave != null) {
        final alterValue = double.tryParse(
          MusicXmlScoreParser._text(pitchElement, 'alter') ?? '0',
        );
        pitch = Pitch(
          step: stepName,
          octave: octave,
          alter: alterValue?.round() ?? 0,
        );
      }
    }

    final voice =
        int.tryParse(MusicXmlScoreParser._text(element, 'voice') ?? '') ?? 1;
    final staff =
        int.tryParse(MusicXmlScoreParser._text(element, 'staff') ?? '') ?? 1;
    final typeText = MusicXmlScoreParser._text(element, 'type');
    final dots = MusicXmlScoreParser._children(element, 'dot').length;
    final tieTypes = <String>{
      for (final tie in MusicXmlScoreParser._children(element, 'tie'))
        if (tie.getAttribute('type') != null) tie.getAttribute('type')!,
      for (final tied in MusicXmlScoreParser._descendants(element, 'tied'))
        if (tied.getAttribute('type') != null) tied.getAttribute('type')!,
    };

    final sounding = pitch == null ? null : pitch.midi + _transposition;
    final dynamicMark = element.getAttribute('dynamics');
    final velocity = (int.tryParse(dynamicMark ?? '') ?? 80).clamp(1, 127);

    return _ParsedNote(
      note: ScoreNote(
        id: 'p$partIndex-m$measureNumber-n$index',
        pitch: pitch,
        soundingMidi: sounding != pitch?.midi ? sounding : null,
        startBeat: onset,
        durationBeats: effectiveDuration,
        measureNumber: measureNumber,
        velocity: velocity,
        partId: partId,
        voice: voice,
        staff: staff,
        noteValue: typeText == null
            ? NoteValue.fromDuration(effectiveDuration)
            : NoteValue.fromMusicXml(typeText),
        dots: dots,
        tieStart: tieTypes.contains('start'),
        tieStop: tieTypes.contains('stop'),
        isGrace: isGrace,
        isChordTone: isChord,
        accidentalOverride: _accidentalValue(
          MusicXmlScoreParser._text(element, 'accidental'),
        ),
      ),
      isChord: isChord,
      tieStart: tieTypes.contains('start'),
      tieStop: tieTypes.contains('stop'),
    );
  }

  static double _durationValue(XmlElement element, double divisions) {
    final text = MusicXmlScoreParser._text(element, 'duration');
    final value = double.tryParse(text ?? '') ?? 0;
    return value / divisions;
  }

  static int _measureNumber(String? raw, int fallback) {
    if (raw == null) return fallback;
    final match = RegExp(r'^\d+').firstMatch(raw.trim());
    if (match == null) return fallback;
    return int.tryParse(match.group(0)!) ?? fallback;
  }

  static int? _sumCompoundBeats(String? text) {
    if (text == null) return null;
    final parts = text.split('+');
    var sum = 0;
    for (final part in parts) {
      final value = int.tryParse(part.trim());
      if (value == null) return int.tryParse(text.trim());
      sum += value;
    }
    return sum == 0 ? null : sum;
  }

  static int? _accidentalValue(String? text) {
    return switch (text) {
      'sharp' => 1,
      'flat' => -1,
      'natural' => 0,
      'double-sharp' || 'sharp-sharp' => 2,
      'flat-flat' => -2,
      'natural-sharp' => 1,
      'natural-flat' => -1,
      _ => null,
    };
  }
}

class _ParsedNote {
  const _ParsedNote({
    required this.note,
    required this.isChord,
    required this.tieStart,
    required this.tieStop,
  });

  final ScoreNote note;
  final bool isChord;
  final bool tieStart;
  final bool tieStop;
}

// Local alias keeps the parser readable without qualifying the helper on every
// call site.
Iterable<XmlElement> _children(XmlElement? element, String localName) =>
    MusicXmlScoreParser._children(element, localName);
