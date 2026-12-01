import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audio_capture/audio_capture.dart';
import 'package:audio_dsp/audio_dsp.dart';
import 'package:music_score/music_score.dart';

class _DemoTone {
  const _DemoTone({
    required this.frequency,
    required this.startSeconds,
    required this.endSeconds,
  });

  final double frequency;
  final double startSeconds;
  final double endSeconds;
}

/// Synthesises the score as a real-time audio stream for the demo mode.
///
/// Each score step becomes a chord of sine tones; the stream paces itself at
/// the requested [speed] so the follower and the UI behave like a live take.
class ScoreDemoAudioCapture implements AudioCapture {
  ScoreDemoAudioCapture({
    required this.score,
    this.partId,
    this.sampleRate = 44100,
    this.chunkSize = 1024,
    this.speed = 1.0,
    this.amplitude = 0.28,
  }) : _tones = _buildTones(score, partId, sampleRate);

  final MusicScore score;
  final String? partId;
  final int sampleRate;
  final int chunkSize;
  final double speed;
  final double amplitude;

  final List<_DemoTone> _tones;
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

  @override
  Future<void> initialize() async {
    if (_disposed) throw StateError('demo capture has been disposed');
  }

  @override
  Future<Stream<PcmAudioFrame>> start() async {
    if (_disposed) throw StateError('demo capture has been disposed');
    if (_active != null) throw StateError('demo capture is already running');

    _stopRequested = false;
    final controller = StreamController<PcmAudioFrame>();
    _active = controller;
    _setState(
      const AudioCaptureState(
        status: AudioCaptureStatus.capturing,
        message: 'demo score',
      ),
    );
    controller.onListen = () => unawaited(_run(controller));
    controller.onCancel = () => _stopRequested = true;
    return controller.stream;
  }

  Future<void> _run(StreamController<PcmAudioFrame> controller) async {
    final totalSamples = _totalSamples;
    var sampleIndex = 0;
    var sequence = 0;
    try {
      while (!_stopRequested && !_disposed && sampleIndex < totalSamples) {
        final count = math.min(chunkSize, totalSamples - sampleIndex);
        final samples = _render(sampleIndex, count);
        controller.add(
          PcmAudioFrame(
            samples: samples,
            sampleRate: sampleRate,
            timestampUs: (sampleIndex * 1000000 / sampleRate).round(),
            sequence: sequence++,
          ),
        );
        sampleIndex += count;
        final delayUs = (count * 1000000 / sampleRate / speed).round();
        if (delayUs > 0) {
          await Future<void>.delayed(Duration(microseconds: delayUs));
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

  Float32List _render(int startSample, int count) {
    final samples = Float32List(count);
    final active = <_DemoTone>[];
    final startSeconds = startSample / sampleRate;
    final endSeconds = (startSample + count) / sampleRate;
    for (final tone in _tones) {
      if (tone.endSeconds <= startSeconds) continue;
      if (tone.startSeconds >= endSeconds) break;
      active.add(tone);
    }
    if (active.isEmpty) return samples;

    final gain = amplitude / math.sqrt(active.length);
    for (var i = 0; i < count; i++) {
      final t = (startSample + i) / sampleRate;
      var value = 0.0;
      for (final tone in active) {
        if (t < tone.startSeconds || t >= tone.endSeconds) continue;
        final attack = ((t - tone.startSeconds) / 0.01).clamp(0.0, 1.0);
        final release = ((tone.endSeconds - t) / 0.06).clamp(0.0, 1.0);
        value += math.sin(2 * math.pi * tone.frequency * t) * attack * release;
      }
      samples[i] = value * gain;
    }
    return samples;
  }

  int get _totalSamples {
    if (_tones.isEmpty) return sampleRate;
    final end = _tones.map((tone) => tone.endSeconds).reduce(math.max);
    return ((end + 0.3) * sampleRate).round();
  }

  static List<_DemoTone> _buildTones(
    MusicScore score,
    String? partId,
    int sampleRate,
  ) {
    final steps = partId == null ? score.steps : score.stepsForPart(partId);
    final secondsPerBeat = 60 / score.tempo;
    final tones = <_DemoTone>[];
    for (final step in steps) {
      final start = step.startBeat * secondsPerBeat + 0.015;
      final end = (step.startBeat + step.durationBeats) * secondsPerBeat - 0.04;
      if (end <= start) continue;
      for (final note in step.notes) {
        final midi = note.midi;
        if (midi == null) continue;
        tones.add(
          _DemoTone(
            frequency: midiToFrequency(midi),
            startSeconds: start,
            endSeconds: end,
          ),
        );
      }
    }
    tones.sort((a, b) => a.startSeconds.compareTo(b.startSeconds));
    return tones;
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
