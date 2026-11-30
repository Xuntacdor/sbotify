import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';
import 'package:test/test.dart';

import 'test_support.dart';

void main() {
  group('WindowFunction', () {
    test('Hann tapers to zero at both ends and peaks in the middle', () {
      final window = WindowFunction.hann.coefficients(8);
      expect(window.first, closeTo(0, 1e-12));
      expect(window.last, closeTo(0, 1e-12));
      expect(window[3], closeTo(1, 0.1));
      expect(window[4], closeTo(1, 0.1));
    });

    test('is symmetric', () {
      for (final function in WindowFunction.values) {
        final window = function.coefficients(65);
        for (var i = 0; i < 65; i++) {
          expect(window[i], closeTo(window[64 - i], 1e-12));
        }
      }
    });

    test('rectangular window is all ones', () {
      expect(
        WindowFunction.rectangular.coefficients(4),
        orderedEquals(<double>[1, 1, 1, 1]),
      );
    });

    test('caches coefficients', () {
      expect(
        identical(
          WindowFunction.hamming.coefficients(32),
          WindowFunction.hamming.coefficients(32),
        ),
        isTrue,
      );
    });

    test('applies without mutating the input', () {
      final input = Float32List.fromList(<double>[1, 1, 1, 1]);
      final result = WindowFunction.hann.apply(input);
      expect(input, orderedEquals(<double>[1, 1, 1, 1]));
      expect(result.first, closeTo(0, 1e-12));
    });
  });

  group('AudioRingBuffer', () {
    test('returns samples in chronological order', () {
      final buffer = AudioRingBuffer(4);
      buffer.write(Float32List.fromList(<double>[1, 2]));
      expect(buffer.toList(), orderedEquals(<double>[1, 2]));
      expect(buffer.length, 2);
      expect(buffer.isFull, isFalse);
    });

    test('overwrites the oldest samples when full', () {
      final buffer = AudioRingBuffer(4);
      buffer.write(Float32List.fromList(<double>[1, 2, 3, 4]));
      buffer.write(Float32List.fromList(<double>[5, 6]));
      expect(buffer.toList(), orderedEquals(<double>[3, 4, 5, 6]));
      expect(buffer.isFull, isTrue);
    });

    test('handles writes larger than capacity', () {
      final buffer = AudioRingBuffer(3);
      buffer.write(Float32List.fromList(<double>[1, 2, 3, 4, 5]));
      expect(buffer.toList(), orderedEquals(<double>[3, 4, 5]));
    });

    test('zero-pads latest() at the front', () {
      final buffer = AudioRingBuffer(8);
      buffer.write(Float32List.fromList(<double>[7, 8]));
      expect(buffer.latest(4), orderedEquals(<double>[0, 0, 7, 8]));
    });

    test('clear empties the buffer', () {
      final buffer = AudioRingBuffer(4);
      buffer.write(Float32List.fromList(<double>[1, 2, 3]));
      buffer.clear();
      expect(buffer.isEmpty, isTrue);
      expect(buffer.latest(2), orderedEquals(<double>[0, 0]));
    });
  });

  group('PCM helpers', () {
    test('converts PCM16 to normalized floats', () {
      final bytes = Uint8List.fromList(<int>[
        0x00, 0x00, // 0
        0xFF, 0x7F, // 32767
        0x00, 0x80, // -32768
      ]);
      final samples = pcm16ToFloat32(bytes);
      expect(samples[0], 0);
      expect(samples[1], closeTo(1, 1e-4));
      expect(samples[2], -1);
    });

    test('down-mixes interleaved stereo', () {
      final samples = Float32List.fromList(<double>[1, 0, 0, 1]);
      expect(downmixToMono(samples, 2), orderedEquals(<double>[0.5, 0.5]));
    });

    test('computes RMS and decibels', () {
      final samples = Float32List.fromList(<double>[0.5, -0.5]);
      expect(rootMeanSquare(samples), closeTo(0.5, 1e-12));
      expect(amplitudeToDb(1), closeTo(0, 1e-9));
      expect(amplitudeToDb(0), -120);
      expect(dbToAmplitude(-6), closeTo(0.501187, 1e-5));
    });

    test('frame duration and end timestamp', () {
      final frame = PcmAudioFrame(
        samples: Float32List(441),
        sampleRate: 44100,
        timestampUs: 1000,
        sequence: 3,
      );
      expect(frame.durationUs, 10000);
      expect(frame.endTimestampUs, 11000);
    });
  });

  group('LinearResampler', () {
    test('preserves a sine when changing rate', () {
      final input = sine(440, 48000, sampleRate: 48000);
      final resampler = LinearResampler(
        fromSampleRate: 48000,
        toSampleRate: 44100,
      );
      final output = resampler.process(input);
      expect(output.length, closeTo(44100, 2));
      final resampled = Float32List.fromList(output);
      // Zero crossings of a 440 Hz sine at 44.1 kHz: 2 per period.
      var crossings = 0;
      for (var i = 1; i < resampled.length; i++) {
        if (resampled[i - 1] <= 0 && resampled[i] > 0) crossings++;
      }
      expect(crossings, closeTo(440, 2));
    });

    test('keeps fractional state across blocks', () {
      final resampler = LinearResampler(
        fromSampleRate: 3,
        toSampleRate: 2,
      );
      final first = resampler.process(
        Float32List.fromList(<double>[0, 1, 2]),
      );
      final second = resampler.process(
        Float32List.fromList(<double>[3, 4, 5]),
      );
      expect(first, orderedEquals(<double>[0, 1.5]));
      expect(second, orderedEquals(<double>[3, 4.5]));
    });

    test('one-shot resample keeps a constant signal constant', () {
      final input = Float32List(1000)..fillRange(0, 1000, 0.25);
      final output = resampleLinear(
        input,
        fromSampleRate: 48000,
        toSampleRate: 16000,
      );
      expect(output.length, 333);
      for (final value in output) {
        expect(value, closeTo(0.25, 1e-6));
      }
    });

    test('FrameRateConverter converts frames and keeps metadata', () {
      final converter = FrameRateConverter(targetSampleRate: 16000);
      final frame = PcmAudioFrame(
        samples: sine(200, 4800, sampleRate: 48000),
        sampleRate: 48000,
        timestampUs: 500,
        sequence: 9,
      );
      final converted = converter.convert(frame);
      expect(converted.sampleRate, 16000);
      expect(converted.timestampUs, 500);
      expect(converted.sequence, 9);
      expect(converted.samples.length, closeTo(1600, 2));
    });
  });
}
