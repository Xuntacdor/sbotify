/// YIN fundamental-frequency estimation (de Cheveigné & Kawahara, 2002).
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'pcm_audio_frame.dart';

/// Result of a YIN analysis.
class YinEstimate {
  const YinEstimate({
    required this.frequency,
    required this.confidence,
    required this.rms,
    required this.periodSamples,
  });

  /// Estimated fundamental frequency in Hz.
  final double frequency;

  /// 1 − CMNDF at the chosen period, so 1.0 is a perfectly periodic signal.
  final double confidence;

  /// Root-mean-square level of the analysed window.
  final double rms;

  /// Fractional period in samples (sample rate / frequency).
  final double periodSamples;

  @override
  String toString() =>
      'YinEstimate(${frequency.toStringAsFixed(2)}Hz, '
      'confidence ${confidence.toStringAsFixed(2)})';
}

/// Estimates the fundamental frequency of [samples].
///
/// Returns `null` when the signal is silent, too short, or not periodic enough
/// to pass [threshold]. The algorithm uses the cumulative mean normalized
/// difference function and parabolic interpolation of the chosen period.
YinEstimate? yinPitch(
  Float32List samples, {
  required int sampleRate,
  double threshold = 0.15,
  double minFrequency = 50,
  double maxFrequency = 2000,
  double silenceRms = 0.003,
}) {
  if (samples.length < 16 || sampleRate <= 0) return null;
  final rms = rootMeanSquare(samples);
  if (rms < silenceRms) return null;

  final tauMin = math.max(2, (sampleRate / maxFrequency).floor());
  final tauMax = math.min(
    samples.length ~/ 2,
    (sampleRate / minFrequency).ceil(),
  );
  if (tauMax <= tauMin + 2) return null;

  final window = samples.length - tauMax;
  if (window < tauMax) return null;

  final difference = Float64List(tauMax + 1);
  for (var tau = 1; tau <= tauMax; tau++) {
    var sum = 0.0;
    for (var j = 0; j < window; j++) {
      final delta = samples[j] - samples[j + tau];
      sum += delta * delta;
    }
    difference[tau] = sum;
  }

  // Cumulative mean normalized difference function.
  final cmndf = Float64List(tauMax + 1);
  cmndf[0] = 1;
  var runningSum = 0.0;
  for (var tau = 1; tau <= tauMax; tau++) {
    runningSum += difference[tau];
    cmndf[tau] = runningSum == 0 ? 1 : difference[tau] * tau / runningSum;
  }

  // First dip below the threshold, then descend to its local minimum.
  var chosen = -1;
  for (var tau = tauMin; tau <= tauMax; tau++) {
    if (cmndf[tau] < threshold) {
      chosen = tau;
      while (chosen + 1 <= tauMax && cmndf[chosen + 1] < cmndf[chosen]) {
        chosen++;
      }
      break;
    }
  }
  if (chosen < 0) {
    // No dip below the threshold: take the global minimum if it is plausible.
    var best = tauMin;
    for (var tau = tauMin; tau <= tauMax; tau++) {
      if (cmndf[tau] < cmndf[best]) best = tau;
    }
    if (cmndf[best] < 0.35) {
      chosen = best;
    } else {
      return null;
    }
  }

  final refinedPeriod = _parabolicMinimum(cmndf, chosen);
  final frequency = sampleRate / refinedPeriod;
  if (frequency < minFrequency || frequency > maxFrequency) return null;

  final confidence = (1 - cmndf[chosen]).clamp(0.0, 1.0);
  return YinEstimate(
    frequency: frequency,
    confidence: confidence,
    rms: rms,
    periodSamples: refinedPeriod,
  );
}

double _parabolicMinimum(Float64List values, int index) {
  if (index <= 0 || index >= values.length - 1) return index.toDouble();
  final previous = values[index - 1];
  final current = values[index];
  final next = values[index + 1];
  final denominator = previous - 2 * current + next;
  if (denominator.abs() < 1e-12) return index.toDouble();
  final shift = (0.5 * (previous - next) / denominator).clamp(-0.5, 0.5);
  return index + shift;
}
