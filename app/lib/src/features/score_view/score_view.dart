import 'package:flutter/material.dart';
import 'package:music_score/music_score.dart';

import 'score_layout.dart';
import 'score_renderer.dart';

/// Scrollable, highlightable score surface.
///
/// The widget owns a vertical [ScrollController] and can keep a note in view
/// when [followNoteId] changes, which is what the practice screen uses while
/// the follower advances.
class ScoreView extends StatefulWidget {
  const ScoreView({
    super.key,
    required this.score,
    this.renderer = const StaffScoreRenderer(),
    this.config = const ScoreLayoutConfig(),
    this.partId,
    this.highlights = const <String, NoteHighlight>{},
    this.followNoteId,
    this.autoScroll = true,
  });

  final MusicScore score;
  final ScoreRenderer renderer;
  final ScoreLayoutConfig config;
  final String? partId;
  final Map<String, NoteHighlight> highlights;

  /// Note that should stay visible, usually the current follower step.
  final String? followNoteId;

  final bool autoScroll;

  @override
  State<ScoreView> createState() => _ScoreViewState();
}

class _ScoreViewState extends State<ScoreView> {
  final ScrollController _controller = ScrollController();
  String? _scrollKey;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.score.isEmpty) {
      return Center(
        child: Text(
          'This score has no notes to display.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final viewportHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height * 0.6;
        final layout = widget.renderer.layout(
          widget.score,
          widget.config.copyWith(
            maxWidth: constraints.maxWidth,
            partId: widget.partId,
          ),
        );
        _maybeScroll(layout, viewportHeight);
        final style = ScoreRenderStyle.fromTheme(Theme.of(context));

        return ClipRect(
          child: SingleChildScrollView(
            controller: _controller,
            child: RepaintBoundary(
              child: SizedBox(
                width: layout.size.width,
                height: layout.size.height,
                child: CustomPaint(
                  painter: widget.renderer.painter(
                    layout,
                    style,
                    highlights: widget.highlights,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _maybeScroll(ScoreLayout layout, double viewportHeight) {
    final id = widget.followNoteId;
    if (!widget.autoScroll || id == null) return;
    final key = '$id:${layout.size.height}:$viewportHeight';
    if (_scrollKey == key) return;
    _scrollKey = key;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controller.hasClients) return;
      final rect = layout.noteBounds[id];
      if (rect == null) return;
      final maxOffset = _controller.position.maxScrollExtent;
      final target = (rect.center.dy - viewportHeight * 0.38).clamp(
        0.0,
        maxOffset,
      );
      if ((_controller.offset - target).abs() < 2) return;
      _controller.animateTo(
        target,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    });
  }
}
