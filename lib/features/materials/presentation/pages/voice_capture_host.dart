import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/voice_capture_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/editor_pending_dialog.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/voice_capture_dialog.dart';

/// Opens the voice capture form (live Malayalam/English speech recognition,
/// mic record, audio file, or transcript) and pops with the created capture
/// once confirmed by the server.
class VoiceCaptureHost extends ConsumerWidget {
  const VoiceCaptureHost({this.initialProjectId, super.key});

  final String? initialProjectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(voiceCaptureControllerProvider, (previous, next) {
      final created = next.result;
      if (created != null && previous?.result == null) {
        Navigator.of(context).pop<Capture>(created);
      }
    });
    final controller = ref.read(voiceCaptureControllerProvider.notifier);
    void close() {
      controller.reset();
      Navigator.of(context).pop();
    }

    final lookups = BillLookups.watch(ref);
    if (lookups.isLoading) {
      return EditorPendingDialog(
        title: 'Voice transcript',
        message: 'Loading choices',
        onClose: close,
      );
    }
    final state = ref.watch(voiceCaptureControllerProvider);
    return VoiceCaptureDialog(
      vendors: lookups.vendors,
      projects: lookups.projects,
      initialProjectId: initialProjectId,
      requireProject: MaterialsPermissions(
        ref.watch(currentUserRoleProvider),
      ).mustLinkProject,
      audioFileName: state.audioFile?.fileName,
      isRecording: state.isRecording,
      isListening: state.isListening,
      speechLanguage: state.speechLanguage,
      onSpeechLanguageChanged: controller.setSpeechLanguage,
      onStartDictation: (currentText, onUpdated) => unawaited(
        controller.startDictation(
          baseTranscript: currentText,
          onTranscriptUpdated: onUpdated,
        ),
      ),
      onStopDictation: () => unawaited(controller.stopDictation()),
      audioFailure: state.audioFailure,
      onStartRecording: () => unawaited(controller.startRecording()),
      onStopRecording: () => unawaited(controller.stopRecording()),
      onPickAudio: () => unawaited(controller.pickAudioFile()),
      onClearAudio: controller.clearAudio,
      isSubmitting: state.isRunning,
      failure: state.failure,
      onCancel: close,
      onSubmit: (values) => unawaited(
        controller.submit(
          transcript: values.transcript,
          projectId: values.projectId,
          vendorId: values.vendorId,
          convertedDraft: values.convertedDraft,
        ),
      ),
    );
  }
}
