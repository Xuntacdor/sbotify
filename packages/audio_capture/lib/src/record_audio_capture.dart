/// Microphone capture backed by the `record` plugin.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';
import 'package:record/record.dart';

import 'audio_capture.dart';

/// Raised when microphone capture cannot start.
class AudioCaptureException implements Exception {
  const AudioCaptureException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() =>
      'AudioCaptureException: $message${cause == null ? '' : ' ($cause)'}';
}

/// Streams 16-bit PCM from the device microphone as [PcmAudioFrame]s.
///
/// The capture timestamps are relative to the start of the take, computed from
/// the cumulative sample count rather than wall-clock time. This keeps the
/// audio timeline free of scheduling jitter.
class RecordAudioCapture implements AudioCapture {
  RecordAudioCapture({
    this.sampleRate = 44100,
    this.numChannels = 1,
    AudioRecorder? recorder,
  }) : _recorder = recorder ?? AudioRecorder();

  final int sampleRate;
  final int numChannels;
  final AudioRecorder _recorder;

  final StreamController<AudioCaptureState> _states =
      StreamController<AudioCaptureState>.broadcast();
  AudioCaptureState _state = const AudioCaptureState.idle();

  StreamController<PcmAudioFrame>? _frames;
  StreamSubscription<Uint8List>? _subscription;
  bool _initialized = false;
  bool _disposed = false;
  bool _stopRequested = false;
  int _sampleIndex = 0;
  int _sequence = 0;

  @override
  Stream<AudioCaptureState> get state => _states.stream;

  @override
  AudioCaptureState get currentState => _state;

  @override
  Future<void> initialize() async {
    if (_disposed) throw StateError('capture has been disposed');
    if (_initialized) return;
    _setState(const AudioCaptureState(status: AudioCaptureStatus.starting));
    final granted = await _recorder.hasPermission();
    if (!granted) {
      const error = AudioCaptureException('microphone permission denied');
      _setState(
        const AudioCaptureState(
          status: AudioCaptureStatus.error,
          message: 'microphone permission denied',
        ).copyWith(error: error),
      );
      throw error;
    }
    _initialized = true;
    _setState(const AudioCaptureState(status: AudioCaptureStatus.idle));
  }

  @override
  Future<Stream<PcmAudioFrame>> start() async {
    if (_disposed) throw StateError('capture has been disposed');
    if (_frames != null) throw StateError('capture is already running');
    if (!_initialized) await initialize();

    _stopRequested = false;
    _sampleIndex = 0;
    _sequence = 0;
    final controller = StreamController<PcmAudioFrame>();
    _frames = controller;

    try {
      final raw = await _recorder.startStream(
        RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: sampleRate,
          numChannels: numChannels,
          bitRate: sampleRate * numChannels * 16,
          streamBufferSize: 2048,
        ),
      );
      _subscription = raw.listen(
        _onBytes,
        onError: _onStreamError,
        onDone: _onStreamDone,
        cancelOnError: false,
      );
      _setState(
        const AudioCaptureState(
          status: AudioCaptureStatus.capturing,
          message: 'microphone',
        ),
      );
      return controller.stream;
    } on Object catch (error) {
      _frames = null;
      _setState(
        AudioCaptureState(
          status: AudioCaptureStatus.error,
          message: 'could not start microphone',
          error: error,
        ),
      );
      await controller.close();
      if (error is AudioCaptureException) rethrow;
      throw AudioCaptureException('could not start microphone', error);
    }
  }

  void _onBytes(Uint8List bytes) {
    if (_stopRequested || _disposed) return;
    final samples = pcm16ToFloat32(bytes, channels: numChannels);
    if (samples.isEmpty) return;
    final timestampUs = (_sampleIndex * 1000000 / sampleRate).round();
    _sampleIndex += samples.length;
    _frames?.add(
      PcmAudioFrame(
        samples: samples,
        sampleRate: sampleRate,
        timestampUs: timestampUs,
        sequence: _sequence++,
      ),
    );
  }

  void _onStreamError(Object error, StackTrace stackTrace) {
    _setState(
      AudioCaptureState(
        status: AudioCaptureStatus.error,
        message: 'microphone stream failed',
        error: error,
      ),
    );
  }

  void _onStreamDone() {
    unawaited(_finishStream());
  }

  Future<void> _finishStream() async {
    final frames = _frames;
    _frames = null;
    if (!_disposed && !_stopRequested) {
      _setState(const AudioCaptureState(status: AudioCaptureStatus.stopped));
    }
    if (frames != null && !frames.isClosed) await frames.close();
  }

  @override
  Future<void> stop() async {
    if (_disposed) return;
    _stopRequested = true;
    try {
      await _recorder.stop();
    } on Object catch (error) {
      _setState(
        AudioCaptureState(
          status: AudioCaptureStatus.error,
          message: 'could not stop microphone',
          error: error,
        ),
      );
    }
    await _subscription?.cancel();
    _subscription = null;
    await _finishStream();
    _setState(const AudioCaptureState(status: AudioCaptureStatus.stopped));
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    await stop();
    _disposed = true;
    await _recorder.dispose();
    await _states.close();
    _state = const AudioCaptureState(status: AudioCaptureStatus.disposed);
  }

  void _setState(AudioCaptureState state) {
    _state = state;
    if (!_states.isClosed) _states.add(state);
  }
}
