import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/project_files_fixtures.dart';
import '../../fixtures/projects_fixtures.dart';

void main() {
  late MockApiClient api;
  late ProjectsRemoteDataSourceImpl source;

  setUpAll(() {
    registerFallbackValue(const MultipartBody());
    registerFallbackValue(const ApiRequestOptions());
  });

  setUp(() {
    api = MockApiClient();
    source = ProjectsRemoteDataSourceImpl(api);
  });

  test('listAttachments reads GET projects/{id}/attachments', () async {
    when(
      () => api.get<Object?>(
        'projects/$projectId/attachments',
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer(
      (_) async => envelope([attachmentJson(), relativeAttachmentJson()]),
    );

    final items = await source.listAttachments(projectId);

    expect(items.map((m) => m.toEntity()), [
      sampleAttachment(),
      sampleRelativeAttachment(),
    ]);
  });

  group('addAttachments', () {
    void stubUpload() => when(
      () => api.postMultipart<Object?>(any(), body: any(named: 'body')),
    ).thenAnswer((_) async => envelope([attachmentJson()]));

    MultipartBody capturedBody() =>
        verify(
              () => api.postMultipart<Object?>(
                'projects/$projectId/attachments',
                body: captureAny(named: 'body'),
              ),
            ).captured.single
            as MultipartBody;

    test('sends repeated files, the PascalCase type and the title', () async {
      stubUpload();

      final created = await source.addAttachments(sampleUpload());

      expect(created.single.toEntity(), sampleAttachment());
      final body = capturedBody();
      expect(body.fields, {'type': 'GroundFloor', 'title': 'Ground floor v3'});
      expect(body.files, hasLength(1));
      final file = body.files.single;
      expect(file.fileName, 'ground.pdf');
      expect(file.contentType, 'application/pdf');
      expect(file.fieldName, 'files');
      expect(file.bytes, pdfBytes);
    });

    test('leaves out a blank title so the server uses file names', () async {
      stubUpload();

      await source.addAttachments(sampleUpload(title: '   '));

      expect(capturedBody().fields, {'type': 'GroundFloor'});
    });

    test('sends one files part per file', () async {
      stubUpload();

      await source.addAttachments(
        sampleUpload(files: [sampleUploadFile(), sampleUploadFile()]),
      );

      expect(capturedBody().files, hasLength(2));
    });
  });

  test('exportStatement posts the request with its idempotency key', () async {
    when(
      () => api.post<Object?>(
        'exports',
        data: any(named: 'data'),
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => envelope(exportJson()));

    final result = await source.exportStatement(sampleExportRequest());

    expect(result.toEntity(), sampleExport());
    final captured = verify(
      () => api.post<Object?>(
        'exports',
        data: captureAny(named: 'data'),
        options: captureAny(named: 'options'),
      ),
    ).captured;
    final data = captured[0] as Map<String, Object?>;
    expect(data['reportType'], 'ProjectStatement');
    expect(data['projectId'], projectId);
    expect(data['format'], enumWire(ProjectExportFormat.pdf));
    expect((captured[1] as ApiRequestOptions).idempotencyKey, exportKey);
  });
}

String enumWire(ProjectExportFormat format) => switch (format) {
  ProjectExportFormat.pdf => 'Pdf',
  ProjectExportFormat.xlsx => 'Xlsx',
  ProjectExportFormat.csv => 'Csv',
  ProjectExportFormat.unknown => 'Unknown',
};
