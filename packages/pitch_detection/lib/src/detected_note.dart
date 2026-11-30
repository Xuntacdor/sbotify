/// A note followed from onset to release.
library;

/// A note detected by [NoteEventTracker].
class DetectedNote {
  const DetectedNote({
    required this.midi,
    required this.velocity,
    required this.onsetTimestampUs,
    this.releaseTimestampUs,
    this.offsetTimestampUs,
    this.confidence = 1,
  });

  final int midi;

  /// 1…127 velocity derived from the peak amplitude.
  final int velocity;

  final int onsetTimestampUs;

  /// Time of the last frame in which the pitch was still present.
  final int? releaseTimestampUs;

  /// Time the tracker declared the note finished.
  final int? offsetTimestampUs;

  bool get isActive => offsetTimestampUs == null;

  int get durationUs => (offsetTimestampUs ?? releaseTimestampUs ?? onsetTimestampUs) -
      onsetTimestampUs;

  final double confidence;

  DetectedNote copyWith({
    int? midi,
    int? velocity,
    int? onsetTimestampUs,
    int? releaseTimestampUs,
    int? offsetTimestampUs,
    double? confidence,
  }) {
    return DetectedNote(
      midi: midi ?? this.midi,
      velocity: velocity ?? this.velocity,
      onsetTimestampUs: onsetTimestampUs ?? this.onsetTimestampUs,
      releaseTimestampUs: releaseTimestampUs ?? this.releaseTimestampUs,
      offsetTimestampUs: offsetTimestampUs ?? this.offsetTimestampUs,
      confidence: confidence ?? this.confidence,
    );
  }

  @override
  String toString() =>
      'DetectedNote($midi, onset ${onsetTimestampUs}us, '
      'offset ${offsetTimestampUs ?? 'active'}us)';
}

/// Kind of change emitted by [NoteEventTracker].
enum NoteEventType { on, off }

/// An onset or release event for a tracked note.
class NoteEvent {
  const NoteEvent({
    required this.type,
    required this.note,
    required this.timestampUs,
  });

  final NoteEventType type;
  final DetectedNote note;
  final int timestampUs;

  bool get isOnset => type == NoteEventType.on;

  bool get isRelease => type == NoteEventType.off;

  @override
  String toString() => 'NoteEvent($type, ${note.midi}, ${timestampUs}us)';
}
