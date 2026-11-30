/// Capture lifecycle shared by every audio source.
library;

import 'package:audio_dsp/audio_dsp.dart';
import 'package:meta/meta.dart';

/// High-level state of an [AudioCapture] implementation.
enum AudioCaptureStatus { idle, starting, capturing, stopped, error, disposed }

/// Immutable snapshot of a capture source.
@immutable
class AudioCaptureState {
  const AudioCaptureState({
    required this.status,
    this.message,
    this.error,
  });

  const AudioCaptureState.idle() : this(status: AudioCaptureStatus.idle);

  final AudioCaptureStatus status;
  final String? message;
  final Object? error;

  bool get isCapturing => status == AudioCaptureStatus.capturing;

  AudioCaptureState copyWith({
    AudioCaptureStatus? status,
    String? message,
    Object? error,
  }) {
    return AudioCaptureState(
      status: status ?? this.status,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }

  @override
  String toString() => 'AudioCaptureState($status${message == null ? '' : ', $message'})';
}

/// Common interface for microphone, WAV replay and fake sources.
abstract interface class AudioCapture {
  /// Prepares the source. Safe to call more than once.
  Future<void> initialize();

  /// Starts capture and returns the frame stream.
  ///
  /// The stream is single-subscription; call [start] again after it ends to
  /// begin a new take.
  Future<Stream<PcmAudioFrame>> start();

  /// Stops capture. The frame stream completes.
  Future<void> stop();

  /// Releases platform resources.
  Future<void> dispose();

  /// State changes, including errors.
  Stream<AudioCaptureState> get state;

  /// Latest known state.
  AudioCaptureState get currentState;
}
