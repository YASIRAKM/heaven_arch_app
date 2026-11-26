import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/data/datasources/capture_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

final class CaptureRepositoryImpl implements CaptureRepository {
  const CaptureRepositoryImpl(this._remote);

  final CaptureRemoteDataSource _remote;

  @override
  FutureEither<Paged<Capture>> getCaptures(CaptureQuery query) => guard(
    () async => (await _remote.getCaptures(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<Capture> getCapture(String captureId) =>
      guard(() async => (await _remote.getCapture(captureId)).toEntity());

  @override
  FutureEither<Capture> uploadImages(CaptureUpload upload) =>
      guard(() async => (await _remote.uploadImages(upload)).toEntity());

  @override
  FutureEither<Capture> uploadPdfs(CaptureUpload upload) =>
      guard(() async => (await _remote.uploadPdfs(upload)).toEntity());

  @override
  FutureEither<Capture> createVoice(VoiceCaptureInput input) =>
      guard(() async => (await _remote.createVoice(input)).toEntity());

  @override
  FutureEither<Capture> review(
    String captureId,
    CaptureDraft fields, {
    CaptureTarget? target,
  }) => guard(
    () async =>
        (await _remote.review(captureId, fields, target: target)).toEntity(),
  );

  @override
  FutureEither<Capture> confirm(String captureId, ConfirmCaptureInput input) =>
      guard(() async => (await _remote.confirm(captureId, input)).toEntity());

  @override
  FutureEither<Capture> reject(String captureId, {required String reason}) =>
      guard(
        () async =>
            (await _remote.reject(captureId, reason: reason)).toEntity(),
      );

  @override
  FutureEither<Capture> reprocess(String captureId) =>
      guard(() async => (await _remote.reprocess(captureId)).toEntity());
}
