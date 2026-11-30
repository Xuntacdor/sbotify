/// Fixed-capacity circular buffer for streaming audio.
library;

import 'dart:typed_data';

/// A ring buffer of float samples.
///
/// Writes overwrite the oldest data once full, which keeps memory bounded even
/// if the analysis loop falls behind. Reads always return the most recent
/// samples in chronological order.
class AudioRingBuffer {
  AudioRingBuffer(this.capacity)
    : assert(capacity > 0, 'capacity must be positive'),
      _data = Float32List(capacity);

  final int capacity;
  final Float32List _data;
  int _writeIndex = 0;
  int _length = 0;

  /// Number of valid samples currently stored.
  int get length => _length;

  bool get isEmpty => _length == 0;

  bool get isFull => _length == capacity;

  /// Writes [samples], overwriting the oldest data if needed.
  void write(Float32List samples) {
    if (samples.isEmpty) return;
    if (samples.length >= capacity) {
      final start = samples.length - capacity;
      for (var i = 0; i < capacity; i++) {
        _data[i] = samples[start + i];
      }
      _writeIndex = 0;
      _length = capacity;
      return;
    }
    for (final sample in samples) {
      _data[_writeIndex] = sample;
      _writeIndex = (_writeIndex + 1) % capacity;
    }
    _length = (_length + samples.length).clamp(0, capacity);
  }

  /// Returns the newest [count] samples, zero-padded at the front when fewer
  /// samples are available.
  Float32List latest(int count) {
    if (count <= 0) return Float32List(0);
    final result = Float32List(count);
    final available = _length < count ? _length : count;
    final start = _length - available;
    for (var i = 0; i < available; i++) {
      result[count - available + i] = _at(start + i);
    }
    return result;
  }

  /// Returns all stored samples in chronological order.
  Float32List toList() => latest(_length);

  void clear() {
    _writeIndex = 0;
    _length = 0;
  }

  double _at(int logicalIndex) {
    final start = (_writeIndex - _length + capacity) % capacity;
    return _data[(start + logicalIndex) % capacity];
  }
}
