/// Value types produced by [ScoreFollowingEngine].
library;

import 'package:meta/meta.dart';

/// Outcome of aligning one expected note with what was played.
enum AlignmentStatus { correct, incorrect, missed, pending, uncertain }

/// Alignment of a single expected score note.
@immutable
class AlignmentResult {
  const AlignmentResult({
    required this.expectedNoteId,
    required this.detectedMidiNotes,
    required this.status,
    required this.confidence,
    required this.timingErrorMs,
    required this.currentMeasure,
    required this.stepIndex,
    this.expectedMidi,
    this.timestampUs,
  });

  /// Score note this result refers to.
  final String expectedNoteId;

  /// MIDI notes heard around the expected onset.
  final List<int> detectedMidiNotes;

  final AlignmentStatus status;

  /// 0…1 confidence from detection or matching.
  final double confidence;

  /// Positive when the note was played late, negative when early.
  final double timingErrorMs;

  final int currentMeasure;
  final int stepIndex;

  /// MIDI number the score expected, when known.
  final int? expectedMidi;

  /// Capture timestamp of the detection that produced this result.
  final int? timestampUs;

  bool get isSuccess =>
      status == AlignmentStatus.correct || status == AlignmentStatus.uncertain;

  bool get isError =>
      status == AlignmentStatus.incorrect ||
      status == AlignmentStatus.missed;

  @override
  String toString() =>
      'AlignmentResult(${status.name}, expected $expectedNoteId'
      '${expectedMidi == null ? '' : ' ($expectedMidi)'}, '
      'heard $detectedMidiNotes, ${timingErrorMs.toStringAsFixed(0)}ms)';
}

/// Kinds of events emitted while following.
enum FollowingEventType {
  noteMatched,
  noteIncorrect,
  noteMissed,
  positionChanged,
  measureChanged,
  practiceCompleted,
}

/// A semantic event for the UI or the practice evaluator.
@immutable
class FollowingEvent {
  const FollowingEvent({
    required this.type,
    required this.stepIndex,
    required this.measureNumber,
    required this.timestampUs,
    this.alignment,
  });

  final FollowingEventType type;
  final int stepIndex;
  final int measureNumber;
  final int timestampUs;
  final AlignmentResult? alignment;

  bool get isNoteEvent =>
      type == FollowingEventType.noteMatched ||
      type == FollowingEventType.noteIncorrect ||
      type == FollowingEventType.noteMissed;

  @override
  String toString() =>
      'FollowingEvent(${type.name}, step $stepIndex, m$measureNumber)';
}

/// Immutable view of the follower used by Riverpod and the renderer.
@immutable
class FollowingSnapshot {
  const FollowingSnapshot({
    required this.currentStepIndex,
    required this.currentBeat,
    required this.currentMeasure,
    required this.expectedMidis,
    required this.pendingNoteIds,
    required this.matchedNoteIds,
    required this.missedNoteIds,
    required this.incorrectMidis,
    required this.progress,
    required this.tempoBpm,
    required this.isComplete,
    this.lastAlignment,
    this.lastEventTimestampUs,
  });

  /// Index into the follower's step list; equals `stepCount` when complete.
  final int currentStepIndex;

  /// Absolute quarter-note position of the current step.
  final double currentBeat;

  final int currentMeasure;

  /// MIDI notes expected at the current step.
  final List<int> expectedMidis;

  /// Expected notes of the current step that have not been resolved yet.
  final List<String> pendingNoteIds;

  final List<String> matchedNoteIds;
  final List<String> missedNoteIds;

  /// Extra notes heard that were not in the current step.
  final List<int> incorrectMidis;

  /// 0…1 position through the piece.
  final double progress;

  /// Current tempo estimate in beats per minute.
  final double tempoBpm;

  final bool isComplete;
  final AlignmentResult? lastAlignment;
  final int? lastEventTimestampUs;

  bool get isAtStart => currentStepIndex == 0;

  @override
  String toString() =>
      'FollowingSnapshot(step $currentStepIndex, beat '
      '${currentBeat.toStringAsFixed(2)}, m$currentMeasure, '
      '${(progress * 100).toStringAsFixed(0)}%)';
}

/// Tunable matching and timing parameters.
@immutable
class FollowingConfig {
  const FollowingConfig({
    this.lookaheadSteps = 2,
    this.initialGraceBeats = 2.0,
    this.missToleranceBeats = 0.6,
    this.minMissDeadlineUs = 300000,
    this.maxMissDeadlineUs = 3000000,
    this.tempoSmoothing = 0.3,
    this.minTempoBpm = 30,
    this.maxTempoBpm = 320,
    this.timingToleranceMs = 220,
    this.allowForwardJumps = true,
    this.incorrectCooldownUs = 300000,
  });

  /// Steps considered by the forward-jump search.
  final int lookaheadSteps;

  /// Time the player gets before the first note is declared missed.
  final double initialGraceBeats;

  /// Extra time after the expected onset before an unresolved step is missed.
  final double missToleranceBeats;

  final int minMissDeadlineUs;
  final int maxMissDeadlineUs;

  /// Weight of a new tempo observation in the exponential moving average.
  final double tempoSmoothing;

  final double minTempoBpm;
  final double maxTempoBpm;

  /// Matches further than this from the expected onset are `uncertain`.
  final double timingToleranceMs;

  /// Allow jumping a few steps ahead when a later step is clearly played.
  final bool allowForwardJumps;

  /// Minimum time between identical incorrect-note reports.
  final int incorrectCooldownUs;
}
