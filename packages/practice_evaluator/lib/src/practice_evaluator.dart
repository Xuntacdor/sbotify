/// Accumulates [AlignmentResult]s into a [PracticeSummary].
library;

import 'dart:math' as math;

import 'package:score_following/score_following.dart';

import 'practice_summary.dart';

class _MeasureAccumulator {
  int correct = 0;
  int incorrect = 0;
  int missed = 0;
}

/// Collects alignment events for one practice take.
///
/// The evaluator is deliberately independent from the follower: it accepts any
/// sequence of [AlignmentResult]s, which makes replaying a saved session or
/// testing the statistics straightforward.
class PracticeEvaluator {
  PracticeEvaluator({
    required this.scoreTitle,
    required this.expectedNotes,
    this.partId,
    this.expectedByMeasure = const <int, int>{},
    int? startedAtUs,
  }) : _startedAtUs = startedAtUs;

  final String scoreTitle;
  final String? partId;

  /// Total number of notes the score expects in the practised range.
  final int expectedNotes;

  /// Optional expected note count per measure for a complete measure score.
  final Map<int, int> expectedByMeasure;

  int? _startedAtUs;
  int _lastTimestampUs = 0;

  /// First resolution for each expected note id wins.
  final Map<String, AlignmentResult> _resolved = <String, AlignmentResult>{};
  final List<AlignmentResult> _incorrect = <AlignmentResult>[];
  final List<double> _timingErrorsMs = <double>[];
  final Map<int, _MeasureAccumulator> _measures = <int, _MeasureAccumulator>{};

  int get startedAtUs => _startedAtUs ?? 0;

  int get lastTimestampUs => _lastTimestampUs;

  bool get hasData => _resolved.isNotEmpty || _incorrect.isNotEmpty;

  int get resolvedNoteCount => _resolved.length;

  int get incorrectNoteCount => _incorrect.length;

  /// Adds a single result. Returns `false` when it duplicates an already
  /// resolved expected note.
  bool addAlignment(AlignmentResult alignment, {int? timestampUs}) {
    final timestamp = timestampUs ?? alignment.timestampUs ?? 0;
    _startedAtUs ??= timestamp;
    if (timestamp > _lastTimestampUs) _lastTimestampUs = timestamp;

    switch (alignment.status) {
      case AlignmentStatus.pending:
        return false;
      case AlignmentStatus.incorrect:
        _incorrect.add(alignment);
        _measure(alignment.currentMeasure).incorrect++;
        return true;
      case AlignmentStatus.correct:
      case AlignmentStatus.uncertain:
        if (!_recordResolved(alignment)) return false;
        _timingErrorsMs.add(alignment.timingErrorMs.abs());
        _measure(alignment.currentMeasure).correct++;
        return true;
      case AlignmentStatus.missed:
        if (!_recordResolved(alignment)) return false;
        _measure(alignment.currentMeasure).missed++;
        return true;
    }
  }

  /// Adds every alignment carried by [events].
  void addEvents(Iterable<FollowingEvent> events) {
    for (final event in events) {
      final alignment = event.alignment;
      if (alignment != null) {
        addAlignment(alignment, timestampUs: event.timestampUs);
      }
    }
  }

  /// Builds the current summary. Pass [endedAtUs] when the take is over.
  PracticeSummary summary({int? endedAtUs}) {
    var correct = 0;
    var uncertain = 0;
    var missed = 0;
    for (final alignment in _resolved.values) {
      switch (alignment.status) {
        case AlignmentStatus.correct:
          correct++;
        case AlignmentStatus.uncertain:
          uncertain++;
        case AlignmentStatus.missed:
          missed++;
        case AlignmentStatus.incorrect:
        case AlignmentStatus.pending:
          break;
      }
    }

    final expected = expectedNotes > 0
        ? expectedNotes
        : _resolved.length;

    final measureNumbers = <int>{
      ...expectedByMeasure.keys,
      ..._measures.keys,
    }.toList()..sort();
    final measures = <MeasureSummary>[];
    for (final number in measureNumbers) {
      final accumulator = _measures[number] ?? _MeasureAccumulator();
      final measureExpected = expectedByMeasure[number] ??
          (accumulator.correct + accumulator.missed);
      measures.add(
        MeasureSummary(
          measureNumber: number,
          expected: measureExpected,
          correct: accumulator.correct,
          incorrect: accumulator.incorrect,
          missed: accumulator.missed,
        ),
      );
    }

    final timing = _timingStats();
    return PracticeSummary(
      scoreTitle: scoreTitle,
      partId: partId,
      expectedNotes: expected,
      correctNotes: correct,
      uncertainNotes: uncertain,
      missedNotes: missed,
      incorrectNotes: _incorrect.length,
      startedAtUs: _startedAtUs ?? 0,
      endedAtUs: endedAtUs ?? _lastTimestampUs,
      timingMeanAbsMs: timing.$1,
      timingStdDevMs: timing.$2,
      measureSummaries: List<MeasureSummary>.unmodifiable(measures),
    );
  }

  /// Clears all collected results but keeps the score metadata.
  void reset({int? startedAtUs}) {
    _startedAtUs = startedAtUs;
    _lastTimestampUs = 0;
    _resolved.clear();
    _incorrect.clear();
    _timingErrorsMs.clear();
    _measures.clear();
  }

  bool _recordResolved(AlignmentResult alignment) {
    if (alignment.expectedNoteId.isEmpty) return false;
    if (_resolved.containsKey(alignment.expectedNoteId)) return false;
    _resolved[alignment.expectedNoteId] = alignment;
    return true;
  }

  _MeasureAccumulator _measure(int number) =>
      _measures.putIfAbsent(number, _MeasureAccumulator.new);

  (double, double) _timingStats() {
    if (_timingErrorsMs.isEmpty) return (0, 0);
    var sum = 0.0;
    for (final value in _timingErrorsMs) {
      sum += value;
    }
    final mean = sum / _timingErrorsMs.length;
    var variance = 0.0;
    for (final value in _timingErrorsMs) {
      final delta = value - mean;
      variance += delta * delta;
    }
    variance /= _timingErrorsMs.length;
    return (mean, variance <= 0 ? 0 : math.sqrt(variance));
  }
}
