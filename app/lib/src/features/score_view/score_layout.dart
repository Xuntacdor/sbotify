import 'dart:math' as math;
import 'dart:ui';

import 'package:music_score/music_score.dart';

/// Tunable geometry for the deterministic staff layout.
class ScoreLayoutConfig {
  const ScoreLayoutConfig({
    this.maxWidth = 360,
    this.staffSpace = 8,
    this.horizontalPadding = 16,
    this.verticalPadding = 16,
    this.maxMeasuresPerSystem = 4,
    this.minMeasureWidth = 72,
    this.noteSpacing = 22,
    this.systemGap = 28,
    this.partId,
  });

  /// Width available to the score, usually the viewport width.
  final double maxWidth;

  /// Distance between two staff lines.
  final double staffSpace;

  final double horizontalPadding;
  final double verticalPadding;

  /// Upper bound on measures in one horizontal system.
  final int maxMeasuresPerSystem;

  final double minMeasureWidth;

  /// Horizontal room reserved for each distinct onset in a measure.
  final double noteSpacing;

  /// Vertical gap between systems.
  final double systemGap;

  /// Part to lay out. Defaults to the first part of the score.
  final String? partId;

  double get staffHeight => staffSpace * 4;
  double get staffGap => staffSpace * 3;
  double get clefWidth => staffSpace * 4.5;

  ScoreLayoutConfig copyWith({double? maxWidth, String? partId}) {
    return ScoreLayoutConfig(
      maxWidth: maxWidth ?? this.maxWidth,
      staffSpace: staffSpace,
      horizontalPadding: horizontalPadding,
      verticalPadding: verticalPadding,
      maxMeasuresPerSystem: maxMeasuresPerSystem,
      minMeasureWidth: minMeasureWidth,
      noteSpacing: noteSpacing,
      systemGap: systemGap,
      partId: partId ?? this.partId,
    );
  }
}

/// Where a single score note was placed.
class ScoreNoteLayout {
  const ScoreNoteLayout({
    required this.note,
    required this.bounds,
    required this.systemIndex,
    required this.measureIndex,
    required this.staffIndex,
    required this.staffTop,
  });

  final ScoreNote note;
  final Rect bounds;
  final int systemIndex;
  final int measureIndex;
  final int staffIndex;

  /// Top staff line of the staff this note belongs to.
  final double staffTop;

  bool get isRest => note.isRest;
  Offset get center => bounds.center;
}

/// A measure placed on a system.
class ScoreMeasureLayout {
  const ScoreMeasureLayout({
    required this.measure,
    required this.bounds,
    required this.systemIndex,
    required this.firstInSystem,
  });

  final ScoreMeasure measure;
  final Rect bounds;
  final int systemIndex;
  final bool firstInSystem;

  int get number => measure.number;
}

/// One horizontal system (line) of music.
class ScoreSystemLayout {
  const ScoreSystemLayout({
    required this.index,
    required this.bounds,
    required this.measureIndices,
    required this.staffTops,
  });

  final int index;
  final Rect bounds;
  final List<int> measureIndices;

  /// Top staff line of every staff in this system.
  final List<double> staffTops;

  int get staffCount => staffTops.length;
}

/// Immutable geometry of a laid-out score.
class ScoreLayout {
  ScoreLayout({
    required this.size,
    required this.config,
    required this.partId,
    required this.timeSignature,
    required this.keySignature,
    required this.systems,
    required this.measures,
    required this.notes,
    required this.noteBounds,
  });

  factory ScoreLayout.empty({double maxWidth = 360}) {
    return ScoreLayout(
      size: Size(maxWidth, 120),
      config: ScoreLayoutConfig(maxWidth: maxWidth),
      partId: null,
      timeSignature: MusicTimeSignature.common,
      keySignature: KeySignature.cMajor,
      systems: const <ScoreSystemLayout>[],
      measures: const <ScoreMeasureLayout>[],
      notes: const <ScoreNoteLayout>[],
      noteBounds: const <String, Rect>{},
    );
  }

  final Size size;
  final ScoreLayoutConfig config;
  final String? partId;
  final MusicTimeSignature timeSignature;
  final KeySignature keySignature;
  final List<ScoreSystemLayout> systems;
  final List<ScoreMeasureLayout> measures;
  final List<ScoreNoteLayout> notes;

  /// Stable `ScoreNote.id` to hit box mapping used for highlight and scrolling.
  final Map<String, Rect> noteBounds;

  bool get isEmpty => notes.isEmpty;

  Rect? boundsForNote(String noteId) => noteBounds[noteId];

  ScoreNoteLayout? noteLayoutById(String noteId) {
    for (final layout in notes) {
      if (layout.note.id == noteId) return layout;
    }
    return null;
  }

  ScoreMeasureLayout? measureLayoutByNumber(int number) {
    for (final measure in measures) {
      if (measure.number == number) return measure;
    }
    return null;
  }
}

/// Turns the domain score into systems, measures and note boxes.
///
/// The engine is deliberately deterministic: the same score and config always
/// produce the same geometry, which keeps tests and highlight overlays stable.
class ScoreLayoutEngine {
  const ScoreLayoutEngine();

  ScoreLayout layout(MusicScore score, ScoreLayoutConfig config) {
    final part = config.partId == null
        ? score.parts.firstOrNull
        : score.partById(config.partId!);
    if (part == null || part.measures.isEmpty) {
      return ScoreLayout.empty(maxWidth: config.maxWidth);
    }

    final space = config.staffSpace;
    final staffHeight = config.staffHeight;
    final staffGap = config.staffGap;
    final staffCount = _staffCount(part);
    final paddingTop = space * 3;
    final paddingBottom = space * 3;
    final systemHeight =
        paddingTop +
        staffCount * staffHeight +
        (staffCount - 1) * staffGap +
        paddingBottom;
    final available = math.max(
      80.0,
      config.maxWidth - config.horizontalPadding * 2,
    );

    final systems = <ScoreSystemLayout>[];
    final measureLayouts = <ScoreMeasureLayout>[];
    final noteLayouts = <ScoreNoteLayout>[];
    final noteBounds = <String, Rect>{};

    var measureIndex = 0;
    var systemIndex = 0;
    while (measureIndex < part.measures.length) {
      final selected = <ScoreMeasure>[];
      final widths = <double>[];
      var used = 0.0;

      while (measureIndex < part.measures.length &&
          selected.length < config.maxMeasuresPerSystem) {
        final measure = part.measures[measureIndex];
        final width =
            _desiredMeasureWidth(measure, config) +
            (selected.isEmpty ? config.clefWidth : 0);
        if (selected.isNotEmpty && used + width > available) break;
        selected.add(measure);
        widths.add(width);
        used += width;
        measureIndex++;
      }

      if (selected.isEmpty) {
        selected.add(part.measures[measureIndex]);
        widths.add(available);
        measureIndex++;
      }

      final scale = used > available ? available / used : 1.0;
      final systemWidth = used * scale;
      final top =
          config.verticalPadding +
          systemIndex * (systemHeight + config.systemGap);
      final staffTops = <double>[
        for (var staff = 0; staff < staffCount; staff++)
          top + paddingTop + staff * (staffHeight + staffGap),
      ];

      final systemMeasureIndices = <int>[];
      var x = config.horizontalPadding;
      final firstMeasureIndex = measureLayouts.length;
      for (var i = 0; i < selected.length; i++) {
        final measure = selected[i];
        final width = widths[i] * scale;
        final firstInSystem = i == 0;
        final bounds = Rect.fromLTWH(x, top, width, systemHeight);
        final layout = ScoreMeasureLayout(
          measure: measure,
          bounds: bounds,
          systemIndex: systemIndex,
          firstInSystem: firstInSystem,
        );
        measureLayouts.add(layout);
        systemMeasureIndices.add(firstMeasureIndex + i);

        final insetLeft = firstInSystem
            ? config.clefWidth + space
            : space * 1.25;
        final insetRight = space * 1.25;
        final contentWidth = math.max(8.0, width - insetLeft - insetRight);
        final duration = measure.durationBeats <= 0
            ? 1.0
            : measure.durationBeats;

        for (final note in measure.notes) {
          final staffIndex = _staffFor(note, staffCount);
          final staffTop = staffTops[staffIndex];
          final centerX =
              bounds.left +
              insetLeft +
              (((note.startBeat - measure.startBeat) / duration).clamp(
                    0.0,
                    1.0,
                  )) *
                  contentWidth;
          final centerY = note.isRest
              ? staffTop + staffHeight / 2
              : _pitchY(
                  note.pitch!,
                  staffTop,
                  space,
                  bass: _isBassStaff(staffIndex, staffCount, part),
                );
          final box = Rect.fromCenter(
            center: Offset(centerX, centerY),
            width: math.max(12, space * 1.6),
            height: math.max(10, space * 1.25),
          );
          noteLayouts.add(
            ScoreNoteLayout(
              note: note,
              bounds: box,
              systemIndex: systemIndex,
              measureIndex: measureIndex - selected.length + i,
              staffIndex: staffIndex,
              staffTop: staffTop,
            ),
          );
          noteBounds[note.id] = box;
        }

        x += width;
      }

      systems.add(
        ScoreSystemLayout(
          index: systemIndex,
          bounds: Rect.fromLTWH(
            config.horizontalPadding,
            top,
            systemWidth,
            systemHeight,
          ),
          measureIndices: List<int>.unmodifiable(systemMeasureIndices),
          staffTops: List<double>.unmodifiable(staffTops),
        ),
      );
      systemIndex++;
    }

    final contentHeight = systems.isEmpty
        ? 120.0
        : systems.last.bounds.bottom + config.verticalPadding;

    return ScoreLayout(
      size: Size(config.maxWidth, contentHeight),
      config: config,
      partId: part.id,
      timeSignature: score.timeSignature,
      keySignature: score.keySignature,
      systems: List<ScoreSystemLayout>.unmodifiable(systems),
      measures: List<ScoreMeasureLayout>.unmodifiable(measureLayouts),
      notes: List<ScoreNoteLayout>.unmodifiable(noteLayouts),
      noteBounds: Map<String, Rect>.unmodifiable(noteBounds),
    );
  }

  double _desiredMeasureWidth(ScoreMeasure measure, ScoreLayoutConfig config) {
    final onsets = measure.notes.map((note) => note.startBeat).toSet().length;
    return math.max(
      config.minMeasureWidth,
      config.staffSpace * 2 + onsets * config.noteSpacing,
    );
  }

  int _staffCount(ScorePart part) {
    var highest = 1;
    for (final note in part.notes) {
      if (note.staff > highest) highest = note.staff;
    }
    return highest >= 2 ? 2 : 1;
  }

  int _staffFor(ScoreNote note, int staffCount) {
    if (staffCount <= 1) return 0;
    return note.staff >= 2 ? 1 : 0;
  }

  bool _isBassStaff(int staffIndex, int staffCount, ScorePart part) {
    if (staffCount > 1) return staffIndex == 1;
    final notes = part.notes.where((note) => !note.isRest).toList();
    if (notes.isEmpty) return false;
    final midis = notes.map((note) => note.midi ?? 60).toList()..sort();
    final median = midis[midis.length ~/ 2];
    return median < 60;
  }

  /// Y coordinate of a pitch on a five-line staff.
  ///
  /// Treble bottom line is E4, bass bottom line is G2.
  double _pitchY(
    Pitch pitch,
    double staffTop,
    double staffSpace, {
    required bool bass,
  }) {
    final bottomLine = staffTop + staffSpace * 4;
    final bottomDiatonic = bass ? 18 : 30;
    final diatonic = pitch.octave * 7 + pitch.step.index;
    return bottomLine - (diatonic - bottomDiatonic) * (staffSpace / 2);
  }
}
