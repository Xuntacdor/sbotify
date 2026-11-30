import 'dart:math' as math;
import 'dart:typed_data';

/// Generates a mono sine wave for tests.
Float32List sine(
  double frequency,
  int sampleCount, {
  int sampleRate = 44100,
  double amplitude = 0.5,
}) {
  final samples = Float32List(sampleCount);
  for (var i = 0; i < sampleCount; i++) {
    samples[i] =
        amplitude * math.sin(2 * math.pi * frequency * i / sampleRate);
  }
  return samples;
}
