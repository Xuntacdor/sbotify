/// Minimal WAV decoder for replay and tests.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';

/// Decoded PCM audio, down-mixed to mono.
class WavData {
  WavData({
    required Float32List samples,
    required this.sampleRate,
    required this.channels,
    required this.bitsPerSample,
  }) : samples = Float32List.fromList(samples);

  final Float32List samples;
  final int sampleRate;
  final int channels;
  final int bitsPerSample;

  int get sampleCount => samples.length;

  double get durationSeconds =>
      sampleRate == 0 ? 0 : samples.length / sampleRate;
}

/// Thrown when a byte sequence is not a supported WAV file.
class WavFormatException implements Exception {
  const WavFormatException(this.message);

  final String message;

  @override
  String toString() => 'WavFormatException: $message';
}

abstract final class WavDecoder {
  /// Decodes a RIFF/WAVE byte sequence into mono float samples.
  static WavData decode(Uint8List bytes) {
    if (bytes.length < 12) {
      throw const WavFormatException('file is shorter than a RIFF header');
    }
    if (_ascii(bytes, 0, 4) != 'RIFF' || _ascii(bytes, 8, 4) != 'WAVE') {
      throw const WavFormatException('missing RIFF/WAVE signature');
    }

    final data = ByteData.sublistView(bytes);
    int? format;
    int? channels;
    int? sampleRate;
    int? bitsPerSample;
    var dataOffset = -1;
    var dataLength = 0;

    var offset = 12;
    while (offset + 8 <= bytes.length) {
      final id = _ascii(bytes, offset, 4);
      final size = data.getUint32(offset + 4, Endian.little);
      final body = offset + 8;
      if (body + size > bytes.length) break;

      if (id == 'fmt ') {
        if (size < 16) throw const WavFormatException('fmt chunk is too short');
        format = data.getUint16(body, Endian.little);
        channels = data.getUint16(body + 2, Endian.little);
        sampleRate = data.getUint32(body + 4, Endian.little);
        bitsPerSample = data.getUint16(body + 14, Endian.little);
        // WAVE_FORMAT_EXTENSIBLE stores the real format in the sub-format GUID.
        if (format == 0xFFFE && size >= 26) {
          format = data.getUint16(body + 24, Endian.little);
        }
      } else if (id == 'data') {
        dataOffset = body;
        dataLength = size;
      }

      offset = body + size + (size.isOdd ? 1 : 0);
    }

    if (format == null ||
        channels == null ||
        sampleRate == null ||
        bitsPerSample == null) {
      throw const WavFormatException('missing fmt chunk');
    }
    if (dataOffset < 0) throw const WavFormatException('missing data chunk');
    if (channels <= 0) throw const WavFormatException('invalid channel count');
    if (sampleRate <= 0) throw const WavFormatException('invalid sample rate');

    final frameBytes = (bitsPerSample ~/ 8) * channels;
    if (frameBytes <= 0) throw const WavFormatException('invalid bit depth');
    final frameCount = dataLength ~/ frameBytes;
    final interleaved = Float32List(frameCount * channels);

    for (var frame = 0; frame < frameCount; frame++) {
      for (var channel = 0; channel < channels; channel++) {
        final sampleOffset =
            dataOffset + frame * frameBytes + channel * (bitsPerSample ~/ 8);
        interleaved[frame * channels + channel] = switch (format) {
          1 => _readPcm(data, sampleOffset, bitsPerSample),
          3 => _readFloat(data, sampleOffset, bitsPerSample),
          _ => throw WavFormatException(
            'unsupported WAV format code $format',
          ),
        };
      }
    }

    return WavData(
      samples: channelCount(interleaved, channels),
      sampleRate: sampleRate,
      channels: channels,
      bitsPerSample: bitsPerSample,
    );
  }

  static final RegExp _printable = RegExp(r'^[\x20-\x7E]{4}$');

  static String _ascii(Uint8List bytes, int offset, int length) {
    final slice = bytes.sublist(offset, offset + length);
    final text = latin1.decode(slice, allowInvalid: true);
    return _printable.hasMatch(text) ? text : '';
  }

  static double _readPcm(ByteData data, int offset, int bits) {
    switch (bits) {
      case 8:
        return (data.getUint8(offset) - 128) / 128.0;
      case 16:
        return data.getInt16(offset, Endian.little) / 32768.0;
      case 24:
        var value =
            data.getUint8(offset) |
            (data.getUint8(offset + 1) << 8) |
            (data.getUint8(offset + 2) << 16);
        if (value >= 0x800000) value -= 0x1000000;
        return value / 8388608.0;
      case 32:
        return data.getInt32(offset, Endian.little) / 2147483648.0;
      default:
        throw WavFormatException('unsupported PCM bit depth $bits');
    }
  }

  static double _readFloat(ByteData data, int offset, int bits) {
    return switch (bits) {
      32 => data.getFloat32(offset, Endian.little),
      64 => data.getFloat64(offset, Endian.little),
      _ => throw WavFormatException('unsupported float bit depth $bits'),
    };
  }

  static Float32List channelCount(Float32List interleaved, int channels) {
    if (channels == 1) return interleaved;
    return downmixToMono(interleaved, channels);
  }
}
