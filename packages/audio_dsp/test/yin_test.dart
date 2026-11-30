import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';
import 'package:test/test.dart';

import 'test_support.dart';

void main() {
  group('yinPitch', () {
    test('detects 440 Hz', () {
      final estimate = yinPitch(sine(440, 2048), sampleRate: 44100);
      expect(estimate, isNotNull);
      expect(estimate!.frequency, closeTo(440, 1));
      expect(estimate.confidence, greaterThan(0.9));
    });

    test('detects middle C (261.63 Hz)', () {
      final estimate = yinPitch(
        sine(261.63, 4096, sampleRate: 48000),
        sampleRate: 48000,
      );
      expect(estimate, isNotNull);
      expect(estimate!.frequency, closeTo(261.63, 0.6));
    });

    test('detects a low guitar E (82.41 Hz)', () {
      final estimate = yinPitch(sine(82.41, 8192), sampleRate: 44100);
      expect(estimate, isNotNull);
      expect(estimate!.frequency, closeTo(82.41, 0.3));
    });

    test('returns null for silence', () {
      expect(
        yinPitch(Float32List(4096), sampleRate: 44100),
        isNull,
      );
    });

    test('rejects white noise', () {
      final random = math.Random(7);
      final noise = Float32List(4096);
      for (var i = 0; i < noise.length; i++) {
        noise[i] = (random.nextDouble() * 2 - 1) * 0.4;
      }
      expect(yinPitch(noise, sampleRate: 44100), isNull);
    });

    test('reports RMS', () {
      final estimate = yinPitch(sine(220, 2048, amplitude: 0.5), sampleRate: 44100);
      expect(estimate!.rms, closeTo(0.5 / math.sqrt2, 0.02));
    });
  });
}
