/// Deterministic capture source for tests and simulator demos.
library;

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';

import 'audio_capture.dart';

/// Replays a fixed list of frames, optionally with a delay between them.
class FakeAudioCapture implements AudioCapture {
  FakeAudioCapture({
    List<PcmAudioFrame> frames = const <PcmAudioFrame>[],
    this.frameDelay = Duration.zero,
  }) : _frames = List<PcmAudioFrame>.of(frames);

  /// Builds frames from a mono sample buffer.
  factory FakeAudioCapture.fromSamples(
    Float32List samples, {
    int sampleRate = 44100,
    int chunkSize = 1024,
    int startTimestampUs = 0,
    Duration frameDelay = Duration.zero,
  }) {
    final frames = <PcmAudioFrame>[];
    var sequence = 0;
    for (var start = 0; start < samples.length; start += chunkSize) {
      final end = math.min(start + chunkSize, samples.length);
      frames.add(
        PcmAudioFrame(
          samples: Float32List.fromList(samples.sublist(start, end)),
          sampleRate: sampleRate,
          timestampUs:
              startTimestampUs + (start * 1000000 / sampleRate).round(),
          sequence: sequence++,
        ),
      );
    }
    return FakeAudioCapture(frames: frames, frameDelay: frameDelay);
  }

  /// Generates a sine tone of [durationSeconds], for demos without a device.
  factory FakeAudioCapture.tone({
    double frequency = 440,
    double durationSeconds = 2,
    int sampleRate = 44100,
    int chunkSize = 1024,
    double amplitude = 0.3,
    Duration frameDelay = Duration.zero,
  }) {
    final count = (durationSeconds * sampleRate).round();
    final samples = Float32List(count);
    for (var i = 0; i < count; i++) {
      samples[i] =
          amplitude * math.sin(2 * math.pi * frequency * i / sampleRate);
    }
    return FakeAudioCapture.fromSamples(
      samples,
      sampleRate: sampleRate,
      chunkSize: chunkSize,
      frameDelay: frameDelay,
    );
  }

  /// Generates [durationSeconds] of silence.
  factory FakeAudioCapture.silence({
    double durationSeconds = 1,
    int sampleRate = 44100,
    int chunkSize = 1024,
  }) {
    return FakeAudioCapture.fromSamples(
      Float32List((durationSeconds * sampleRate).round()),
      sampleRate: sampleRate,
      chunkSize: chunkSize,
    );
  }

  final List<PcmAudioFrame> _frames;
  final Duration frameDelay;

  final StreamController<AudioCaptureState> _states =
      StreamController<AudioCaptureState>.broadcast();
  AudioCaptureState _state = const AudioCaptureState.idle();

  StreamController<PcmAudioFrame>? _active;
  bool _stopRequested = false;
  bool _disposed = false;

  @override
  Stream<AudioCaptureState> get state => _states.stream;

  @override
  AudioCaptureState get currentState => _state;

  List<PcmAudioFrame> get frames => List<PcmAudioFrame>.unmodifiable(_frames);

  @override
  Future<void> initialize() async {
    if (_disposed) throw StateError('capture has been disposed');
  }

  @override
  Future<Stream<PcmAudioFrame>> start() async {
    if (_disposed) throw StateError('capture has been disposed');
    if (_active != null) throw StateError('capture is already running');

    _stopRequested = false;
    final controller = StreamController<PcmAudioFrame>();
    _active = controller;
    _setState(
      const AudioCaptureState(
        status: AudioCaptureStatus.capturing,
        message: 'fake capture',
      ),
    );
    controller.onListen = () {
      unawaited(_emit(controller));
    };
    controller.onCancel = () {
      _stopRequested = true;
    };
    return controller.stream;
  }

  Future<void> _emit(StreamController<PcmAudioFrame> controller) async {
    try {
      for (final frame in _frames) {
        if (_stopRequested || _disposed) break;
        controller.add(frame);
        if (frameDelay > Duration.zero) {
          await Future<void>.delayed(frameDelay);
        } else {
          await Future<void>.delayed(Duration.zero);
        }
      }
    } finally {
      _active = null;
      if (!_disposed) {
        _setState(const AudioCaptureState(status: AudioCaptureStatus.stopped));
      }
      if (!controller.isClosed) await controller.close();
    }
  }

  @override
  Future<void> stop() async {
    _stopRequested = true;
    if (!_disposed) {
      _setState(const AudioCaptureState(status: AudioCaptureStatus.stopped));
    }
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _stopRequested = true;
    _active = null;
    await _states.close();
  }

  void _setState(AudioCaptureState state) {
    _state = state;
    if (!_states.isClosed) _states.add(state);
  }
}
