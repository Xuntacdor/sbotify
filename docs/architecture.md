# Architecture

Sbotify is built with **Clean Architecture**, **feature-based packaging** and an
**event-driven audio pipeline**. Audio frames never travel directly to the UI: the audio
worker turns frames into note events, the follower turns note events into alignment
results, and only those results reach Riverpod/Flutter.

```
┌──────────────────────────────────────────────────────────────────────────┐
│ Presentation (Flutter)                                                   │
│  Library · Import · Practice · Results · History                         │
├──────────────────────────────────────────────────────────────────────────┤
│ Application state (Riverpod + local ValueNotifier)                       │
│  selectedInstrument · library/history · practice take state              │
├──────────────────────────────────────────────────────────────────────────┤
│ Domain engines                                                           │
│  ScoreFollowingEngine ── PracticeEvaluator ── ScoreTimeline              │
├──────────────────────────────────────────────────────────────────────────┤
│ Audio pipeline                                                           │
│  AudioCapture → PcmAudioFrame → PitchDetectionEngine → NoteEventTracker  │
├──────────────────────────────────────────────────────────────────────────┤
│ Infrastructure                                                           │
│  MusicXML/MIDI parsers · Drift/SQLite · File storage · Staff renderer    │
└──────────────────────────────────────────────────────────────────────────┘
```

## Module boundaries

| Package | Responsibility | Depends on |
| --- | --- | --- |
| `audio_dsp` | DSP primitives: frames, ring buffer, FFT/STFT, windows, resampling, YIN core, pitch math | `fftea` |
| `audio_capture` | Microphone PCM16 streaming, WAV replay, fake capture for tests | `record`, `audio_dsp` |
| `pitch_detection` | `InstrumentProfile`, YIN and polyphonic engines, note ON/OFF tracking | `audio_dsp`, `music_score` |
| `music_score` | Score domain model, MusicXML parser, MIDI parser, note grouping | `archive` |
| `score_following` | Online alignment (beam search + tempo estimation), note matching, evaluation | `music_score`, `pitch_detection` |
| `app` | UI, Riverpod state, Drift persistence, import, staff rendering | all packages |

The dependency direction is strictly one-way. `score_following` knows nothing about
Flutter; `pitch_detection` knows nothing about the score follower. Both are pure Dart and
unit-testable without a device.

## Data flow

### Import

```
file_picker → MusicScoreImporter → MusicXmlScoreParser | MidiScoreParser
           → MusicScore (domain) → Drift (metadata) + app documents dir (raw file)
```

Raw score files are never stored in SQLite. Only metadata, parsed notes and the file path
are persisted.

### Live practice

```
Microphone (PCM16, 44.1/48 kHz, mono)
        │  ~20 ms chunks
        ▼
PcmAudioFrame (Float32, timestamped, sequenced)
        ▼
PitchDetectionEngine ──► PitchCandidate[] (midi, confidence, amplitude)
        ▼
NoteEventTracker (hysteresis, debounce) ──► NoteOn / NoteOff events
        ▼
ScoreFollowingEngine (match, estimate tempo, move position)
        ▼
AlignmentResult[] + FollowingSnapshot
        ▼
PracticeSessionEngine (local ValueNotifier) ──► highlight + auto-scroll
```

Only semantically meaningful events cross the boundary to the UI: note matched, note
incorrect, note missed, position changed, measure changed, practice completed. Microphone
level is published at a much lower rate (≈10 Hz) for the input meter. The practice engine
is a local `ValueNotifier` because a take is ephemeral; Riverpod owns the database, score
and instrument dependencies.

### Audio thread isolation

`RecordAudioCapture` streams on the platform thread and immediately converts PCM16 to
`Float32List`. Analysis is driven by a single-flight async loop (`_processing` guard) so a
slow frame is skipped rather than queued, preventing unbounded latency growth. The
follower is fed by note events, which are at most a few per second, so alignment never
runs at frame rate.

### Demo mode

`ScoreDemoAudioCapture` implements the same `AudioCapture` interface and synthesises each
score step as a sine-tone chord paced at the written tempo. The rest of the pipeline —
detection, note tracking, following and evaluation — is unchanged, so the demo exercises
the real code path on a simulator or desktop without a microphone.

## Key decisions

### Tempo-independent following

The follower keeps one canonical position plus a tempo estimate (ms per beat). Each step
(a note or chord) has an expected onset derived from the last matched onset and the
current tempo estimate, so playing faster or slower than the written tempo does not lose
the position. A small forward search lets the player skip a note or jump into the next
phrase, and the tempo estimate is an exponential moving average of observed inter-onset
intervals. This handles repeated notes/sections and stopping mid-piece without hard-coding
BPM.

### Delayed missed-note decision

A missed note is never declared the instant a different note is heard. Each expected step
gets a deadline derived from the current tempo estimate plus a tolerance window; only when
the deadline passes without a match is the step marked `missed`. This avoids penalising a
player who is merely late.

### Instrument-specific recognition

Each instrument has an `InstrumentProfile` with MIDI range, polyphony, confidence
threshold, preferred sample rate and transposition. A profile factory selects the
detection strategy: YIN for monophonic instruments, harmonic-aware multi-pitch detection
for piano/guitar. The engine interface keeps Basic Pitch / ONNX / TFLite replaceable
without touching the follower.

### MusicXML timing

`music_xml` was evaluated but stores note positions in seconds, which cannot be
converted back to absolute beats once the tempo changes mid-piece. The parser therefore
walks the partwise timeline directly with an explicit `divisions` cursor, applies
`backup`/`forward`, and stores absolute quarter-note onsets. Tempo changes only affect
playback duration, never alignment positions.

### Sheet rendering

The MVP ships a deterministic Flutter staff renderer with a stable
`ScoreNote.id → layout box` mapping, which makes highlighting and auto-scroll exact and
testable on every platform. The `ScoreRenderer` abstraction keeps a Verovio/SVG backend
replaceable; see `docs/roadmap.md` for the migration path. (Verovio is still the target for
full engraving fidelity; the MVP renderer covers the notation used by the supported test
scores.)

### Storage

Drift/SQLite with a versioned schema. Tables: `scores`, `score_parts`, `score_notes`,
`instruments`, `practice_sessions`, `practice_events`. Raw audio is not persisted by
default. Score files live in the application documents directory. Practice sessions are
written with their per-note events; the History tab streams the sessions and can delete a
session without touching its score.

## Threading and performance budget

Target end-to-end latency ≤ 200 ms (capture window 70 ms, DSP 25 ms, inference 65 ms,
matching 20 ms, UI 20 ms). The audio loop measures every stage and exposes the latest
timings in the debug overlay so regressions are visible on device.
