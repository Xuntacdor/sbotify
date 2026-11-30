/// Windowing functions for spectral analysis.
library;

import 'dart:math' as math;
import 'dart:typed_data';

enum WindowFunction {
  rectangular,
  hann,
  hamming,
  blackman;

  /// Returns a cached window of [size] for this function.
  Float64List coefficients(int size) {
    final key = size;
    final cache = _cache.putIfAbsent(this, () => <int, Float64List>{});
    return cache.putIfAbsent(key, () => _build(size));
  }

  /// Applies the window to [samples] without modifying the input.
  Float64List apply(List<double> samples) {
    final window = coefficients(samples.length);
    final result = Float64List(samples.length);
    for (var i = 0; i < samples.length; i++) {
      result[i] = samples[i] * window[i];
    }
    return result;
  }

  Float64List _build(int size) {
    final values = Float64List(size);
    if (size == 1) {
      values[0] = 1;
      return values;
    }
    final denominator = size - 1;
    for (var i = 0; i < size; i++) {
      final x = 2 * math.pi * i / denominator;
      values[i] = switch (this) {
        WindowFunction.rectangular => 1,
        WindowFunction.hann => 0.5 - 0.5 * math.cos(x),
        WindowFunction.hamming => 0.54 - 0.46 * math.cos(x),
        WindowFunction.blackman =>
          0.42 - 0.5 * math.cos(x) + 0.08 * math.cos(2 * x),
      };
    }
    return values;
  }
}

final _cache = <WindowFunction, Map<int, Float64List>>{};
