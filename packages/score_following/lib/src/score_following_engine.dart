/// Online, tempo-independent alignment of detected notes to score steps.
library;

import 'dart:math' as math;

import 'package:music_score/music_score.dart';
import 'package:pitch_detection/pitch_detection.dart';

import 'following_types.dart';

/// Follows a score by matching detected notes to the next expected chord(s).
///
/// The follower keeps a single canonical position plus a tempo estimate. Each
/// step (a note or chord) has an expected onset derived from the last matched
/// onset and the current milliseconds-per-beat estimate, so playing faster or
/// slower than the written tempo does not lose the position. A small forward
/// search lets the player skip a note or jump into the next phrase, while a
/// tempo-derived deadline decides when an unresolved step is really missed.
class ScoreFollowingEngine {
  ScoreFollowingEngine({
    required this.score,
    required this.profile,
    this.partId,
    this.config = const FollowingConfig(),
  }) : _steps = partId == null
           ? score.steps
           : score.stepsForPart(partId) {
    final bpm = score.tempo.clamp(config.minTempoBpm, config.maxTempoBpm);
    _msPerBeat = 60000 / bpm.toDouble();
  }

  final MusicScore score;
  final InstrumentProfile profile;

  /// Restrict following to one part (for example the right hand of a piano
  /// score). When `null`, all parts are followed as one timeline.
  final String? partId;

  final FollowingConfig config;
  final List<ScoreStep> _steps;

  late double _msPerBeat;
  int _currentStep = 0;

  final Set<String> _resolvedIds = <String>{};
  final Set<String> _matchedIds = <String>{};
  final Set<String> _missedIds = <String>{};
  final List<int> _incorrectMidis = <int>[];
  final List<AlignmentResult> _alignments = <AlignmentResult>[];
  final Map<int, int> _lastIncorrectUs = <int, int>{};

  int? _anchorUs;
  double _anchorBeat = 0;
  bool _started = false;
  int? _stepFirstMatchUs;
  int? _prevMatchOnsetUs;
  double? _prevMatchBeat;

  AlignmentResult? _lastAlignment;
  int? _lastEventTimestampUs;

  /// Steps the follower is aligning against.
  List<ScoreStep> get steps => _steps;

  int get currentStepIndex => _currentStep;

  bool get isComplete => _steps.isEmpty || _currentStep >= _steps.length;

  /// All alignment results in the order they were produced.
  List<AlignmentResult> get alignments => List<AlignmentResult>.unmodifiable(
    _alignments,
  );

  /// Current tempo estimate in beats per minute.
  double get tempoBpm => 60000 / _msPerBeat;

  /// Feeds detected notes (typically already debounced by `NoteEventTracker`).
  ///
  /// [timestampUs] is the capture time of the frame that produced the notes.
  /// Returns semantic events for the UI and the practice evaluator.
  List<FollowingEvent> onNotes(
    List<DetectedNote> notes,
    int timestampUs,
  ) {
    if (notes.isEmpty || isComplete) return const <FollowingEvent>[];
    _ensureAnchor(timestampUs);

    final events = <FollowingEvent>[];
    final sorted = List<DetectedNote>.of(notes)
      ..sort((a, b) => a.onsetTimestampUs.compareTo(b.onsetTimestampUs));
    final batchMidis = <int>{for (final note in sorted) note.midi};

    for (final note in sorted) {
      if (isComplete) break;
      _handleNote(note, batchMidis, timestampUs, events);
    }
    return events;
  }

  /// Advances deadlines without new notes. Call this regularly (≈10 Hz) so
  /// missing notes are declared even when the player stops playing.
  List<FollowingEvent> tick(int timestampUs) {
    if (isComplete) return const <FollowingEvent>[];
    _ensureAnchor(timestampUs);

    final events = <FollowingEvent>[];
    while (!isComplete) {
      if (timestampUs < _deadlineUs(_currentStep)) break;
      _markCurrentStepMissed(timestampUs, events);
      _advance(timestampUs, events, reanchor: true);
    }
    return events;
  }

  /// Current immutable state for the presentation layer.
  FollowingSnapshot get snapshot {
    final complete = isComplete;
    final step = complete ? null : _steps[_currentStep];
    final currentBeat = complete
        ? score.totalBeats
        : step!.startBeat;
    final currentMeasure = complete
        ? (_steps.isEmpty ? 0 : _steps.last.measureNumber)
        : step!.measureNumber;
    final pending = step == null
        ? const <String>[]
        : step.notes
              .where((note) => !_resolvedIds.contains(note.id))
              .map((note) => note.id)
              .toList(growable: false);

    return FollowingSnapshot(
      currentStepIndex: _currentStep,
      currentBeat: currentBeat,
      currentMeasure: currentMeasure,
      expectedMidis: step?.midis ?? const <int>[],
      pendingNoteIds: pending,
      matchedNoteIds: List<String>.unmodifiable(_matchedIds),
      missedNoteIds: List<String>.unmodifiable(_missedIds),
      incorrectMidis: List<int>.unmodifiable(_incorrectMidis),
      progress: _steps.isEmpty ? 1 : _currentStep / _steps.length,
      tempoBpm: tempoBpm,
      isComplete: complete,
      lastAlignment: _lastAlignment,
      lastEventTimestampUs: _lastEventTimestampUs,
    );
  }

  /// Moves to [stepIndex] (clamped). Existing results are kept.
  void seekToStep(int stepIndex) {
    _currentStep = stepIndex.clamp(0, _steps.length);
    _resolvedIds.clear();
    _stepFirstMatchUs = null;
    _anchorUs = null;
    _started = false;
    _prevMatchOnsetUs = null;
    _prevMatchBeat = null;
  }

  /// Returns to the beginning and clears every result.
  void reset() {
    _currentStep = 0;
    _resolvedIds.clear();
    _matchedIds.clear();
    _missedIds.clear();
    _incorrectMidis.clear();
    _alignments.clear();
    _lastIncorrectUs.clear();
    _anchorUs = null;
    _anchorBeat = 0;
    _started = false;
    _stepFirstMatchUs = null;
    _prevMatchOnsetUs = null;
    _prevMatchBeat = null;
    _lastAlignment = null;
    _lastEventTimestampUs = null;
    final bpm = score.tempo.clamp(config.minTempoBpm, config.maxTempoBpm);
    _msPerBeat = 60000 / bpm.toDouble();
  }

  // ---------------------------------------------------------------------------
  // Matching

  void _handleNote(
    DetectedNote note,
    Set<int> batchMidis,
    int timestampUs,
    List<FollowingEvent> events,
  ) {
    final step = _steps[_currentStep];
    final expected = _unresolvedNotes(step);
    final matching = expected.where((n) => n.midi == note.midi).toList();

    if (matching.isNotEmpty) {
      _matchNote(note, step, matching, timestampUs, events);
      return;
    }

    if (config.allowForwardJumps &&
        _tryForwardJump(note, batchMidis, timestampUs, events)) {
      if (!isComplete) {
        _handleNote(note, batchMidis, timestampUs, events);
      }
      return;
    }

    _recordIncorrect(step, note, timestampUs, events);
  }

  /// Looks a few steps ahead for a chord the player has clearly moved to.
  bool _tryForwardJump(
    DetectedNote note,
    Set<int> batchMidis,
    int timestampUs,
    List<FollowingEvent> events,
  ) {
    final last = math.min(
      _currentStep + math.max(config.lookaheadSteps, 1),
      _steps.length - 1,
    );
    final currentDeadline = _deadlineUs(_currentStep);

    for (var candidate = _currentStep + 1; candidate <= last; candidate++) {
      final step = _steps[candidate];
      if (!step.midis.contains(note.midi)) continue;
      final stepMidis = step.midis.toSet();
      final coverage = stepMidis.isEmpty
          ? 0.0
          : stepMidis.intersection(batchMidis).length / stepMidis.length;
      final deadlinePassed = timestampUs >= currentDeadline;
      // A full chord from a later step is convincing on its own. A single note
      // only justifies a jump after the current step is already overdue.
      final convincingChord = stepMidis.length >= 2 && coverage >= 0.8;
      if (!deadlinePassed && !convincingChord) continue;

      while (_currentStep < candidate) {
        _markCurrentStepMissed(timestampUs, events);
        _advance(timestampUs, events, reanchor: true);
      }
      return true;
    }
    return false;
  }

  void _matchNote(
    DetectedNote note,
    ScoreStep step,
    List<ScoreNote> matching,
    int timestampUs,
    List<FollowingEvent> events,
  ) {
    final expectedUs = _expectedOnsetUs(step);
    final timingErrorMs = (note.onsetTimestampUs - expectedUs) / 1000.0;
    final status = timingErrorMs.abs() <= config.timingToleranceMs
        ? AlignmentStatus.correct
        : AlignmentStatus.uncertain;

    if (_stepFirstMatchUs == null) {
      _stepFirstMatchUs = note.onsetTimestampUs;
      _updateTempo(note.onsetTimestampUs, step.startBeat);
      _anchorUs = note.onsetTimestampUs;
      _anchorBeat = step.startBeat;
      _started = true;
    }

    for (final expectedNote in matching) {
      _resolve(
        step,
        expectedNote,
        status,
        detectedMidis: <int>[note.midi],
        confidence: note.confidence,
        timingErrorMs: timingErrorMs,
        timestampUs: note.onsetTimestampUs,
        events: events,
      );
    }

    if (_unresolvedNotes(step).isEmpty) {
      _advance(timestampUs, events, reanchor: false);
    }
  }

  void _recordIncorrect(
    ScoreStep step,
    DetectedNote note,
    int timestampUs,
    List<FollowingEvent> events,
  ) {
    final key = (step.index << 8) ^ note.midi;
    final last = _lastIncorrectUs[key];
    if (last != null &&
        note.onsetTimestampUs - last < config.incorrectCooldownUs) {
      return;
    }
    _lastIncorrectUs[key] = note.onsetTimestampUs;

    final unresolved = _unresolvedNotes(step);
    final expected = unresolved.isEmpty ? null : unresolved.first;
    final alignment = AlignmentResult(
      expectedNoteId: expected?.id ?? '',
      expectedMidi: expected?.midi,
      detectedMidiNotes: List<int>.unmodifiable(<int>[note.midi]),
      status: AlignmentStatus.incorrect,
      confidence: note.confidence,
      timingErrorMs: 0,
      currentMeasure: step.measureNumber,
      stepIndex: step.index,
      timestampUs: note.onsetTimestampUs,
    );
    _incorrectMidis.add(note.midi);
    _lastAlignment = alignment;
    _lastEventTimestampUs = timestampUs;
    _alignments.add(alignment);
    events.add(
      FollowingEvent(
        type: FollowingEventType.noteIncorrect,
        stepIndex: step.index,
        measureNumber: step.measureNumber,
        timestampUs: timestampUs,
        alignment: alignment,
      ),
    );
  }

  void _markCurrentStepMissed(int timestampUs, List<FollowingEvent> events) {
    final step = _steps[_currentStep];
    for (final note in _unresolvedNotes(step)) {
      _resolve(
        step,
        note,
        AlignmentStatus.missed,
        detectedMidis: const <int>[],
        confidence: 1,
        timingErrorMs: 0,
        timestampUs: timestampUs,
        events: events,
      );
    }
  }

  void _resolve(
    ScoreStep step,
    ScoreNote note,
    AlignmentStatus status, {
    required List<int> detectedMidis,
    required double confidence,
    required double timingErrorMs,
    required int timestampUs,
    required List<FollowingEvent> events,
  }) {
    if (!_resolvedIds.add(note.id)) return;

    if (status == AlignmentStatus.missed) {
      _missedIds.add(note.id);
    } else {
      _matchedIds.add(note.id);
    }

    final alignment = AlignmentResult(
      expectedNoteId: note.id,
      expectedMidi: note.midi,
      detectedMidiNotes: List<int>.unmodifiable(detectedMidis),
      status: status,
      confidence: confidence.clamp(0.0, 1.0),
      timingErrorMs: timingErrorMs,
      currentMeasure: step.measureNumber,
      stepIndex: step.index,
      timestampUs: timestampUs,
    );
    _lastAlignment = alignment;
    _lastEventTimestampUs = timestampUs;
    _alignments.add(alignment);

    events.add(
      FollowingEvent(
        type: status == AlignmentStatus.missed
            ? FollowingEventType.noteMissed
            : FollowingEventType.noteMatched,
        stepIndex: step.index,
        measureNumber: step.measureNumber,
        timestampUs: timestampUs,
        alignment: alignment,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Position and timing

  void _advance(
    int timestampUs,
    List<FollowingEvent> events, {
    required bool reanchor,
  }) {
    final previousMeasure = _steps[_currentStep].measureNumber;
    _resolvedIds.clear();
    _stepFirstMatchUs = null;
    _currentStep++;

    if (_currentStep >= _steps.length) {
      _lastEventTimestampUs = timestampUs;
      events.add(
        FollowingEvent(
          type: FollowingEventType.practiceCompleted,
          stepIndex: _currentStep,
          measureNumber: previousMeasure,
          timestampUs: timestampUs,
        ),
      );
      return;
    }

    if (reanchor) {
      _anchorUs = timestampUs;
      _anchorBeat = _steps[_currentStep].startBeat;
      _started = true;
      // A pause or a skipped section invalidates the previous inter-onset
      // interval, so tempo estimation restarts from the new position.
      _prevMatchOnsetUs = null;
      _prevMatchBeat = null;
    }

    final next = _steps[_currentStep];
    _lastEventTimestampUs = timestampUs;
    events.add(
      FollowingEvent(
        type: FollowingEventType.positionChanged,
        stepIndex: _currentStep,
        measureNumber: next.measureNumber,
        timestampUs: timestampUs,
      ),
    );
    if (next.measureNumber != previousMeasure) {
      events.add(
        FollowingEvent(
          type: FollowingEventType.measureChanged,
          stepIndex: _currentStep,
          measureNumber: next.measureNumber,
          timestampUs: timestampUs,
        ),
      );
    }
  }

  List<ScoreNote> _unresolvedNotes(ScoreStep step) => step.notes
      .where((note) => !_resolvedIds.contains(note.id))
      .toList(growable: false);

  void _ensureAnchor(int timestampUs) {
    if (_anchorUs != null) return;
    _anchorUs = timestampUs;
    _anchorBeat = _steps.isEmpty ? 0 : _steps[_currentStep].startBeat;
  }

  int _expectedOnsetUs(ScoreStep step) {
    final anchor = _anchorUs;
    if (anchor == null) return 0;
    return anchor +
        ((step.startBeat - _anchorBeat) * _msPerBeat * 1000).round();
  }

  int _deadlineUs(int stepIndex) {
    final step = _steps[stepIndex];
    final expected = _expectedOnsetUs(step);
    final beatUs = _msPerBeat * 1000;
    final tolerance = !_started
        ? (config.initialGraceBeats * beatUs).round()
        : (config.missToleranceBeats * beatUs).round();
    final clamped = tolerance
        .clamp(config.minMissDeadlineUs, config.maxMissDeadlineUs)
        .toInt();
    return expected + clamped;
  }

  void _updateTempo(int onsetUs, double beat) {
    final previousOnset = _prevMatchOnsetUs;
    final previousBeat = _prevMatchBeat;
    if (previousOnset != null && previousBeat != null) {
      final beatDelta = beat - previousBeat;
      final timeDelta = onsetUs - previousOnset;
      if (beatDelta > 1e-6 && timeDelta > 0) {
        final observedMsPerBeat = timeDelta / beatDelta / 1000.0;
        final observedBpm = 60000 / observedMsPerBeat;
        if (observedBpm >= config.minTempoBpm &&
            observedBpm <= config.maxTempoBpm) {
          _msPerBeat =
              _msPerBeat * (1 - config.tempoSmoothing) +
              observedMsPerBeat * config.tempoSmoothing;
          _msPerBeat = _msPerBeat.clamp(
            60000 / config.maxTempoBpm,
            60000 / config.minTempoBpm,
          );
        }
      }
    }
    _prevMatchOnsetUs = onsetUs;
    _prevMatchBeat = beat;
  }

  @override
  String toString() =>
      'ScoreFollowingEngine(${score.title}, ${_steps.length} steps, '
      'step $_currentStep)';
}
