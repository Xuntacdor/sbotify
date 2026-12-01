import 'package:music_score/music_score.dart';
import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:score_following/score_following.dart';

import '../score_view/score_renderer.dart';

enum PracticeSessionStatus { idle, preparing, running, finished, error }

/// Result of one completed or stopped practice take.
class PracticeSessionResult {
  const PracticeSessionResult({
    required this.summary,
    required this.alignments,
    required this.completed,
  });

  final PracticeSummary summary;
  final List<AlignmentResult> alignments;
  final bool completed;

  bool get hasData => summary.totalNoteEvents > 0;
}

/// Immutable UI state of the practice pipeline.
class PracticeSessionState {
  const PracticeSessionState({
    required this.status,
    this.snapshot,
    this.level = 0,
    this.elapsedUs = 0,
    this.activeMidis = const <int>[],
    this.highlights = const <String, NoteHighlight>{},
    this.currentNoteId,
    this.result,
    this.errorMessage,
  });

  static const idle = PracticeSessionState(status: PracticeSessionStatus.idle);

  final PracticeSessionStatus status;
  final FollowingSnapshot? snapshot;

  /// Smoothed input level in the 0..1 range for the meter.
  final double level;

  final int elapsedUs;
  final List<int> activeMidis;
  final Map<String, NoteHighlight> highlights;

  /// Note the score view should keep in view.
  final String? currentNoteId;

  final PracticeSessionResult? result;
  final String? errorMessage;

  bool get isPreparing => status == PracticeSessionStatus.preparing;
  bool get isRunning => status == PracticeSessionStatus.running;
  bool get isFinished => status == PracticeSessionStatus.finished;
  bool get hasError => status == PracticeSessionStatus.error;

  double get progress => snapshot?.progress ?? 0;
  double get tempoBpm => snapshot?.tempoBpm ?? 0;
  int get currentMeasure => snapshot?.currentMeasure ?? 0;

  String get elapsedLabel {
    final totalSeconds = elapsedUs ~/ 1000000;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  List<String> get activeNoteNames => activeMidis
      .map((midi) => Pitch.fromMidi(midi).asciiName)
      .toList(growable: false);

  List<String> get expectedNoteNames =>
      (snapshot?.expectedMidis ?? const <int>[])
          .map((midi) => Pitch.fromMidi(midi).asciiName)
          .toList(growable: false);
}
