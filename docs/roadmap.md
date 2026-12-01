# Roadmap

## Milestones

| Milestone | Content | Status |
| --- | --- | --- |
| M1 — Audio recognition | Capture → DSP → pitch → note events, live debug screen | implemented |
| M2 — Sheet rendering | MusicXML/MIDI import, domain model, staff rendering, note mapping | implemented |
| M3 — Score following | Note matching, tempo estimate, online alignment, missed-note detection | implemented |
| M4 - MVP | Practice UI with live highlights, results, saved history, demo mode, offline storage, Android/iOS configuration | implemented |

## 12-week plan mapping

| Step | Week | Delivered in |
| --- | --- | --- |
| Project foundation | 1 | `chore: scaffold repository`, `feat(app): scaffold` |
| Audio capture | 2 | `packages/audio_capture` |
| Pitch detection | 3–4 | `packages/audio_dsp`, `packages/pitch_detection` |
| Score parser | 5 | `packages/music_score` |
| Score renderer | 6 | `app/lib/features/score_view` |
| Score following | 7–8 | `packages/score_following` |
| Practice UI | 9 | `app/lib/features/practice` |
| Practice results | 10 | `app/lib/features/results`, Drift |
| Cross-platform QA | 11 | platform configuration, device checklist |
| MVP release | 12 | release build, docs |

## MVP completion checklist

- [x] Import MusicXML and MXL, correct notes / beats / voices / octave
- [x] Render the score with note positions
- [x] Instrument selection with per-instrument profiles
- [x] Continuous PCM streaming on Android and iOS (via `record`)
- [x] Single-note and polyphonic pitch detection within the supported range
- [x] Onset / note-on detection
- [x] Score following across tempo changes
- [x] Wrong-note and missed-note detection
- [x] Auto-scroll to the current position
- [x] Practice history persisted and reviewable
- [x] Fully offline operation
- [x] Android and iOS project configuration

## Delivered artefacts

| Area | Location |
| --- | --- |
| Parsers and domain model | `packages/music_score` |
| Audio capture and DSP | `packages/audio_capture`, `packages/audio_dsp` |
| Pitch detection and tracking | `packages/pitch_detection` |
| Score following | `packages/score_following` |
| Practice statistics | `packages/practice_evaluator` |
| Import, library and storage | `app/lib/src/features/library`, `app/lib/src/data` |
| Staff rendering | `app/lib/src/features/score_view` |
| Live practice and demo mode | `app/lib/src/features/practice` |
| Results and history | `app/lib/src/features/results`, `app/lib/src/features/history` |

## Next iterations

1. Verovio/SVG rendering backend behind `ScoreRenderer` for full engraving fidelity
   (needs an SVG element bounding-box mapper for exact highlight overlays).
2. On-device polyphonic model (Basic Pitch / custom) behind `PitchDetectionEngine`,
   benchmarked against the current DSP baseline on the `test_data` corpus.
3. Native C++ DSP core shared by Android (Oboe) and iOS (AVAudioEngine) for lower latency.
4. Repeat / volta unrolling, pickup measures, and multi-part selection.
5. Calibration wizard for microphone placement and ambient noise.
6. Optional practice recording for offline re-analysis.
