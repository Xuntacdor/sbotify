import 'dart:async';

import 'package:audio_capture/audio_capture.dart';
import 'package:audio_dsp/audio_dsp.dart';
import 'package:flutter/foundation.dart';
import 'package:music_score/music_score.dart';
import 'package:pitch_detection/pitch_detection.dart';
import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:score_following/score_following.dart';

import '../score_view/score_renderer.dart';
import 'practice_session_state.dart';

/// Owns one practice take: capture -> detection -> note tracking -> following.
///
/// Frames are processed one at a time; if analysis falls behind, only the most
/// recent frame is kept, which prevents an unbounded queue on slow devices.
class PracticeSessionEngine extends ValueNotifier<PracticeSessionState> {
  PracticeSessionEngine({
    required this.score,
    required this.profile,
    required this.capture,
    this.partId,
    this.config = const FollowingConfig(),
    this.tickInterval = const Duration(milliseconds: 100),
    DateTime Function()? clock,
    PitchDetectionEngine Function(InstrumentProfile)? detectionFactory,
    NoteEventTracker Function(InstrumentProfile)? trackerFactory,
  }) : _clock = clock ?? DateTime.now,
       _detectionFactory = detectionFactory ?? createPitchDetectionEngine,
       _trackerFactory =
           trackerFactory ?? ((profile) => NoteEventTracker(profile: profile)),
       super(const PracticeSessionState(status: PracticeSessionStatus.idle)) {
    _follower = ScoreFollowingEngine(
      score: score,
      profile: profile,
      partId: partId,
      config: config,
    );
    final expectedByMeasure = <int, int>{};
    var expectedNotes = 0;
    for (final step in _follower.steps) {
      for (final note in step.notes) {
        expectedNotes++;
        expectedByMeasure[note.measureNumber] =
            (expectedByMeasure[note.measureNumber] ?? 0) + 1;
      }
    }
    _evaluator = PracticeEvaluator(
      scoreTitle: score.title,
      expectedNotes: expectedNotes,
      partId: partId,
      expectedByMeasure: expectedByMeasure,
    );
  }

  final MusicScore score;
  final InstrumentProfile profile;
  final AudioCapture capture;
  final String? partId;
  final FollowingConfig config;
  final Duration tickInterval;

  final DateTime Function() _clock;
  final PitchDetectionEngine Function(InstrumentProfile) _detectionFactory;
  final NoteEventTracker Function(InstrumentProfile) _trackerFactory;

  late final ScoreFollowingEngine _follower;
  late final PracticeEvaluator _evaluator;

  PitchDetectionEngine? _detection;
  NoteEventTracker? _tracker;
  StreamSubscription<PcmAudioFrame>? _frames;
  StreamSubscription<AudioCaptureState>? _captureStates;
  Timer? _timer;

  DateTime? _startedAt;
  int _lastAudioTimestampUs = 0;
  double _latestLevel = 0;

  bool _processing = false;
  PcmAudioFrame? _pendingFrame;
  bool _streamEnded = false;
  bool _stopping = false;
  bool _finishing = false;
  bool _closed = false;
  PracticeSessionResult? _result;

  /// Starts capture and the analysis loop.
  Future<void> start() async {
    if (_closed) throw StateError('practice engine is closed');
    if (value.status == PracticeSessionStatus.running ||
        value.status == PracticeSessionStatus.preparing) {
      return;
    }

    _setState(
      const PracticeSessionState(status: PracticeSessionStatus.preparing),
    );
    try {
      _startedAt = _clock();
      _evaluator.reset(startedAtUs: _startedAt!.microsecondsSinceEpoch);
      await capture.initialize();
      final detection = _detectionFactory(profile);
      _detection = detection;
      await detection.initialize(profile: profile);
      _tracker = _trackerFactory(profile);
      _captureStates = capture.state.listen(_onCaptureState);
      final stream = await capture.start();
      _frames = stream.listen(
        _enqueue,
        onError: _onFrameError,
        onDone: _onFrameStreamDone,
      );
      _timer = Timer.periodic(tickInterval, (_) => _tick());
      _emitRunning();
    } on Object catch (error) {
      await _abort(error);
      rethrow;
    }
  }

  /// Stops the take and returns its result. Safe to call more than once.
  Future<PracticeSessionResult?> stop() {
    return _finish(completed: _follower.isComplete);
  }

  void _enqueue(PcmAudioFrame frame) {
    if (_stopping || _closed) return;
    if (_processing) {
      _pendingFrame = frame;
      return;
    }
    unawaited(_drain(frame));
  }

  Future<void> _drain(PcmAudioFrame first) async {
    _processing = true;
    PcmAudioFrame? frame = first;
    try {
      while (frame != null) {
        await _processFrame(frame);
        frame = _pendingFrame;
        _pendingFrame = null;
      }
    } on Object catch (error) {
      await _abort(error);
    } finally {
      _processing = false;
      if (_streamEnded && !_stopping) {
        unawaited(_finish(completed: _follower.isComplete));
      }
    }
  }

  Future<void> _processFrame(PcmAudioFrame frame) async {
    final detection = _detection;
    final tracker = _tracker;
    if (detection == null || tracker == null) return;

    final candidates = await detection.process(frame);
    if (_stopping || _closed) return;

    _latestLevel = (frame.rms * 5).clamp(0.0, 1.0);
    _lastAudioTimestampUs = frame.endTimestampUs;

    final noteEvents = tracker.addCandidates(candidates, frame.timestampUs);
    final onsets = <DetectedNote>[
      for (final event in noteEvents)
        if (event.isOnset) event.note,
    ];
    if (onsets.isNotEmpty) {
      final followingEvents = _follower.onNotes(onsets, frame.timestampUs);
      _handleFollowingEvents(followingEvents);
    }
  }

  void _tick() {
    if (_stopping || _closed || !value.isRunning) return;
    final events = _follower.tick(_lastAudioTimestampUs);
    _handleFollowingEvents(events);
    _emitRunning();
  }

  void _handleFollowingEvents(List<FollowingEvent> events) {
    if (events.isEmpty) return;
    _evaluator.addEvents(events);
    for (final event in events) {
      if (event.type == FollowingEventType.practiceCompleted) {
        unawaited(_finish(completed: true));
        return;
      }
    }
  }

  void _emitRunning() {
    if (_stopping || _closed) return;
    final snapshot = _follower.snapshot;
    final highlights = _buildHighlights(snapshot);
    String? currentNoteId;
    if (!snapshot.isComplete) {
      if (snapshot.pendingNoteIds.isNotEmpty) {
        currentNoteId = snapshot.pendingNoteIds.first;
      } else {
        final index = snapshot.currentStepIndex;
        if (index >= 0 && index < _follower.steps.length) {
          final notes = _follower.steps[index].notes;
          if (notes.isNotEmpty) currentNoteId = notes.first.id;
        }
      }
    }

    final started = _startedAt;
    final elapsed = started == null
        ? 0
        : _clock().difference(started).inMicroseconds;
    _setState(
      PracticeSessionState(
        status: PracticeSessionStatus.running,
        snapshot: snapshot,
        level: _latestLevel,
        elapsedUs: elapsed,
        activeMidis: _tracker?.activeMidi ?? const <int>[],
        highlights: highlights,
        currentNoteId: currentNoteId,
      ),
    );
  }

  Map<String, NoteHighlight> _buildHighlights(FollowingSnapshot snapshot) {
    final highlights = <String, NoteHighlight>{};
    for (final id in snapshot.matchedNoteIds) {
      highlights[id] = NoteHighlight.correct;
    }
    for (final id in snapshot.missedNoteIds) {
      highlights[id] = NoteHighlight.missed;
    }
    for (final id in snapshot.pendingNoteIds) {
      highlights[id] = NoteHighlight.active;
    }
    return Map<String, NoteHighlight>.unmodifiable(highlights);
  }

  Future<PracticeSessionResult?> _finish({required bool completed}) async {
    if (_finishing || _result != null) return _result;
    _finishing = true;
    _stopping = true;
    _timer?.cancel();
    _timer = null;
    await _frames?.cancel();
    _frames = null;
    await _captureStates?.cancel();
    _captureStates = null;
    try {
      await capture.stop();
    } on Object {
      // The result below is still useful even if the device already stopped.
    }
    final detection = _detection;
    _detection = null;
    if (detection != null) {
      try {
        await detection.dispose();
      } on Object {
        // Ignore release failures; the take is over.
      }
    }
    _tracker?.reset();

    final summary = _evaluator.summary(
      endedAtUs: _clock().microsecondsSinceEpoch,
    );
    final result = PracticeSessionResult(
      summary: summary,
      alignments: _follower.alignments,
      completed: completed,
    );
    _result = result;

    final snapshot = _follower.snapshot;
    final started = _startedAt;
    final elapsed = started == null
        ? 0
        : _clock().difference(started).inMicroseconds;
    _setState(
      PracticeSessionState(
        status: PracticeSessionStatus.finished,
        snapshot: snapshot,
        elapsedUs: elapsed,
        highlights: _buildHighlights(snapshot),
        result: result,
      ),
    );
    _finishing = false;
    return result;
  }

  Future<void> _abort(Object error) async {
    if (_finishing || _closed) return;
    _finishing = true;
    _stopping = true;
    _timer?.cancel();
    _timer = null;
    await _frames?.cancel();
    _frames = null;
    await _captureStates?.cancel();
    _captureStates = null;
    try {
      await capture.stop();
    } on Object {
      // Keep the original error.
    }
    final detection = _detection;
    _detection = null;
    if (detection != null) {
      try {
        await detection.dispose();
      } on Object {
        // Keep the original error.
      }
    }
    _setState(
      PracticeSessionState(
        status: PracticeSessionStatus.error,
        snapshot: _follower.snapshot,
        errorMessage: _describeError(error),
      ),
    );
    _finishing = false;
  }

  void _onCaptureState(AudioCaptureState state) {
    if (state.status != AudioCaptureStatus.error || _stopping) return;
    unawaited(
      _abort(
        state.error ?? AudioCaptureException(state.message ?? 'capture failed'),
      ),
    );
  }

  void _onFrameError(Object error, StackTrace stackTrace) {
    unawaited(_abort(error));
  }

  void _onFrameStreamDone() {
    _streamEnded = true;
    if (!_processing && !_stopping) {
      unawaited(_finish(completed: _follower.isComplete));
    }
  }

  String _describeError(Object error) {
    if (error is AudioCaptureException) return error.message;
    return error.toString();
  }

  void _setState(PracticeSessionState next) {
    if (_closed) return;
    value = next;
  }

  Future<void> _release() async {
    _timer?.cancel();
    _timer = null;
    await _frames?.cancel();
    _frames = null;
    await _captureStates?.cancel();
    _captureStates = null;
    try {
      await capture.dispose();
    } on Object {
      // Releasing is best effort.
    }
    final detection = _detection;
    _detection = null;
    if (detection != null) {
      try {
        await detection.dispose();
      } on Object {
        // Releasing is best effort.
      }
    }
    _tracker?.reset();
  }

  /// Releases capture and analysis resources.
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _release();
    super.dispose();
  }

  @override
  void dispose() {
    if (_closed) return;
    _closed = true;
    unawaited(_release());
    super.dispose();
  }
}
