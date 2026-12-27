import 'dart:ui';

import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/camera_capture_service.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/external_link_launcher.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/core/files/voice_recorder_service.dart';
import 'package:heavens_architecture/core/files/voice_speech_service.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Returns [files] for every pick and records the requests. Override
/// `filePickerServiceProvider` with it in widget and controller tests.
final class FakeFilePickerService implements FilePickerService {
  FakeFilePickerService([this.files = const []]);

  List<UploadFile> files;
  final requests = <({PickableFileKind kind, bool allowMultiple})>[];

  @override
  Future<List<UploadFile>> pickFiles({
    PickableFileKind kind = PickableFileKind.any,
    bool allowMultiple = false,
    String fieldName = UploadFile.defaultFieldName,
  }) async {
    requests.add((kind: kind, allowMultiple: allowMultiple));
    return allowMultiple ? files : files.take(1).toList();
  }
}

/// Records saved files and answers with [result] (null = cancelled).
final class FakeFileSaver implements FileSaver {
  FakeFileSaver({this.result});

  Uri? result;
  final saved = <DownloadedFile>[];

  @override
  Future<Uri?> save(DownloadedFile file) async {
    saved.add(file);
    return result;
  }
}

/// Records opened links.
final class FakeExternalLinkLauncher implements ExternalLinkLauncher {
  final opened = <Uri>[];

  @override
  Future<void> open(Uri uri) async => opened.add(uri);
}

/// Records downloads and answers with [result].
final class FakeFileDownloader implements FileDownloader {
  FakeFileDownloader({this.result = const Right(null)});

  Either<Failure, Uri?> result;
  final paths = <String>[];

  @override
  FutureEither<Uri?> downloadAndSave(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
  }) async {
    paths.add(path);
    return result;
  }
}

/// Returns [photo] on camera capture and counts calls.
final class FakeCameraCaptureService implements CameraCaptureService {
  FakeCameraCaptureService([this.photo]);

  UploadFile? photo;
  int calls = 0;

  @override
  Future<UploadFile?> capturePhoto({
    String fieldName = UploadFile.defaultFieldName,
  }) async {
    calls++;
    return photo;
  }
}

/// Simulates microphone recording in controller & widget tests.
final class FakeVoiceRecorderService implements VoiceRecorderService {
  FakeVoiceRecorderService({this.recordedAudio, this.permission = true});

  UploadFile? recordedAudio;
  bool permission;
  bool recording = false;
  int startCalls = 0;
  int stopCalls = 0;
  int cancelCalls = 0;

  @override
  Future<bool> hasPermission() async => permission;

  @override
  Future<void> start() async {
    startCalls++;
    recording = true;
  }

  @override
  Future<UploadFile?> stop({String fieldName = 'audio'}) async {
    stopCalls++;
    recording = false;
    return recordedAudio;
  }

  @override
  Future<void> cancel() async {
    cancelCalls++;
    recording = false;
  }

  @override
  Future<void> dispose() async {
    recording = false;
  }
}

/// Simulates live Malayalam / English speech dictation in tests.
final class FakeVoiceSpeechService implements VoiceSpeechService {
  FakeVoiceSpeechService([this.spokenText = '']);

  String spokenText;
  final languages = <VoiceSpeechLanguage>[];
  SpeechResultCallback? _onResult;
  VoidCallback? _onDone;

  @override
  Future<void> startListening({
    required VoiceSpeechLanguage language,
    required SpeechResultCallback onResult,
    VoidCallback? onDone,
    void Function(String message)? onError,
  }) async {
    languages.add(language);
    _onResult = onResult;
    _onDone = onDone;
    if (spokenText.isNotEmpty) {
      onResult(spokenText, isFinal: false);
    }
  }

  @override
  Future<void> stopListening() async {
    if (spokenText.isNotEmpty) {
      _onResult?.call(spokenText, isFinal: true);
    }
    _onDone?.call();
  }

  @override
  Future<void> cancel() async {
    _onDone?.call();
  }
}
