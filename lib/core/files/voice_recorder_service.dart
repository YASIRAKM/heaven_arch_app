import 'dart:async';
import 'dart:typed_data';

import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:record/record.dart';

/// Records audio from the device microphone and yields a WAV [UploadFile].
abstract interface class VoiceRecorderService {
  /// Returns true when microphone permission is granted (prompts if needed).
  Future<bool> hasPermission();

  /// Starts recording PCM16 audio into memory.
  /// Throws `FileAccessException` when permission is denied or recording fails.
  Future<void> start();

  /// Stops recording and returns the recorded `audio/wav` [UploadFile], or
  /// `null` when no audio samples were captured.
  Future<UploadFile?> stop({String fieldName = 'audio'});

  /// Cancels an active recording and discards captured bytes.
  Future<void> cancel();

  /// Releases recorder platform resources.
  Future<void> dispose();
}

/// Encodes raw signed 16-bit little-endian PCM bytes as a RIFF/WAVE file.
Uint8List encodePcm16AsWav(
  Uint8List pcmBytes, {
  int sampleRate = 16000,
  int channels = 1,
}) {
  const bitsPerSample = 16;
  final byteRate = sampleRate * channels * (bitsPerSample ~/ 8);
  final blockAlign = channels * (bitsPerSample ~/ 8);
  final dataSize = pcmBytes.length;
  final totalSize = 36 + dataSize;

  final header = ByteData(44)
    ..setUint32(0, 0x52494646) // 'RIFF'
    ..setUint32(4, totalSize, Endian.little)
    ..setUint32(8, 0x57415645) // 'WAVE'
    ..setUint32(12, 0x666d7420) // 'fmt '
    ..setUint32(16, 16, Endian.little) // PCM subchunk size
    ..setUint16(20, 1, Endian.little) // AudioFormat = PCM (1)
    ..setUint16(22, channels, Endian.little)
    ..setUint32(24, sampleRate, Endian.little)
    ..setUint32(28, byteRate, Endian.little)
    ..setUint16(32, blockAlign, Endian.little)
    ..setUint16(34, bitsPerSample, Endian.little)
    ..setUint32(36, 0x64617461) // 'data'
    ..setUint32(40, dataSize, Endian.little);

  return Uint8List(44 + dataSize)
    ..setRange(0, 44, header.buffer.asUint8List())
    ..setRange(44, 44 + dataSize, pcmBytes);
}

/// [VoiceRecorderService] backed by the cross-platform `record` package.
final class PlatformVoiceRecorderService implements VoiceRecorderService {
  PlatformVoiceRecorderService({AudioRecorder? recorder})
    : _recorder = recorder ?? AudioRecorder();

  static const int _sampleRate = 16000;
  static const int _channels = 1;

  final AudioRecorder _recorder;
  StreamSubscription<Uint8List>? _subscription;
  BytesBuilder? _buffer;

  @override
  Future<bool> hasPermission() async {
    try {
      return await _recorder.hasPermission();
    } on Object catch (e) {
      throw FileAccessException('Could not check microphone permission: $e');
    }
  }

  @override
  Future<void> start() async {
    final granted = await hasPermission();
    if (!granted) {
      throw const FileAccessException(
        'Microphone permission is required to record voice notes.',
      );
    }
    await _subscription?.cancel();
    _subscription = null;
    final buffer = BytesBuilder(copy: false);
    _buffer = buffer;
    try {
      final stream = await _recorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: _sampleRate,
          numChannels: _channels,
        ),
      );
      _subscription = stream.listen(
        buffer.add,
        onError: (_) {},
      );
    } on Object catch (e) {
      _buffer = null;
      if (e is UnimplementedError) {
        throw const FileAccessException(
          'Microphone recording is not supported on this device. Attach an audio file or type a transcript instead.',
        );
      }
      throw FileAccessException('Could not start voice recording: $e');
    }
  }

  @override
  Future<UploadFile?> stop({String fieldName = 'audio'}) async {
    try {
      await _recorder.stop();
      await _subscription?.cancel();
      _subscription = null;
      final pcm = _buffer?.takeBytes();
      _buffer = null;
      if (pcm == null || pcm.isEmpty) return null;
      final wav = encodePcm16AsWav(pcm);
      return UploadFile(
        fileName: 'voice-capture.wav',
        bytes: wav,
        contentType: 'audio/wav',
        fieldName: fieldName,
      );
    } on Object catch (e) {
      await _subscription?.cancel();
      _subscription = null;
      _buffer = null;
      throw FileAccessException('Could not finish voice recording: $e');
    }
  }

  @override
  Future<void> cancel() async {
    try {
      await _recorder.cancel();
    } on Object {
      // Best-effort cancellation cleanup.
    } finally {
      await _subscription?.cancel();
      _subscription = null;
      _buffer = null;
    }
  }

  @override
  Future<void> dispose() async {
    await cancel();
    await _recorder.dispose();
  }
}
