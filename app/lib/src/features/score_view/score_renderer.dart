import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:music_score/music_score.dart';

import 'score_layout.dart';

/// Visual state of one note, driven by the follower.
enum NoteHighlight { active, correct, incorrect, missed }

/// Colors used by a [ScoreRenderer].
class ScoreRenderStyle {
  const ScoreRenderStyle({
    required this.staffColor,
    required this.noteColor,
    required this.labelColor,
    required this.activeColor,
    required this.correctColor,
    required this.incorrectColor,
    required this.missedColor,
  });

  factory ScoreRenderStyle.fromTheme(ThemeData theme) {
    final scheme = theme.colorScheme;
    return ScoreRenderStyle(
      staffColor: scheme.onSurface.withValues(alpha: 0.55),
      noteColor: scheme.onSurface,
      labelColor: scheme.onSurfaceVariant,
      activeColor: scheme.primary,
      correctColor: const Color(0xFF2E7D32),
      incorrectColor: scheme.error,
      missedColor: const Color(0xFFEF6C00),
    );
  }

  final Color staffColor;
  final Color noteColor;
  final Color labelColor;
  final Color activeColor;
  final Color correctColor;
  final Color incorrectColor;
  final Color missedColor;

  Color colorFor(NoteHighlight? highlight) => switch (highlight) {
    NoteHighlight.active => activeColor,
    NoteHighlight.correct => correctColor,
    NoteHighlight.incorrect => incorrectColor,
    NoteHighlight.missed => missedColor,
    null => noteColor,
  };
}

/// Backend boundary for sheet rendering.
///
/// The MVP ships [StaffScoreRenderer]. A Verovio/SVG backend can implement the
/// same interface later while keeping the note-id-to-box contract.
abstract interface class ScoreRenderer {
  String get id;

  ScoreLayout layout(MusicScore score, ScoreLayoutConfig config);

  CustomPainter painter(
    ScoreLayout layout,
    ScoreRenderStyle style, {
    Map<String, NoteHighlight> highlights = const <String, NoteHighlight>{},
  });
}

/// Deterministic five-line staff renderer.
class StaffScoreRenderer implements ScoreRenderer {
  const StaffScoreRenderer({
    ScoreLayoutEngine engine = const ScoreLayoutEngine(),
  }) : _engine = engine;

  final ScoreLayoutEngine _engine;

  @override
  String get id => 'staff';

  @override
  ScoreLayout layout(MusicScore score, ScoreLayoutConfig config) {
    return _engine.layout(score, config);
  }

  @override
  CustomPainter painter(
    ScoreLayout layout,
    ScoreRenderStyle style, {
    Map<String, NoteHighlight> highlights = const <String, NoteHighlight>{},
  }) {
    return StaffScorePainter(
      layout: layout,
      style: style,
      highlights: highlights,
    );
  }
}

/// Paints the layout produced by [ScoreLayoutEngine].
class StaffScorePainter extends CustomPainter {
  const StaffScorePainter({
    required this.layout,
    required this.style,
    this.highlights = const <String, NoteHighlight>{},
  });

  final ScoreLayout layout;
  final ScoreRenderStyle style;
  final Map<String, NoteHighlight> highlights;

  @override
  void paint(Canvas canvas, Size size) {
    if (layout.systems.isEmpty) return;
    for (final system in layout.systems) {
      _paintSystem(canvas, system);
    }
    _paintHighlights(canvas);
    _paintNotes(canvas);
    _paintTies(canvas);
  }

  void _paintSystem(Canvas canvas, ScoreSystemLayout system) {
    final space = layout.config.staffSpace;
    final first = layout.measures[system.measureIndices.first];
    final last = layout.measures[system.measureIndices.last];
    final left = first.bounds.left;
    final right = last.bounds.right;
    final linePaint = Paint()
      ..color = style.staffColor
      ..strokeWidth = 1;

    for (var staff = 0; staff < system.staffTops.length; staff++) {
      final top = system.staffTops[staff];
      for (var line = 0; line < 5; line++) {
        final y = top + line * space;
        canvas.drawLine(Offset(left, y), Offset(right, y), linePaint);
      }
      final bottom = top + space * 4;
      canvas.drawLine(Offset(left, top), Offset(left, bottom), linePaint);
      canvas.drawLine(Offset(right, top), Offset(right, bottom), linePaint);

      final bass = system.staffCount > 1
          ? staff == 1
          : _systemIsBass(system, 0);
      _drawText(
        canvas,
        bass ? '\u{1D122}' : '\u{1D11E}',
        Offset(left + space * 0.25, top - space * 1.75),
        fontSize: space * 3.2,
        color: style.staffColor,
        fontFamily: 'serif',
      );
    }

    for (final measureIndex in system.measureIndices) {
      final measure = layout.measures[measureIndex];
      if (measure == first) continue;
      for (final top in system.staffTops) {
        canvas.drawLine(
          Offset(measure.bounds.left, top),
          Offset(measure.bounds.left, top + space * 4),
          linePaint,
        );
      }
    }

    final timeX = left + layout.config.clefWidth + space * 0.5;
    _drawText(
      canvas,
      '${layout.timeSignature.numerator}',
      Offset(timeX, system.staffTops.first + space * 0.15),
      fontSize: space * 1.7,
      color: style.staffColor,
      bold: true,
    );
    _drawText(
      canvas,
      '${layout.timeSignature.denominator}',
      Offset(timeX, system.staffTops.first + space * 2.15),
      fontSize: space * 1.7,
      color: style.staffColor,
      bold: true,
    );

    _drawText(
      canvas,
      '${first.number}',
      Offset(left + 1, system.bounds.top + 1),
      fontSize: 9,
      color: style.labelColor,
    );
  }

  bool _systemIsBass(ScoreSystemLayout system, int staffIndex) {
    final notes = layout.notes
        .where(
          (note) =>
              note.systemIndex == system.index &&
              note.staffIndex == staffIndex &&
              !note.isRest,
        )
        .toList();
    if (notes.isEmpty) return false;
    final midis = notes.map((note) => note.note.midi ?? 60).toList()..sort();
    return midis[midis.length ~/ 2] < 60;
  }

  void _paintHighlights(Canvas canvas) {
    for (final note in layout.notes) {
      final highlight = highlights[note.note.id];
      if (highlight == null) continue;
      final color = style.colorFor(highlight);
      final rect = note.bounds.inflate(layout.config.staffSpace * 0.55);
      final rounded = RRect.fromRectAndRadius(
        rect,
        Radius.circular(layout.config.staffSpace * 0.5),
      );
      canvas.drawRRect(rounded, Paint()..color = color.withValues(alpha: 0.20));
      canvas.drawRRect(
        rounded,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = highlight == NoteHighlight.active ? 2.2 : 1.4
          ..color = color.withValues(alpha: 0.9),
      );
    }
  }

  void _paintNotes(Canvas canvas) {
    final groups = <String, List<ScoreNoteLayout>>{};
    for (final note in layout.notes) {
      final key =
          '${note.systemIndex}:${note.measureIndex}:${note.note.startBeat}:${note.staffIndex}';
      groups.putIfAbsent(key, () => <ScoreNoteLayout>[]).add(note);
    }

    for (final group in groups.values) {
      final rests = group.where((note) => note.isRest);
      for (final rest in rests) {
        _drawRest(canvas, rest);
      }
      final pitched = group.where((note) => !note.isRest).toList();
      if (pitched.isEmpty) continue;

      for (final note in pitched) {
        _drawLedgerLines(canvas, note);
        _drawAccidental(canvas, note);
        _drawHead(canvas, note);
        _drawDots(canvas, note);
      }
      _drawStemAndFlags(canvas, pitched);
    }
  }

  void _drawLedgerLines(Canvas canvas, ScoreNoteLayout layoutNote) {
    final space = layout.config.staffSpace;
    final top = layoutNote.staffTop;
    final bottom = top + space * 4;
    final y = layoutNote.center.dy;
    final x = layoutNote.center.dx;
    final paint = Paint()
      ..color = style.staffColor
      ..strokeWidth = 1;

    if (y < top) {
      var lineY = top - space;
      while (lineY >= y - space * 0.25) {
        canvas.drawLine(
          Offset(x - space * 0.75, lineY),
          Offset(x + space * 0.75, lineY),
          paint,
        );
        lineY -= space;
      }
    } else if (y > bottom) {
      var lineY = bottom + space;
      while (lineY <= y + space * 0.25) {
        canvas.drawLine(
          Offset(x - space * 0.75, lineY),
          Offset(x + space * 0.75, lineY),
          paint,
        );
        lineY += space;
      }
    }
  }

  void _drawAccidental(Canvas canvas, ScoreNoteLayout layoutNote) {
    final note = layoutNote.note;
    final pitch = note.pitch;
    if (pitch == null) return;
    final alter = note.accidentalOverride ?? pitch.alter;
    if (alter == 0 && note.accidentalOverride == null) return;
    final glyph = alter > 0
        ? '\u266F'
        : alter < 0
        ? '\u266D'
        : '\u266E';
    final count = math.max(1, alter.abs());
    _drawText(
      canvas,
      glyph * count,
      Offset(
        layoutNote.bounds.left - layout.config.staffSpace * 1.1,
        layoutNote.center.dy - layout.config.staffSpace * 0.95,
      ),
      fontSize: layout.config.staffSpace * 1.6,
      color: style.noteColor,
    );
  }

  void _drawHead(Canvas canvas, ScoreNoteLayout layoutNote) {
    final space = layout.config.staffSpace;
    final head = Rect.fromCenter(
      center: layoutNote.center,
      width: space * 1.35,
      height: space * 1.0,
    );
    final highlight = highlights[layoutNote.note.id];
    final color = style.colorFor(highlight);
    final open =
        layoutNote.note.noteValue.quarterNotes >= 2 ||
        layoutNote.note.noteValue == NoteValue.breve;
    final paint = Paint()
      ..color = color
      ..style = open ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 1.6;
    canvas.drawOval(head, paint);
  }

  void _drawDots(Canvas canvas, ScoreNoteLayout layoutNote) {
    final dots = layoutNote.note.dots;
    if (dots <= 0) return;
    final space = layout.config.staffSpace;
    final paint = Paint()..color = style.noteColor;
    final startX = layoutNote.center.dx + space * 1.05;
    final y = layoutNote.center.dy;
    for (var i = 0; i < dots; i++) {
      canvas.drawCircle(
        Offset(startX + i * space * 0.55, y),
        space * 0.14,
        paint,
      );
    }
  }

  void _drawStemAndFlags(Canvas canvas, List<ScoreNoteLayout> notes) {
    final space = layout.config.staffSpace;
    if (notes.every((note) => note.note.noteValue.quarterNotes >= 4)) {
      return;
    }
    final staffMiddle = notes.first.staffTop + space * 2;
    final averageY =
        notes.fold<double>(0, (sum, note) => sum + note.center.dy) /
        notes.length;
    final up = averageY >= staffMiddle;
    final minY = notes.map((note) => note.center.dy).reduce(math.min);
    final maxY = notes.map((note) => note.center.dy).reduce(math.max);
    final minX = notes.map((note) => note.center.dx).reduce(math.min);
    final maxX = notes.map((note) => note.center.dx).reduce(math.max);

    final stemX = up ? maxX + space * 0.62 : minX - space * 0.62;
    final startY = up ? maxY : minY;
    final endY = up ? minY - space * 3.2 : maxY + space * 3.2;
    final paint = Paint()
      ..color = style.noteColor
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(stemX, startY), Offset(stemX, endY), paint);

    final shortest = notes
        .map((note) => note.note.noteValue.quarterNotes)
        .reduce(math.min);
    if (shortest <= 0 || shortest >= 1) return;
    final flags = (math.log(1 / shortest) / math.ln2).round().clamp(1, 4);
    final direction = up ? 1.0 : -1.0;
    for (var flag = 0; flag < flags; flag++) {
      final y = endY + direction * flag * space * 0.55;
      final path = Path()
        ..moveTo(stemX, y)
        ..quadraticBezierTo(
          stemX + space * 1.1,
          y + direction * space * 0.35,
          stemX + space * 0.65,
          y + direction * space * 0.95,
        );
      canvas.drawPath(path, paint);
    }
  }

  void _drawRest(Canvas canvas, ScoreNoteLayout layoutNote) {
    final space = layout.config.staffSpace;
    final center = layoutNote.center;
    final paint = Paint()..color = style.noteColor;
    final rect = Rect.fromCenter(
      center: center,
      width: space * 1.2,
      height: space * 0.55,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(space * 0.12)),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx - space * 0.1, center.dy - space * 0.35),
      Offset(center.dx + space * 0.45, center.dy - space * 0.8),
      Paint()
        ..color = style.noteColor
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round,
    );
  }

  void _paintTies(Canvas canvas) {
    final space = layout.config.staffSpace;
    final paint = Paint()
      ..color = style.noteColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (final note in layout.notes) {
      if (!note.note.tieStart || note.note.midi == null) continue;
      ScoreNoteLayout? target;
      for (final candidate in layout.notes) {
        if (candidate.systemIndex != note.systemIndex) continue;
        if (candidate.note.midi != note.note.midi) continue;
        if (candidate.note.startBeat < note.note.endBeat - 0.01) continue;
        if (target == null ||
            candidate.note.startBeat < target.note.startBeat) {
          target = candidate;
        }
      }
      if (target == null) continue;
      final start = note.bounds.centerRight;
      final end = target.bounds.centerLeft;
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..quadraticBezierTo(
          (start.dx + end.dx) / 2,
          start.dy + space * 0.9,
          end.dx,
          end.dy,
        );
      canvas.drawPath(path, paint);
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset offset, {
    required double fontSize,
    required Color color,
    bool bold = false,
    String? fontFamily,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          fontFamily: fontFamily,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant StaffScorePainter oldDelegate) {
    return oldDelegate.layout != layout ||
        oldDelegate.style != style ||
        oldDelegate.highlights != highlights;
  }
}
