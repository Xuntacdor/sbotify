/// Replays a decoded WAV file as timestamped PCM frames.
library;

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';

import 'audio_capture.dart';
import 'wav_decoder.dart';

/// Emits a [WavData] buffer in fixed-size chunks.
///
/// With [realtime] enabled the chunks are paced by their duration, which makes
/// the replay behave like a live microphone. Without it the stream runs as fast
/// as the event loop allows, which is useful for offline regression tests.
class WavFileAudioCapture implements AudioCapture {
  WavFileAudioCapture.fromData(
    this.wav, {
    this.chunkSize = 2048,
    this.realtime = false,
  }) : assert(chunkSize > 0);

  factory WavFileAudioCapture.fromBytes(
    Uint8List bytes, {
    int chunkSize = 2048,
    bool realtime = false,
  }) {
    return WavFileAudioCapture.fromData(
      WavDecoder.decode(bytes),
      chunkSize: chunkSize,
      realtime: realtime,
    );
  }

  static Future<WavFileAudioCapture> fromFile(
    File file, {
    int chunkSize = 2048,
    bool realtime = false,
  }) async {
    final bytes = await file.readAsBytes();
    return WavFileAudioCapture.fromBytes(
      bytes,
      chunkSize: chunkSize,
      realtime: realtime,
    );
  }

  final WavData wav;
  final int chunkSize;
  final bool realtime;

  final StreamController<AudioCaptureState> _states =
      StreamController<AudioCaptureState>.broadcast();
  AudioCaptureState _state = const AudioCaptureState.idle();

  StreamController<PcmAudioFrame>? _frames;
  bool _stopRequested = false;
  bool _disposed = false;

  @override
  Stream<AudioCaptureState> get state => _states.stream;

  @override
  AudioCaptureState get currentState => _state;

  @override
  Future<void> initialize() async {
    if (_disposed) throw StateError('capture has been disposed');
  }

  @override
  Future<Stream<PcmAudioFrame>> start() async {
    if (_disposed) throw StateError('capture has been disposed');
    if (_frames != null) throw StateError('capture is already running');

    _stopRequested = false;
    final controller = StreamController<PcmAudioFrame>();
    _frames = controller;
    _setState(
      const AudioCaptureState(
        status: AudioCaptureStatus.capturing,
        message: 'replaying WAV',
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
      var sequence = 0;
      final samples = wav.samples;
      final chunkUs = (chunkSize * 1000000 / wav.sampleRate).round();
      for (var start = 0; start < samples.length; start += chunkSize) {
        if (_stopRequested || _disposed) break;
        final end = math.min(start + chunkSize, samples.length);
        final timestampUs = (start * 1000000 / wav.sampleRate).round();
        controller.add(
          PcmAudioFrame(
            samples: Float32List.fromList(samples.sublist(start, end)),
            sampleRate: wav.sampleRate,
            timestampUs: timestampUs,
            sequence: sequence++,
          ),
        );
        if (realtime) {
          await Future<void>.delayed(Duration(microseconds: chunkUs));
        } else {
          await Future<void>.delayed(Duration.zero);
        }
      }
    } finally {
      _frames = null;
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
    _frames = null;
    await _states.close();
  }

  void _setState(AudioCaptureState state) {
    _state = state;
    if (!_states.isClosed) _states.add(state);
  }
}
