# Public API contracts

These interfaces are the seams between packages and between the app layers. Anything not
listed here is internal and may change without notice.

## audio_dsp

```dart
class PcmAudioFrame {
  final Float32List samples;   // mono, normalized to [-1, 1]
  final int sampleRate;
  final int channelCount;      // always 1 after down-mix
  final int timestampUs;       // capture time of the first sample
  final int sequence;

  int get durationUs;
  int get endTimestampUs;
  double get rms;
}

class Stft {
  Stft({required int fftSize, required int hopSize, WindowFunction window});
  List<SpectralFrame> process(Float32List samples);
  void reset();
}
```

Pitch <-> frequency conversion lives in `music_score` (`frequencyToMidi`,
`midiToFrequency`, `centsOffPitch`) so every package shares one implementation.

## audio_capture

```dart
enum AudioCaptureStatus { idle, starting, capturing, stopped, error, disposed }

class AudioCaptureState {
  final AudioCaptureStatus status;
  final String? message;
  final Object? error;
  bool get isCapturing;
}

abstract interface class AudioCapture {
  Future<void> initialize();
  Future<Stream<PcmAudioFrame>> start();
  Future<void> stop();
  Future<void> dispose();
  Stream<AudioCaptureState> get state;
  AudioCaptureState get currentState;
}
```

Implementations: `RecordAudioCapture` (device microphone), `WavFileAudioCapture` (replay),
`FakeAudioCapture` (tests). The app adds `ScoreDemoAudioCapture`, which synthesises score
steps as paced sine-tone chords for the demo practice mode.

## pitch_detection

```dart
class InstrumentProfile {
  final String id, name;
  final int minMidi, maxMidi, preferredSampleRate, expectedPolyphony;
  final DetectionStrategy strategy;
  final double confidenceThreshold;
  final int transpositionSemitones;
  final double minAmplitude;

  bool get isPolyphonic;
  int toWrittenMidi(int soundingMidi);
  int toSoundingMidi(int writtenMidi);
}

abstract interface class PitchDetectionEngine {
  Future<void> initialize({required InstrumentProfile profile});
  Future<List<PitchCandidate>> process(PcmAudioFrame frame);
  Future<void> reset();
  Future<void> dispose();
  InstrumentProfile? get profile;
}

PitchDetectionEngine createPitchDetectionEngine(InstrumentProfile profile);

class PitchCandidate {
  final int midi;
  final double frequency, confidence, amplitude;
  final int timestampUs;
}

class DetectedNote {          // output of NoteEventTracker
  final int midi;
  final int velocity;
  final int onsetTimestampUs;
  final int? releaseTimestampUs;
  final int? offsetTimestampUs;
  final double confidence;
  bool get isActive;
}

class NoteEventTracker {
  NoteEventTracker({required InstrumentProfile profile});
  List<NoteEvent> addCandidates(List<PitchCandidate> candidates, int timestampUs);
  List<NoteEvent> finish(int timestampUs);
  List<int> get activeMidi;
  List<DetectedNote> get activeNotes;
  void reset();
}
```

`InstrumentProfiles.all` contains the built-in piano, acoustic guitar, electric guitar,
violin, flute and alto saxophone profiles.

## music_score

```dart
class MusicScore {
  final String title, composer;
  final double tempo;
  final MusicTimeSignature timeSignature;
  final KeySignature keySignature;
  final List<ScorePart> parts;
  final List<ScoreStep> steps;      // chord groups ordered by startBeat
  final double totalBeats;

  List<ScoreNote> get notes;
  List<ScoreNote> get soundingNotes;
  ScorePart? partById(String id);
  List<ScoreStep> stepsForPart(String partId);
  ScoreMeasure? measureAtBeat(double beat, {String? partId});
}

class ScoreNote {
  final String id;
  final Pitch? pitch;
  final int? midi;                  // sounding MIDI
  final double startBeat, durationBeats;
  final int measureNumber;
  final bool isRest;
}

abstract interface class ScoreParser {
  MusicScore parse(String source, {String? title});
}
```

Implementations: `MusicXmlScoreParser`, `MidiScoreParser`; `ScoreImporter` dispatches on
file extension and handles `.mxl` decompression.

## score_following

```dart
class ScoreFollowingEngine {
  ScoreFollowingEngine({
    required MusicScore score,
    required InstrumentProfile profile,
    String? partId,
    FollowingConfig config,
  });

  List<FollowingEvent> onNotes(List<DetectedNote> notes, int timestampUs);
  List<FollowingEvent> tick(int timestampUs);
  FollowingSnapshot get snapshot;
  List<AlignmentResult> get alignments;
  List<ScoreStep> get steps;
  bool get isComplete;
  double get tempoBpm;
  void seekToStep(int stepIndex);
  void reset();
}

enum AlignmentStatus { correct, incorrect, missed, pending, uncertain }

class AlignmentResult {
  final String expectedNoteId;
  final List<int> detectedMidiNotes;
  final AlignmentStatus status;
  final double confidence;
  final double timingErrorMs;
  final int currentMeasure;
  final int stepIndex;
  final int? expectedMidi;
  final int? timestampUs;
}

class FollowingSnapshot {
  final int currentStepIndex;
  final int currentMeasure;
  final List<int> expectedMidis;
  final List<String> pendingNoteIds, matchedNoteIds, missedNoteIds;
  final double progress, tempoBpm;
  final bool isComplete;
}
```

## practice_evaluator

```dart
class PracticeEvaluator {
  PracticeEvaluator({
    required String scoreTitle,
    required int expectedNotes,
    String? partId,
    Map<int, int> expectedByMeasure,
  });

  void addEvents(Iterable<FollowingEvent> events);
  bool addAlignment(AlignmentResult alignment, {int? timestampUs});
  PracticeSummary summary({int? endedAtUs});
  void reset({int? startedAtUs});
}

class PracticeSummary {
  final int expectedNotes, correctNotes, uncertainNotes, missedNotes, incorrectNotes;
  final double timingMeanAbsMs, timingStdDevMs;
  final List<MeasureSummary> measureSummaries;
  double get completion;
  double get accuracyPercent;
  int get score;
}
```

## app rendering

The renderer is a backend boundary. The MVP ships `StaffScoreRenderer`; a Verovio/SVG
implementation can satisfy the same contract later.

```dart
enum NoteHighlight { active, correct, incorrect, missed }

abstract interface class ScoreRenderer {
  String get id;
  ScoreLayout layout(MusicScore score, ScoreLayoutConfig config);
  CustomPainter painter(
    ScoreLayout layout,
    ScoreRenderStyle style, {
    Map<String, NoteHighlight> highlights,
  });
}

class ScoreLayout {
  final Size size;
  final List<ScoreSystemLayout> systems;
  final List<ScoreMeasureLayout> measures;
  final List<ScoreNoteLayout> notes;
  final Map<String, Rect> noteBounds;   // stable ScoreNote.id -> hit box
}
```

`ScoreView` owns scrolling and keeps `followNoteId` in view. It accepts a
`Map<String, NoteHighlight>` so the practice screen can paint correct, missed and pending
notes without rebuilding the layout.

## app practice pipeline

```dart
class PracticeSessionEngine extends ValueNotifier<PracticeSessionState> {
  PracticeSessionEngine({
    required MusicScore score,
    required InstrumentProfile profile,
    required AudioCapture capture,
    String? partId,
    FollowingConfig config,
    Duration tickInterval,
    DateTime Function()? clock,
    PitchDetectionEngine Function(InstrumentProfile)? detectionFactory,
    NoteEventTracker Function(InstrumentProfile)? trackerFactory,
  });

  Future<void> start();
  Future<PracticeSessionResult?> stop();
  Future<void> close();
}

class PracticeSessionState {
  final PracticeSessionStatus status;   // idle, preparing, running, finished, error
  final FollowingSnapshot? snapshot;
  final double level;                   // 0..1 input meter
  final int elapsedUs;
  final List<int> activeMidis;
  final Map<String, NoteHighlight> highlights;
  final String? currentNoteId;
  final PracticeSessionResult? result;
  final String? errorMessage;
}
```

The engine is intentionally a local `ValueNotifier` rather than a global provider: a take
is ephemeral, while Riverpod owns the database, score and instrument dependencies. The
injected detection/tracker factories make the pipeline deterministic in tests.

## app storage

```dart
class ScoreRepository {
  Stream<List<StoredScore>> watchScores();
  Future<MusicScore?> loadScore(String id);
  Future<void> saveScore(MusicScore score, {required String id, ...});
  Future<void> deleteScore(String id);
}

class PracticeRepository {
  Stream<List<PracticeSessionRecord>> watchSessions();
  Future<PracticeSessionRecord?> findSession(String id);
  Future<PracticeSessionDetail?> loadDetail(String sessionId);
  Future<void> saveSession({
    required String id,
    required String scoreId,
    required String instrumentId,
    required String instrumentName,
    required PracticeSummary summary,
    Iterable<AlignmentResult> alignments,
    bool completed,
    DateTime? startedAt,
    DateTime? endedAt,
  });
  Future<void> deleteSession(String id);
}
```

Riverpod providers in `app/lib/src/data/providers.dart`: `databaseProvider`,
`scoreRepositoryProvider`, `practiceRepositoryProvider`, `libraryScoresProvider`,
`storedScoreProvider`, `historyProvider`, `practiceDetailProvider`. The selected
instrument lives in `app/lib/src/state/instrument_provider.dart` as `instrumentProvider`.
