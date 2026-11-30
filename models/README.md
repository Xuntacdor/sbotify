# Models

Pitch-detection model artefacts live here and are **not** committed (large binaries).

```
models/pitch_detection/
  README.md
  basic_pitch.onnx            # downloaded manually, see README
  manifest.json               # name, version, input/output shapes, sample rate
```

The app does not depend on an ML runtime yet. `PitchDetectionEngine` is the replacement
seam: a Basic Pitch / ONNX / TFLite engine can be added without changes to the score
follower. Benchmark on real devices before adopting one — see `docs/roadmap.md`.
