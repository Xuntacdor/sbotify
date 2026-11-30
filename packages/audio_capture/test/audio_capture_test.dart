import 'dart:typed_data';

import 'package:audio_capture/audio_capture.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List _ascii(String value) => Uint8List.fromList(value.codeUnits);

Uint8List _wav({
  required Uint8List data,
  required int sampleRate,
  int channels = 1,
  int bitsPerSample = 16,
  int format = 1,
}) {
  final bytes = BytesBuilder();
  bytes.add(_ascii('RIFF'));
  final riffSize = ByteData(4)..setUint32(0, 36 + data.length, Endian.little);
  bytes.add(riffSize.buffer.asUint8List());
  bytes.add(_ascii('WAVE'));
  bytes.add(_ascii('fmt '));
  final fmt = ByteData(20);
  fmt.setUint32(0, 16, Endian.little);
  fmt.setUint16(4, format, Endian.little);
  fmt.setUint16(6, channels, Endian.little);
  fmt.setUint32(8, sampleRate, Endian.little);
  fmt.setUint32(
    12,
    sampleRate * channels * (bitsPerSample ~/ 8),
    Endian.little,
  );
  fmt.setUint16(16, channels * (bitsPerSample ~/ 8), Endian.little);
  fmt.setUint16(18, bitsPerSample, Endian.little);
  bytes.add(fmt.buffer.asUint8List());
  bytes.add(_ascii('data'));
  final dataSize = ByteData(4)..setUint32(0, data.length, Endian.little);
  bytes.add(dataSize.buffer.asUint8List());
  bytes.add(data);
  return bytes.toBytes();
}

Uint8List _pcm16(List<int> values, {int channels = 1, int sampleRate = 44100}) {
  final data = ByteData(values.length * 2);
  for (var i = 0; i < values.length; i++) {
    data.setInt16(i * 2, values[i], Endian.little);
  }
  return _wav(
    data: data.buffer.asUint8List(),
    sampleRate: sampleRate,
    channels: channels,
  );
}

void main() {
  group('WavDecoder', () {
    test('decodes 16-bit mono PCM', () {
      final wav = WavDecoder.decode(_pcm16(<int>[0, 16384, -32768, 32767]));
      expect(wav.sampleRate, 44100);
      expect(wav.channels, 1);
      expect(wav.bitsPerSample, 16);
      expect(wav.samples[0], 0);
      expect(wav.samples[1], closeTo(0.5, 1e-4));
      expect(wav.samples[2], -1);
      expect(wav.samples[3], closeTo(1, 1e-4));
    });

    test('down-mixes stereo to mono', () {
      final wav = WavDecoder.decode(
        _pcm16(<int>[32767, 0, 0, 32767], channels: 2),
      );
      expect(wav.channels, 2);
      expect(wav.samples, hasLength(2));
      expect(wav.samples[0], closeTo(0.5, 1e-4));
      expect(wav.samples[1], closeTo(0.5, 1e-4));
    });

    test('decodes 8-bit unsigned PCM', () {
      final data = Uint8List.fromList(<int>[128, 192, 0]);
      final wav = WavDecoder.decode(
        _wav(data: data, sampleRate: 8000, bitsPerSample: 8),
      );
      expect(wav.samples[0], 0);
      expect(wav.samples[1], 0.5);
      expect(wav.samples[2], -1);
    });

    test('decodes 32-bit float PCM', () {
      final data = ByteData(8)
        ..setFloat32(0, 0.25, Endian.little)
        ..setFloat32(4, -0.5, Endian.little);
      final wav = WavDecoder.decode(
        _wav(
          data: data.buffer.asUint8List(),
          sampleRate: 48000,
          bitsPerSample: 32,
          format: 3,
        ),
      );
      expect(wav.samples[0], closeTo(0.25, 1e-7));
      expect(wav.samples[1], closeTo(-0.5, 1e-7));
    });

    test('rejects a non-WAV buffer', () {
      expect(
        () => WavDecoder.decode(Uint8List.fromList(<int>[1, 2, 3, 4])),
        throwsA(isA<WavFormatException>()),
      );
    });
  });

  group('WavFileAudioCapture', () {
    test('emits evenly sized frames with cumulative timestamps', () async {
      final samples = List<int>.generate(5000, (i) => (i % 200) - 100);
      final capture = WavFileAudioCapture.fromBytes(
        _pcm16(samples, sampleRate: 1000),
        chunkSize: 1024,
      );
      await capture.initialize();
      final frames = await (await capture.start()).toList();
      expect(frames, hasLength(5));
      expect(frames.map((frame) => frame.sequence), <int>[0, 1, 2, 3, 4]);
      expect(frames.first.timestampUs, 0);
      expect(frames[1].timestampUs, 1024000);
      expect(
        frames.fold<int>(0, (sum, frame) => sum + frame.sampleCount),
        5000,
      );
      expect(capture.currentState.status, AudioCaptureStatus.stopped);
    });

    test('can be initialized without touching a file', () async {
      final capture = WavFileAudioCapture.fromData(
        WavData(
          samples: Float32List(100),
          sampleRate: 1000,
          channels: 1,
          bitsPerSample: 16,
        ),
      );
      await capture.initialize();
      expect(capture.currentState.status, AudioCaptureStatus.idle);
      await capture.dispose();
    });
  });

  group('FakeAudioCapture', () {
    test('chunks a sample buffer', () async {
      final capture = FakeAudioCapture.fromSamples(
        Float32List(2500),
        sampleRate: 1000,
        chunkSize: 1000,
      );
      await capture.initialize();
      final frames = await (await capture.start()).toList();
      expect(frames.map((frame) => frame.sampleCount), <int>[1000, 1000, 500]);
      expect(frames.last.timestampUs, 2000000);
      expect(capture.currentState.status, AudioCaptureStatus.stopped);
    });

    test('generates a tone with the requested duration', () async {
      final capture = FakeAudioCapture.tone(
        frequency: 440,
        durationSeconds: 0.5,
        sampleRate: 8000,
        chunkSize: 400,
      );
      final frames = await (await capture.start()).toList();
      expect(frames, hasLength(10));
      expect(frames.first.samples, hasLength(400));
      expect(frames.first.samples.any((sample) => sample.abs() > 0.1), isTrue);
    });

    test('rejects concurrent takes', () async {
      final capture = FakeAudioCapture.tone(durationSeconds: 0.1);
      final stream = await capture.start();
      expect(() => capture.start(), throwsStateError);
      await stream.drain<void>();
    });
  });
}
