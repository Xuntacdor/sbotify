/// Streaming linear resampling.
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'pcm_audio_frame.dart';

/// Resamples a stream of mono float samples with linear interpolation.
///
/// Fractional read position is preserved across [process] calls, so consecutive
/// blocks join without clicks. One input sample of lookahead is retained, which
/// costs a single sample of latency.
class LinearResampler {
  LinearResampler({required this.fromSampleRate, required this.toSampleRate})
    : assert(fromSampleRate > 0),
      assert(toSampleRate > 0),
      _step = fromSampleRate / toSampleRate;

  final int fromSampleRate;
  final int toSampleRate;
  final double _step;

  final List<double> _buffer = <double>[];
  double _position = 0;

  /// Appends [input] and returns the output samples that are now available.
  Float32List process(Float32List input) {
    if (input.isEmpty) return Float32List(0);
    _buffer.addAll(input);
    final output = <double>[];
    while (_position + 1 < _buffer.length) {
      final index = _position.floor();
      final fraction = _position - index;
      final first = _buffer[index];
      final second = _buffer[index + 1];
      output.add(first + (second - first) * fraction);
      _position += _step;
    }
    final consumed = _position.floor();
    if (consumed > 0) {
      _buffer.removeRange(0, math.min(consumed, _buffer.length));
      _position -= consumed;
    }
    return Float32List.fromList(output);
  }

  /// Flushes the remaining lookahead sample.
  Float32List flush() {
    if (_buffer.isEmpty) return Float32List(0);
    final index = _position.floor().clamp(0, _buffer.length - 1);
    final value = _buffer[index];
    _buffer.clear();
    _position = 0;
    return Float32List.fromList(<double>[value]);
  }

  void reset() {
    _buffer.clear();
    _position = 0;
  }
}

/// One-shot linear resampling of a complete block.
Float32List resampleLinear(
  Float32List input, {
  required int fromSampleRate,
  required int toSampleRate,
}) {
  if (input.isEmpty || fromSampleRate <= 0 || toSampleRate <= 0) {
    return Float32List(0);
  }
  if (fromSampleRate == toSampleRate) return Float32List.fromList(input);

  final ratio = fromSampleRate / toSampleRate;
  final outputLength = (input.length / ratio).floor();
  final output = Float32List(outputLength);
  for (var i = 0; i < outputLength; i++) {
    final position = i * ratio;
    final index = position.floor();
    final fraction = position - index;
    final first = input[index];
    final second = input[math.min(index + 1, input.length - 1)];
    output[i] = first + (second - first) * fraction;
  }
  return output;
}

/// Stateful converter that resamples complete [PcmAudioFrame]s to a fixed rate.
class FrameRateConverter {
  FrameRateConverter({required this.targetSampleRate})
    : assert(targetSampleRate > 0);

  final int targetSampleRate;
  LinearResampler? _resampler;
  int _sourceSampleRate = 0;

  /// Converts [frame] to [targetSampleRate], preserving its timestamp.
  PcmAudioFrame convert(PcmAudioFrame frame) {
    if (frame.sampleRate == targetSampleRate) return frame;
    if (_resampler == null || _sourceSampleRate != frame.sampleRate) {
      _resampler = LinearResampler(
        fromSampleRate: frame.sampleRate,
        toSampleRate: targetSampleRate,
      );
      _sourceSampleRate = frame.sampleRate;
    }
    return frame.copyWith(
      samples: _resampler!.process(frame.samples),
      sampleRate: targetSampleRate,
      channelCount: 1,
    );
  }

  void reset() {
    _resampler?.reset();
    _resampler = null;
    _sourceSampleRate = 0;
  }
}
