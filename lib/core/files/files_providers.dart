import 'dart:async';

import 'package:heavens_architecture/core/files/camera_capture_service.dart';
import 'package:heavens_architecture/core/files/external_link_launcher.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/core/files/voice_recorder_service.dart';
import 'package:heavens_architecture/core/files/voice_speech_service.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'files_providers.g.dart';

// Composition root for device file services (F14). Each provider exposes the
// interface; tests override it with a fake (`test/helpers/file_fakes.dart`).

@Riverpod(keepAlive: true)
FilePickerService filePickerService(Ref ref) =>
    const PlatformFilePickerService();

@Riverpod(keepAlive: true)
CameraCaptureService cameraCaptureService(Ref ref) =>
    const PlatformCameraCaptureService();

@riverpod
VoiceRecorderService voiceRecorderService(Ref ref) {
  final service = PlatformVoiceRecorderService();
  ref.onDispose(() => unawaited(service.dispose()));
  return service;
}

@riverpod
VoiceSpeechService voiceSpeechService(Ref ref) {
  final service = PlatformVoiceSpeechService();
  ref.onDispose(() => unawaited(service.cancel()));
  return service;
}

@Riverpod(keepAlive: true)
FileSaver fileSaver(Ref ref) => const PlatformFileSaver();

@Riverpod(keepAlive: true)
ExternalLinkLauncher externalLinkLauncher(Ref ref) =>
    const UrlLauncherLinkLauncher();

@Riverpod(keepAlive: true)
FileDownloader fileDownloader(Ref ref) => ApiFileDownloader(
  api: ref.watch(apiClientProvider),
  saver: ref.watch(fileSaverProvider),
);
