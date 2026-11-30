# Public API contracts

These interfaces are the seams between packages. Anything not listed here is internal and
may change without notice.

## audio_dsp

```dart
class PcmAudioFrame {
  final Float32List samples;   // mono, normalized to [-1, 1]
  final int sampleRate;
  final int channelCount;      // always 1 after down-mix
  final int timestampUs;       // capture time of the first sample
  final int sequence;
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
abstract interface class AudioCapture {
  Future<void> initialize();
  Future<Stream<PcmAudioFrame>> start();
  Future<void> stop();
  Future<void> dispose();
  Stream<AudioCaptureState> get state;
}
```

Implementations: `RecordAudioCapture` (device microphone), `WavFileAudioCapture` (replay),
`FakeAudioCapture` (tests).

## pitch_detection

```dart
class InstrumentProfile {
  final String id, name;
  final int minMidi, maxMidi, preferredSampleRate, expectedPolyphony;
  final bool polyphonic;
  final double confidenceThreshold;
  final int transpositionSemitones;
}

abstract interface class PitchDetectionEngine {
  Future<void> initialize({required InstrumentProfile profile});
  Future<List<PitchCandidate>> process(PcmAudioFrame frame);
  Future<void> reset();
  Future<void> dispose();
}

class PitchCandidate {
  final int midi;
  final double frequency, confidence, amplitude;
}

class DetectedNote {          // output of NoteEventTracker
  final int midi;
  final double velocity;
  final int onsetTimestampUs;
  final int releaseTimestampUs;
  final int? offsetTimestampUs;
}

class NoteEventTracker {
  NoteEventTracker({required InstrumentProfile profile});
  List<NoteEvent> addCandidates(List<PitchCandidate> candidates, int timestampUs);
}
```

## music_score

```dart
class MusicScore {
  final String title, composer;
  final double tempo;
  final MusicTimeSignature timeSignature;
  final List<ScorePart> parts;
  final List<ScoreStep> steps;      // chord groups ordered by startBeat
  final double totalBeats;
  List<ScoreNote> get notes;
  ScoreMeasure? measureAtBeat(double beat);
}

class ScoreNote {
  final String id;
  final int midi;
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
  ScoreFollowingEngine({required MusicScore score, required InstrumentProfile profile});
  List<FollowingEvent> onNotes(List<DetectedNote> notes, int timestampUs);
  List<FollowingEvent> tick(int timestampUs);
  FollowingSnapshot get snapshot;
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
}
```

## app storage

`ScoreRepository` persists imported scores and returns `StoredScore` records.
`PracticeRepository` persists sessions, per-note events and computed summaries.
