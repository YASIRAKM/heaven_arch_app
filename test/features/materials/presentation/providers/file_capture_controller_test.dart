import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/file_capture_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

final class _FailingPicker implements FilePickerService {
  @override
  Future<List<UploadFile>> pickFiles({
    PickableFileKind kind = PickableFileKind.any,
    bool allowMultiple = false,
    String fieldName = UploadFile.defaultFieldName,
  }) async => throw const FileAccessException('Picker failed');
}

UploadFile _file(String name, String type) => UploadFile(
  fileName: name,
  bytes: Uint8List.fromList(const [1, 2, 3]),
  contentType: type,
);

void main() {
  late MockCaptureRepository captures;
  late FakeFilePickerService picker;
  late FakeCameraCaptureService camera;

  setUpAll(() => registerFallbackValue(const CaptureUpload(files: [])));

  setUp(() {
    captures = MockCaptureRepository();
    picker = FakeFilePickerService([
      _file('page1.jpg', 'image/jpeg'),
      _file('page2.png', 'image/png'),
    ]);
    camera = FakeCameraCaptureService(_file('camera.jpg', 'image/jpeg'));
  });

  ProviderContainer container({FilePickerService? filePicker}) =>
      ProviderContainer.test(
        overrides: [
          captureRepositoryProvider.overrideWithValue(captures),
          filePickerServiceProvider.overrideWithValue(filePicker ?? picker),
          cameraCaptureServiceProvider.overrideWithValue(camera),
        ],
      );

  group('FileCaptureController', () {
    test('pick asks for several images and keeps them', () async {
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).pick();

      expect(picker.requests.single.kind, PickableFileKind.image);
      expect(picker.requests.single.allowMultiple, isTrue);
      expect(c.read(provider).files.map((f) => f.fileName), [
        'page1.jpg',
        'page2.png',
      ]);
    });

    test('the PDF capture asks for PDFs', () async {
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.pdf);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).pick();

      expect(picker.requests.single.kind, PickableFileKind.pdf);
    });

    test('a cancelled pick changes nothing', () async {
      picker.files = const [];
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).pick();

      expect(c.read(provider).files, isEmpty);
      expect(c.read(provider).pickFailure, isNull);
    });

    test('a picker failure becomes a FileAccessFailure', () async {
      final c = container(filePicker: _FailingPicker());
      final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).pick();

      expect(c.read(provider).pickFailure, isA<FileAccessFailure>());
    });

    test('remove drops one chosen file', () async {
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
      c.listen(provider, (_, _) {});
      await c.read(provider.notifier).pick();

      c.read(provider.notifier).remove(0);

      expect(c.read(provider).files.single.fileName, 'page2.png');
    });

    test('submit with no files sends nothing', () async {
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
      c.listen(provider, (_, _) {});

      await c.read(provider.notifier).submit(projectId: projectId);

      verifyNever(() => captures.uploadImages(any()));
    });

    test(
      'photos upload as images with the context and bump the revision',
      () async {
        when(
          () => captures.uploadImages(any()),
        ).thenAnswer((_) async => Right(capture));
        final c = container();
        final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
        c.listen(provider, (_, _) {});
        final before = c.read(dataRevisionProvider(DataTopic.materialBills));
        await c.read(provider.notifier).pick();

        await c
            .read(provider.notifier)
            .submit(projectId: projectId, vendorId: vendorId);

        final upload =
            verify(() => captures.uploadImages(captureAny())).captured.single
                as CaptureUpload;
        expect(upload.files.map((f) => f.fileName), ['page1.jpg', 'page2.png']);
        expect(upload.files.first.contentType, 'image/jpeg');
        expect(upload.target, CaptureTarget.materialBill);
        expect(upload.projectId, projectId);
        expect(upload.vendorId, vendorId);
        expect(c.read(provider).upload.result, capture);
        expect(
          c.read(dataRevisionProvider(DataTopic.materialBills)),
          before + 1,
        );
      },
    );

    test('PDFs go to the PDF endpoint', () async {
      picker.files = [_file('bill.pdf', 'application/pdf')];
      when(
        () => captures.uploadPdfs(any()),
      ).thenAnswer((_) async => Right(capture));
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.pdf);
      c.listen(provider, (_, _) {});
      await c.read(provider.notifier).pick();

      await c.read(provider.notifier).submit();

      verify(() => captures.uploadPdfs(any())).called(1);
      verifyNever(() => captures.uploadImages(any()));
    });

    test('a failed upload keeps the files and the failure', () async {
      const failure = Failure.businessRule(
        message: 'Only images (jpeg, png, webp, heic) are accepted here.',
      );
      when(
        () => captures.uploadImages(any()),
      ).thenAnswer((_) async => const Left(failure));
      final c = container();
      final provider = fileCaptureControllerProvider(FileCaptureKind.photos);
      c.listen(provider, (_, _) {});
      final before = c.read(dataRevisionProvider(DataTopic.materialBills));
      await c.read(provider.notifier).pick();

      await c.read(provider.notifier).submit();

      expect(c.read(provider).upload.failure, failure);
      expect(c.read(provider).files, hasLength(2));
      expect(c.read(dataRevisionProvider(DataTopic.materialBills)), before);
    });

    test('captureFromCamera appends a photo for Photos mode only', () async {
      final c = container();
      final photos = fileCaptureControllerProvider(FileCaptureKind.photos);
      final pdfs = fileCaptureControllerProvider(FileCaptureKind.pdf);
      c
        ..listen(photos, (_, _) {})
        ..listen(pdfs, (_, _) {});

      await c.read(photos.notifier).captureFromCamera();
      await c.read(pdfs.notifier).captureFromCamera();

      expect(camera.calls, 1);
      expect(c.read(photos).files.map((f) => f.fileName), ['camera.jpg']);
      expect(c.read(pdfs).files, isEmpty);
    });
  });
}
