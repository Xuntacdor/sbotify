# Sbotify — Real-time Music Sheet Follower

Sbotify is an offline-first Flutter application that listens to the instrument you are
playing through the phone microphone, follows the imported sheet music in real time and
highlights the note you are currently playing.

## MVP scope

| Area | Supported in MVP |
| --- | --- |
| Platforms | Android, iOS |
| Scores | MusicXML (`.musicxml`, `.xml`), compressed MusicXML (`.mxl`), MIDI (`.mid`, `.midi`) |
| Instruments | Piano, acoustic guitar, electric guitar, violin, flute, saxophone (one per session) |
| Recognition | Single notes and chords, instrument-specific frequency range and confidence thresholds |
| Following | Tempo-independent online alignment, wrong-note / missed-note detection, repetition tolerance |
| Storage | Fully offline: scores on the file system, metadata and practice history in SQLite (Drift) |
| PDF / images | Out of scope for MVP |

## Repository layout

```
app/                     Flutter application (UI, Riverpod, Drift, renderer)
packages/
  audio_dsp/             Frames, ring buffer, FFT/STFT, windowing, resampling, YIN core
  audio_capture/         Microphone PCM streaming (record), WAV replay, fake source
  pitch_detection/       Instrument profiles, YIN + polyphonic engines, note tracker
  music_score/           Score domain model, MusicXML + MIDI parsers
  score_following/       Online alignment, note matching, practice evaluation
models/                  Model metadata / integration notes for on-device inference
test_data/               Synthetic and recorded audio fixtures, ground truth labels
docs/                    Architecture, API contracts, technical specification
```

## Getting started

```bash
flutter pub get            # in app/ and in every packages/* directory
cd app && flutter run      # device or emulator
```

Regenerate Drift database code:

```bash
cd app && dart run build_runner build --delete-conflicting-outputs
```

Run all tests:

```bash
./tool/test_all.ps1        # Windows
./tool/test_all.sh         # macOS / Linux
```

## Documentation

- [docs/architecture.md](docs/architecture.md) — module boundaries, data flow, decisions
- [docs/api-contracts.md](docs/api-contracts.md) — public interfaces between modules
- [docs/technical-specification.md](docs/technical-specification.md) — condensed product spec
- [docs/roadmap.md](docs/roadmap.md) — implementation plan and MVP checklist

## License

Private project. All rights reserved.
