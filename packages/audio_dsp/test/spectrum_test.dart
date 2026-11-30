import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';
import 'package:test/test.dart';

import 'test_support.dart';

void main() {
  group('SpectrumAnalyzer', () {
    final analyzer = SpectrumAnalyzer(fftSize: 8192, hopSize: 2048);

    test('finds the fundamental of a 440 Hz sine', () {
      final frame = analyzer.analyzeSamples(sine(440, 8192));
      final peaks = frame.findPeaks();
      expect(peaks, isNotEmpty);
      expect(peaks.first.frequency, closeTo(440, 2));
      expect(peaks.first.prominence, greaterThan(0.5));
      expect(frame.sampleRate, 44100);
    });

    test('separates the notes of a major third chord', () {
      final a = sine(440, 8192, amplitude: 0.25);
      final b = sine(554.37, 8192, amplitude: 0.25);
      final mixed = Float32List(8192);
      for (var i = 0; i < mixed.length; i++) {
        mixed[i] = a[i] + b[i];
      }
      final peaks = analyzer.analyzeSamples(mixed).findPeaks();
      final frequencies = peaks.map((peak) => peak.frequency).toList();
      expect(frequencies.any((f) => (f - 440).abs() < 3), isTrue);
      expect(frequencies.any((f) => (f - 554.37).abs() < 3), isTrue);
    });

    test('propagates the sample rate into bin width', () {
      final frame = analyzer.analyzeSamples(
        sine(1000, 8192, sampleRate: 48000),
        sampleRate: 48000,
      );
      expect(frame.sampleRate, 48000);
      expect(frame.binWidth, closeTo(48000 / 8192, 1e-9));
      expect(frame.findPeaks().first.frequency, closeTo(1000, 3));
    });

    test('uses the frame sample rate for analyze()', () {
      final input = PcmAudioFrame(
        samples: sine(440, 4096, sampleRate: 48000),
        sampleRate: 48000,
        timestampUs: 0,
        sequence: 0,
      );
      final frames = analyzer.analyze(input);
      expect(frames, isNotEmpty);
      expect(frames.first.sampleRate, 48000);
      expect(frames.first.findPeaks().first.frequency, closeTo(440, 5));
    });

    test('computes band energy and centroid', () {
      final frame = analyzer.analyzeSamples(sine(1000, 8192));
      final low = frame.bandEnergy(100, 500);
      final around = frame.bandEnergy(950, 1050);
      expect(around, greaterThan(low * 10));
      expect(frame.spectralCentroid, closeTo(1000, 60));
    });
  });

  group('Stft', () {
    test('produces one frame per hop and keeps timestamps', () {
      final stft = Stft(fftSize: 1024, hopSize: 256, sampleRate: 48000);
      final frames = <SpectralFrame>[];
      final chunk = sine(440, 256, sampleRate: 48000);
      for (var i = 0; i < 8; i++) {
        frames.addAll(stft.process(chunk, timestampUs: i * 5333));
      }
      expect(frames.length, greaterThanOrEqualTo(1));
      expect(frames.first.sampleRate, 48000);
      expect(frames.first.sequence, 0);
      expect(frames.last.timestampUs, greaterThan(frames.first.timestampUs));
      expect(stft.bufferedSampleCount, lessThan(1024));
    });
  });

  group('suppressHarmonics', () {
    test('drops a fifth that is a third harmonic', () {
      final peaks = <SpectralPeak>[
        const SpectralPeak(
          frequency: 220,
          magnitude: 1,
          bin: 10,
          prominence: 1,
        ),
        const SpectralPeak(
          frequency: 660,
          magnitude: 0.6,
          bin: 30,
          prominence: 0.6,
        ),
        const SpectralPeak(
          frequency: 550,
          magnitude: 0.5,
          bin: 25,
          prominence: 0.5,
        ),
      ];
      final kept = suppressHarmonics(peaks);
      expect(kept.map((peak) => peak.frequency), containsAll(<double>[220, 550]));
      expect(kept.any((peak) => peak.frequency == 660), isFalse);
    });
  });
}
