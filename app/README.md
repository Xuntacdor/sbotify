# Sbotify — real-time music sheet follower

Offline-first Flutter app that listens to an instrument, follows the imported score in
real time, highlights the current note, scrolls the sheet and reports accuracy afterwards.
Runs on Android and iOS without any network access.

## Features

- Import MusicXML, compressed `.mxl` and MIDI files from the device.
- Deterministic five-line staff renderer with a stable `ScoreNote.id → Rect` mapping for
  exact highlights and auto-scroll.
- One instrument per practice session: piano, acoustic/electric guitar, violin, flute and
  alto saxophone, each with its own detection profile and transposition.
- Continuous microphone PCM capture, YIN for monophonic instruments and harmonic-aware
  spectral detection for polyphonic ones.
- Tempo-independent following with a forward-jump search and a tempo-derived deadline
  before a note is declared missed.
- Results with accuracy, correct/missed/wrong counts, timing statistics and a
  measure-by-measure breakdown; sessions are saved and browsable in History.
- Demo mode synthesises the score as paced tones so the follower can be tried on a
  simulator or desktop without a microphone.
- Everything stays on the device: Drift/SQLite metadata plus the original score files in
  the application documents directory.

## Repository layout

```
app/                    Flutter application (UI, Riverpod, Drift, practice pipeline)
packages/
  audio_dsp/            Frames, ring buffer, FFT/STFT, YIN core, pitch math
  audio_capture/        Microphone, WAV replay and fake capture
  pitch_detection/      Instrument profiles, mono/poly engines, note tracking
  music_score/          Domain model, MusicXML and MIDI parsers
  score_following/      Online alignment, tempo estimation, missed-note deadlines
  practice_evaluator/   Session statistics and per-measure summaries
docs/                   Architecture, specification, API contracts, roadmap
test_data/              Small scores used by parser and pipeline tests
```

## Requirements

- Flutter 3.44+ with Dart 3.9+
- Android SDK for Android builds, Xcode for iOS builds
- No backend, account or network connection

## Run

```powershell
cd app
flutter pub get
flutter run
```

Android needs the `RECORD_AUDIO` permission and iOS needs
`NSMicrophoneUsageDescription`; both are already configured in the platform projects.

## Practise

1. Open **Library** and import a score (MusicXML, `.mxl` or MIDI).
2. Tap the score, then **Practise** to use the microphone or **Try demo** to play the
   score as synthesised tones.
3. Play along; the current note is highlighted and the sheet follows automatically.
4. Stop with **Stop practice** (or let the score finish). The take is saved and the
   result screen shows accuracy, timing and the per-measure breakdown.
5. Open **History** to review or delete saved takes.

## Tests and checks

```powershell
cd app
flutter analyze
flutter test
```

Pure-Dart packages use `dart test` from their own directory. The practice pipeline is
covered by deterministic tests with a scripted detection engine and `FakeAudioCapture`,
so no device or microphone is needed.

## Architecture at a glance

Audio never reaches the widget tree. The pipeline collapses frame-rate data into note
events and then into alignment results:

```
AudioCapture → PcmAudioFrame → PitchDetectionEngine → NoteEventTracker
             → ScoreFollowingEngine → PracticeEvaluator → PracticeSessionState
```

The practice engine is a local `ValueNotifier`, while Riverpod owns the global score,
instrument and database dependencies. See `docs/architecture.md` for the full picture.

## Known limitations

- The MVP practises the first part of a score; part selection is a next-iteration item.
- The bundled staff renderer targets the notation used by the supported test scores.
  Verovio/SVG is deferred behind the `ScoreRenderer` interface.
- Pitch detection is a DSP baseline; polyphonic accuracy depends on the instrument and
  room acoustics.
- Demo mode uses sine tones, not a recording of real playing.

## Documentation

- `docs/architecture.md` — layers, data flow, key decisions
- `docs/technical-specification.md` — condensed specification
- `docs/api-contracts.md` — package and app seams
- `docs/roadmap.md` — milestones and next iterations
