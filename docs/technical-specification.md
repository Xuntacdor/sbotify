# Technical specification (condensed)

## 1. Product

Offline-first mobile practice companion. The user imports a score, picks one instrument,
places the phone near the instrument and plays. The app reads the sheet, transcribes the
microphone in real time, aligns the performance with the score, highlights the current
note, auto-scrolls and reports accuracy afterwards.

MVP success criteria:

- Import MusicXML / MXL and MIDI.
- Render the score with a note-to-layout mapping.
- Continuous microphone streaming.
- Single-note and chord detection within the selected instrument range.
- Position tracking when the user plays faster or slower than the written tempo.
- Correct / incorrect / missed note detection.
- Persisted practice results with a measure-by-measure breakdown and history.
- Demo mode that synthesises the score as tones for devices without a microphone.
- Runs on real Android and iOS devices.
- No internet dependency.

Out of MVP: PDF and image OMR, multi-instrument sessions, cloud sync.

## 2. Architecture

Clean Architecture + feature-based packages + event-driven audio pipeline.

```
Presentation → Application state → Domain engines → Audio pipeline → Infrastructure
```

Audio never enters the widget tree. Frame-rate data is collapsed into note events, then
into alignment results.

## 3. Stack

| Layer | Technology |
| --- | --- |
| Framework | Flutter (Android, iOS) |
| Language | Dart |
| State | Riverpod |
| Microphone | record (PCM16 stream) |
| DSP | fftea (FFT/STFT), custom ring buffer + YIN |
| MusicXML | custom timeline parser on `package:xml` (see decision below) |
| MIDI | custom Standard MIDI File parser |
| Rendering | Flutter staff renderer behind a `ScoreRenderer` interface |
| ML | replacement point: `PitchDetectionEngine` (Basic Pitch / ONNX / TFLite later) |
| Database | Drift + SQLite |
| Files | file_picker, path_provider |

## 4. Audio configuration

| Parameter | Value |
| --- | --- |
| Sample rate | 44,100 or 48,000 Hz (actual stream rate is honoured) |
| Channels | Mono |
| Capture format | PCM16 |
| Internal format | Float32 |
| FFT size | 4096 (guitar/piano) / 2048 (flute) |
| Hop size | 512 / 1024 |
| Window | Hann |
| Analysis | Background isolate / async single-flight worker |

Every frame carries a microsecond timestamp aligned to capture time.

## 5. Recognition

YIN for monophonic instruments (violin, flute, saxophone), harmonic-product-spectrum peak
picking with harmonic suppression for polyphonic instruments (piano, acoustic and electric
guitar). Note ON/OFF is produced by hysteresis over confidence and amplitude, with an
onset debounce and a release timeout. Transposition in the instrument profile maps written
pitch to sounding MIDI (e.g. guitar sounds an octave below notation).

## 6. Score model

`MusicScore` → `ScorePart` → `ScoreMeasure` → `ScoreNote` with absolute `startBeat` in
quarter notes, not a per-measure index. Parsing covers sharps/flats, key signatures,
accidentals, octaves, grace notes, chords, ties, rests, multiple voices, multiple staves,
backup/forward moves, compressed `.mxl` archives and tempo/time signatures.

## 7. Following

Three layers: candidate matching (MIDI equality), temporal alignment (onset order,
durations, tempo estimate) and position estimation (canonical step pointer with a small
forward-jump search). Handled cases: correct, wrong, missed (after a tempo-derived
deadline), repeated notes, slow/fast playing and stopping mid-piece.

## 8. Evaluation

Per-note outcomes (`correct`, `incorrect`, `missed`) are aggregated into accuracy, counts,
timing error statistics and a per-measure breakdown. Sessions are persisted with their
event log and can be reviewed or deleted from History.

## 9. Performance targets

Continuous capture, no UI blocking, pitch latency 100–250 ms, alignment update 50–150 ms,
60 FPS UI, score import < 3 s for typical files, zero crashes / buffer overflows in tests.

## 10. Platform notes

Android: `RECORD_AUDIO` permission, minSdk 24, `AudioRecord` via `record`.
iOS: `NSMicrophoneUsageDescription`, deployment target 15.0, `AVAudioEngine` via `record`.
Audio session interruptions (calls, app backgrounding, permission revocation, Bluetooth
route changes) are surfaced as capture state changes and pause the practice session.
