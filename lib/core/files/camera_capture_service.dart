import 'dart:typed_data';

import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/mime_types.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:image_picker/image_picker.dart';

/// Captures a bill photo directly using the device camera and returns it as
/// bytes so uploads work uniformly on mobile and web (`F14`, [UploadFile]).
// ignore: one_member_abstracts, a seam so tests never invoke device camera hardware.
abstract interface class CameraCaptureService {
  /// Opens the device camera. Returns `null` when the user cancels.
  /// Throws `FileAccessException` if camera access fails or is unsupported.
  Future<UploadFile?> capturePhoto({
    String fieldName = UploadFile.defaultFieldName,
  });
}

/// Injectable platform camera capture call for [PlatformCameraCaptureService].
typedef CapturePlatformPhoto =
    Future<({String name, String? mimeType, Uint8List bytes})?> Function();

Future<({String name, String? mimeType, Uint8List bytes})?>
_pluginCapturePhoto() async {
  final file = await ImagePicker().pickImage(
    source: ImageSource.camera,
    imageQuality: 85,
  );
  if (file == null) return null;
  final bytes = await file.readAsBytes();
  return (name: file.name, mimeType: file.mimeType, bytes: bytes);
}

/// [CameraCaptureService] backed by `image_picker`.
final class PlatformCameraCaptureService implements CameraCaptureService {
  const PlatformCameraCaptureService({
    CapturePlatformPhoto capture = _pluginCapturePhoto,
  }) : _capture = capture;

  final CapturePlatformPhoto _capture;

  @override
  Future<UploadFile?> capturePhoto({
    String fieldName = UploadFile.defaultFieldName,
  }) async {
    try {
      final captured = await _capture();
      if (captured == null) return null;
      final name = captured.name.trim().isEmpty
          ? 'camera-bill.jpg'
          : captured.name;
      final mime =
          MimeTypes.fromFileName(name) ?? captured.mimeType ?? 'image/jpeg';
      return UploadFile(
        fileName: name,
        bytes: captured.bytes,
        contentType: mime,
        fieldName: fieldName,
      );
    } on Object catch (e) {
      if (e is UnimplementedError) {
        throw const FileAccessException(
          'Direct camera capture is not supported on this device. Choose an image from storage instead.',
        );
      }
      if (e is UnsupportedError) {
        throw FileAccessException(
          'Direct camera capture is unavailable (${e.message ?? 'unsupported'}). Choose an image from storage instead.',
        );
      }
      throw FileAccessException('Camera capture failed: $e');
    }
  }
}
