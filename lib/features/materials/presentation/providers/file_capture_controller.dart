import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'file_capture_controller.g.dart';

/// Which upload endpoint a file capture uses. `AttachmentService` refuses
/// PDFs on the images endpoint and images on the PDF endpoint.
enum FileCaptureKind {
  /// `POST /captures/images`: jpeg, png, webp or heic, several pages.
  photos(PickableFileKind.image),

  /// `POST /captures/pdfs`: one or more PDFs of the same bill.
  pdf(PickableFileKind.pdf)
  ;

  const FileCaptureKind(this.pickable);

  final PickableFileKind pickable;
}

/// The files chosen so far, the last pick failure, and the upload's
/// progress.
@immutable
final class FileCaptureState {
  const FileCaptureState({
    this.files = const [],
    this.pickFailure,
    this.upload = const MutationState.idle(),
  });

  final List<UploadFile> files;
  final Failure? pickFailure;
  final MutationState<Capture> upload;
}

/// Picks bill photos or PDFs as bytes (so it works on web) and uploads them
/// as a new capture draft. Nothing is posted: the server only reads the
/// files and suggests a draft for review.
@riverpod
class FileCaptureController extends _$FileCaptureController {
  @override
  FileCaptureState build(FileCaptureKind kind) => const FileCaptureState();

  /// Opens the device picker and adds the chosen files. A cancelled pick
  /// changes nothing.
  Future<void> pick() async {
    if (state.upload.isRunning) return;
    final picker = ref.read(filePickerServiceProvider);
    final result = await guard(
      () => picker.pickFiles(kind: kind.pickable, allowMultiple: true),
    );
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => FileCaptureState(
        files: state.files,
        pickFailure: failure,
        upload: state.upload,
      ),
      (picked) => FileCaptureState(
        files: [...state.files, ...picked],
      ),
    );
  }

  /// Opens the device camera to capture a bill photo and appends it to the
  /// chosen files. A cancelled capture changes nothing.
  Future<void> captureFromCamera() async {
    if (kind != FileCaptureKind.photos || state.upload.isRunning) return;
    final camera = ref.read(cameraCaptureServiceProvider);
    final result = await guard(camera.capturePhoto);
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => FileCaptureState(
        files: state.files,
        pickFailure: failure,
        upload: state.upload,
      ),
      (photo) => photo == null
          ? FileCaptureState(files: state.files, upload: state.upload)
          : FileCaptureState(files: [...state.files, photo]),
    );
  }

  void remove(int index) {
    if (state.upload.isRunning) return;
    if (index < 0 || index >= state.files.length) return;
    state = FileCaptureState(
      files: [...state.files]..removeAt(index),
      upload: state.upload,
    );
  }

  /// Uploads the chosen files with the optional project and vendor. The
  /// page refuses an empty list before calling this; the server re-checks.
  Future<void> submit({String? projectId, String? vendorId}) async {
    if (state.upload.isRunning || state.files.isEmpty) return;
    final files = state.files;
    state = FileCaptureState(files: files, upload: state.upload.running());
    final upload = CaptureUpload(
      files: [
        for (final file in files)
          CaptureFile(
            fileName: file.fileName,
            bytes: file.bytes,
            contentType: file.contentType,
          ),
      ],
      projectId: projectId,
      vendorId: vendorId,
    );
    final result = await switch (kind) {
      FileCaptureKind.photos => ref.read(captureImagesProvider).call(upload),
      FileCaptureKind.pdf => ref.read(capturePdfsProvider).call(upload),
    };
    if (!ref.mounted) return;
    state = FileCaptureState(
      files: files,
      upload: result.fold(
        (failure) => MutationState(failure: failure),
        (capture) => MutationState(result: capture),
      ),
    );
    if (result.isRight()) {
      ref.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
    }
  }
}
