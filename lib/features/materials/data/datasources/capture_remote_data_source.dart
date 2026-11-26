import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_draft_model.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_model.dart';
import 'package:heavens_architecture/features/materials/data/models/confirm_capture_request_model.dart';
import 'package:heavens_architecture/features/materials/data/models/materials_wire_enums.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';

/// HTTP calls for `/captures`. Throws `AppException`s.
abstract interface class CaptureRemoteDataSource {
  Future<Paged<CaptureModel>> getCaptures(CaptureQuery query);

  Future<CaptureModel> getCapture(String captureId);

  Future<CaptureModel> uploadImages(CaptureUpload upload);

  Future<CaptureModel> uploadPdfs(CaptureUpload upload);

  Future<CaptureModel> createVoice(VoiceCaptureInput input);

  Future<CaptureModel> review(
    String captureId,
    CaptureDraft fields, {
    CaptureTarget? target,
  });

  Future<CaptureModel> confirm(String captureId, ConfirmCaptureInput input);

  Future<CaptureModel> reject(String captureId, {required String reason});

  Future<CaptureModel> reprocess(String captureId);
}

final class CaptureRemoteDataSourceImpl implements CaptureRemoteDataSource {
  const CaptureRemoteDataSourceImpl(this._client);

  static const _base = 'captures';

  final ApiClient _client;

  @override
  Future<Paged<CaptureModel>> getCaptures(CaptureQuery query) async {
    final body = await _client.get<Object?>(
      _base,
      queryParameters: buildQueryParameters(
        page: PageRequest(page: query.page, pageSize: query.pageSize),
        filters: {
          'state': switch (query.state) {
            null => null,
            final state => MaterialsWireEnums.captureStateToWire(state),
          },
          'mode': switch (query.mode) {
            null => null,
            final mode => MaterialsWireEnums.captureModeToWire(mode),
          },
          'projectId': query.projectId,
        },
      ),
    );
    return unwrapPaged(body, CaptureModel.fromJson);
  }

  @override
  Future<CaptureModel> getCapture(String captureId) async =>
      unwrapObject(await _client.get<Object?>(_path(captureId)), _parse);

  @override
  Future<CaptureModel> uploadImages(CaptureUpload upload) =>
      _upload('$_base/images', upload);

  @override
  Future<CaptureModel> uploadPdfs(CaptureUpload upload) =>
      _upload('$_base/pdfs', upload);

  @override
  Future<CaptureModel> createVoice(VoiceCaptureInput input) async {
    final audio = input.audio;
    final transcript = input.transcript?.trim();
    return unwrapObject(
      await _client.postMultipart<Object?>(
        '$_base/voice',
        body: MultipartBody(
          fields: {
            ..._context(input.target, input.projectId, input.vendorId),
            if (transcript != null && transcript.isNotEmpty)
              'transcript': transcript,
          },
          files: [
            if (audio != null)
              UploadFile(
                fileName: audio.fileName,
                bytes: audio.bytes,
                contentType: audio.contentType,
                fieldName: 'audio',
              ),
          ],
        ),
      ),
      _parse,
    );
  }

  @override
  Future<CaptureModel> review(
    String captureId,
    CaptureDraft fields, {
    CaptureTarget? target,
  }) async => unwrapObject(
    await _client.put<Object?>(
      '${_path(captureId)}/review',
      data: {
        'fields': CaptureDraftModel.fromEntity(fields).toJson(),
        'target': target == null
            ? null
            : MaterialsWireEnums.captureTargetToWire(target),
      },
    ),
    _parse,
  );

  @override
  Future<CaptureModel> confirm(
    String captureId,
    ConfirmCaptureInput input,
  ) async => unwrapObject(
    await _client.post<Object?>(
      '${_path(captureId)}/confirm',
      data: ConfirmCaptureRequestModel.fromInput(input).toJson(),
    ),
    _parse,
  );

  @override
  Future<CaptureModel> reject(
    String captureId, {
    required String reason,
  }) async => unwrapObject(
    await _client.post<Object?>(
      '${_path(captureId)}/reject',
      data: {'reason': reason.trim()},
    ),
    _parse,
  );

  @override
  Future<CaptureModel> reprocess(String captureId) async => unwrapObject(
    await _client.post<Object?>('${_path(captureId)}/reprocess'),
    _parse,
  );

  Future<CaptureModel> _upload(String path, CaptureUpload upload) async =>
      unwrapObject(
        await _client.postMultipart<Object?>(
          path,
          body: MultipartBody(
            fields: _context(upload.target, upload.projectId, upload.vendorId),
            files: [
              for (final file in upload.files)
                UploadFile(
                  fileName: file.fileName,
                  bytes: file.bytes,
                  contentType: file.contentType,
                ),
            ],
          ),
        ),
        _parse,
      );

  /// Multipart text fields as the API binds them (`target`, `projectId`,
  /// `vendorId`). Nulls are left out so the server applies its defaults.
  static Map<String, String> _context(
    CaptureTarget target,
    String? projectId,
    String? vendorId,
  ) => {
    'target': ?MaterialsWireEnums.captureTargetToWire(target),
    'projectId': ?projectId,
    'vendorId': ?vendorId,
  };

  static String _path(String captureId) => '$_base/$captureId';

  static CaptureModel _parse(Map<String, dynamic> json) =>
      CaptureModel.fromJson(json);
}
