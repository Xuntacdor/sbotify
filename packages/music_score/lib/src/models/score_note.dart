/// A single notated event inside the score timeline.
library;

import 'package:meta/meta.dart';

import 'pitch.dart';
import 'time_signature.dart';

/// One note of a score.
///
/// Timing is absolute: [startBeat] and [durationBeats] are measured in quarter
/// notes from the beginning of the piece, never relative to the measure. This
/// makes chords, tie extensions and voices straightforward to align.
@immutable
class ScoreNote {
  const ScoreNote({
    required this.id,
    required this.startBeat,
    required this.durationBeats,
    required this.measureNumber,
    this.pitch,
    this.velocity = 80,
    this.partId = '',
    this.voice = 1,
    this.staff = 1,
    this.noteValue = NoteValue.unknown,
    this.dots = 0,
    this.tieStart = false,
    this.tieStop = false,
    this.isGrace = false,
    this.isChordTone = false,
    this.accidentalOverride,
  });

  /// Stable identifier, unique inside a score. Used by the renderer and the
  /// follower to reference the note.
  final String id;

  /// Absolute onset in quarter notes from the start of the piece.
  final double startBeat;

  /// Absolute duration in quarter notes. Ties are merged by the parser.
  final double durationBeats;

  final int measureNumber;

  /// Sounding pitch. `null` for rests.
  final Pitch? pitch;

  /// MIDI number, or `null` for rests.
  int? get midi => pitch?.midi;

  bool get isRest => pitch == null;

  /// MIDI velocity 1…127.
  final int velocity;

  final String partId;
  final int voice;
  final int staff;
  final NoteValue noteValue;
  final int dots;

  /// True when this note starts a tie chain.
  final bool tieStart;

  /// True when this note continues a tie chain and was merged into the note
  /// that started it (informational only).
  final bool tieStop;

  final bool isGrace;

  /// True when the note shares its onset with the previous note (a chord).
  final bool isChordTone;

  /// Explicit accidental requested by the source file, for rendering.
  final int? accidentalOverride;

  double get endBeat => startBeat + durationBeats;

  /// Length in quarter notes after applying dots.
  double get dottedQuarterNotes {
    var length = noteValue.quarterNotes;
    var addition = length / 2;
    for (var i = 0; i < dots; i++) {
      length += addition;
      addition /= 2;
    }
    return length;
  }

  /// Returns a copy with a longer duration, used when merging tied notes.
  ScoreNote extendedBy(double extraBeats) => copyWith(
    durationBeats: durationBeats + extraBeats,
    tieStart: true,
  );

  ScoreNote copyWith({
    String? id,
    double? startBeat,
    double? durationBeats,
    int? measureNumber,
    Pitch? pitch,
    int? velocity,
    String? partId,
    int? voice,
    int? staff,
    NoteValue? noteValue,
    int? dots,
    bool? tieStart,
    bool? tieStop,
    bool? isGrace,
    bool? isChordTone,
    int? accidentalOverride,
  }) {
    return ScoreNote(
      id: id ?? this.id,
      startBeat: startBeat ?? this.startBeat,
      durationBeats: durationBeats ?? this.durationBeats,
      measureNumber: measureNumber ?? this.measureNumber,
      pitch: pitch ?? this.pitch,
      velocity: velocity ?? this.velocity,
      partId: partId ?? this.partId,
      voice: voice ?? this.voice,
      staff: staff ?? this.staff,
      noteValue: noteValue ?? this.noteValue,
      dots: dots ?? this.dots,
      tieStart: tieStart ?? this.tieStart,
      tieStop: tieStop ?? this.tieStop,
      isGrace: isGrace ?? this.isGrace,
      isChordTone: isChordTone ?? this.isChordTone,
      accidentalOverride: accidentalOverride ?? this.accidentalOverride,
    );
  }

  @override
  String toString() =>
      'ScoreNote(${pitch?.asciiName ?? 'rest'} @ $startBeat +$durationBeats, '
      'm$measureNumber)';
}
