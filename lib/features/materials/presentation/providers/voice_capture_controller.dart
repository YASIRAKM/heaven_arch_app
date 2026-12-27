import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/files/voice_speech_service.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_capture.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_capture_controller.g.dart';

/// Recording status, live speech dictation state, audio clip, and submission
/// state for voice capture.
@immutable
final class VoiceCaptureState {
  const VoiceCaptureState({
    this.isRecording = false,
    this.isListening = false,
    this.speechLanguage = VoiceSpeechLanguage.auto,
    this.audioFile,
    this.audioFailure,
    this.upload = const MutationState.idle(),
  });

  final bool isRecording;
  final bool isListening;
  final VoiceSpeechLanguage speechLanguage;
  final UploadFile? audioFile;
  final Failure? audioFailure;
  final MutationState<Capture> upload;

  Capture? get result => upload.result;
  bool get isRunning => upload.isRunning;
  Failure? get failure => upload.failure;

  VoiceCaptureState copyWith({
    bool? isRecording,
    bool? isListening,
    VoiceSpeechLanguage? speechLanguage,
    UploadFile? audioFile,
    bool clearAudioFile = false,
    Failure? audioFailure,
    bool clearAudioFailure = false,
    MutationState<Capture>? upload,
  }) => VoiceCaptureState(
    isRecording: isRecording ?? this.isRecording,
    isListening: isListening ?? this.isListening,
    speechLanguage: speechLanguage ?? this.speechLanguage,
    audioFile: clearAudioFile ? null : (audioFile ?? this.audioFile),
    audioFailure: clearAudioFailure
        ? null
        : (audioFailure ?? this.audioFailure),
    upload: upload ?? this.upload,
  );
}

/// Creates a material bill capture from live Malayalam/English speech
/// dictation, recorded mic audio, an audio file, and/or typed transcript
/// (`POST /captures/voice`), saving parsed structured bill fields via
/// `PUT /captures/{id}/review`.
@riverpod
class VoiceCaptureController extends _$VoiceCaptureController {
  @override
  VoiceCaptureState build() => const VoiceCaptureState();

  void setSpeechLanguage(VoiceSpeechLanguage language) {
    if (state.isListening || state.isRunning) return;
    state = state.copyWith(speechLanguage: language, clearAudioFailure: true);
  }

  Future<void> startDictation({
    required String baseTranscript,
    required ValueChanged<String> onTranscriptUpdated,
  }) async {
    if (state.isListening || state.isRecording || state.isRunning) return;
    final speech = ref.read(voiceSpeechServiceProvider);
    final prefix = baseTranscript.trim();
    state = state.copyWith(isListening: true, clearAudioFailure: true);
    final result = await guard(
      () => speech.startListening(
        language: state.speechLanguage,
        onResult: (spoken, {required isFinal}) {
          if (!ref.mounted) return;
          final clean = spoken.trim();
          final next = prefix.isEmpty
              ? clean
              : (clean.isEmpty ? prefix : '$prefix\n$clean');
          onTranscriptUpdated(next);
          if (isFinal) {
            state = state.copyWith(isListening: false);
          }
        },
        onDone: () {
          if (ref.mounted && state.isListening) {
            state = state.copyWith(isListening: false);
          }
        },
        onError: (msg) {
          if (!ref.mounted) return;
          state = state.copyWith(
            isListening: false,
            audioFailure: Failure.unexpected(
              message: 'Speech recognition error: $msg',
            ),
          );
        },
      ),
    );
    if (!ref.mounted) return;
    result.fold(
      (failure) =>
          state = state.copyWith(isListening: false, audioFailure: failure),
      (_) {},
    );
  }

  Future<void> stopDictation() async {
    if (!state.isListening) return;
    await ref.read(voiceSpeechServiceProvider).stopListening();
    if (!ref.mounted) return;
    state = state.copyWith(isListening: false);
  }

  Future<void> startRecording() async {
    if (state.isRecording || state.isListening || state.isRunning) return;
    final recorder = ref.read(voiceRecorderServiceProvider);
    final result = await guard(recorder.start);
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => state.copyWith(audioFailure: failure),
      (_) => state.copyWith(isRecording: true, clearAudioFailure: true),
    );
  }

  Future<void> stopRecording() async {
    if (!state.isRecording) return;
    final recorder = ref.read(voiceRecorderServiceProvider);
    final result = await guard(recorder.stop);
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => state.copyWith(isRecording: false, audioFailure: failure),
      (audio) => state.copyWith(
        isRecording: false,
        audioFile: audio,
        clearAudioFailure: true,
      ),
    );
  }

  Future<void> pickAudioFile() async {
    if (state.isRecording || state.isListening || state.isRunning) return;
    final picker = ref.read(filePickerServiceProvider);
    final result = await guard(
      () => picker.pickFiles(kind: PickableFileKind.audio),
    );
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => state.copyWith(audioFailure: failure),
      (picked) => picked.isEmpty
          ? state
          : state.copyWith(audioFile: picked.first, clearAudioFailure: true),
    );
  }

  void clearAudio() {
    if (state.isRecording || state.isRunning) return;
    state = state.copyWith(clearAudioFile: true, clearAudioFailure: true);
  }

  Future<void> submit({
    String? transcript,
    String? projectId,
    String? vendorId,
    CaptureDraft? convertedDraft,
  }) async {
    if (state.isRunning || state.isRecording || state.isListening) return;
    final audio = state.audioFile;
    final trimmed = transcript?.trim();
    final hasTranscript = trimmed != null && trimmed.isNotEmpty;
    if (audio == null && !hasTranscript) return;

    state = state.copyWith(
      clearAudioFailure: true,
      upload: state.upload.running(),
    );
    final result = await ref
        .read(captureVoiceProvider)
        .call(
          VoiceCaptureInput(
            target: CaptureTarget.materialBill,
            transcript: hasTranscript ? trimmed : null,
            audio: audio == null
                ? null
                : CaptureFile(
                    fileName: audio.fileName,
                    bytes: audio.bytes,
                    contentType: audio.contentType,
                  ),
            projectId: projectId,
            vendorId: vendorId,
          ),
        );
    if (!ref.mounted) return;

    await result.fold(
      (failure) async {
        state = state.copyWith(upload: MutationState(failure: failure));
      },
      (created) async {
        var resolved = created;
        if (convertedDraft != null &&
            _hasStructuredDraft(convertedDraft) &&
            (created.reviewed?.lines.isEmpty ?? true)) {
          final merged = convertedDraft.copyWith(
            projectId:
                projectId ?? convertedDraft.projectId ?? created.projectId,
            vendorId: vendorId ?? convertedDraft.vendorId ?? created.vendorId,
          );
          // Best-effort initial review persistence; keep the created capture
          // even if auto-review fails (or in unstubbed test mocks).
          try {
            final reviewResult = await ref
                .read(reviewCaptureProvider)
                .call(
                  ReviewCaptureParams(
                    captureId: created.id,
                    fields: merged,
                    target: CaptureTarget.materialBill,
                  ),
                );
            if (!ref.mounted) return;
            reviewResult.fold((_) {}, (reviewed) => resolved = reviewed);
          } on Object {
            if (!ref.mounted) return;
          }
        }
        state = state.copyWith(upload: MutationState(result: resolved));
        ref.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
      },
    );
  }

  static bool _hasStructuredDraft(CaptureDraft draft) =>
      draft.lines.isNotEmpty ||
      draft.vendorId != null ||
      draft.billNumber != null ||
      draft.date != null ||
      draft.freight > Decimal.zero ||
      draft.loading > Decimal.zero;

  void reset() {
    if (state.isRecording) {
      unawaited(ref.read(voiceRecorderServiceProvider).cancel());
    }
    if (state.isListening) {
      unawaited(ref.read(voiceSpeechServiceProvider).cancel());
    }
    state = const VoiceCaptureState();
  }
}
