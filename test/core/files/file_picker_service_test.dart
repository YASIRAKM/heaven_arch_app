import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';

PickedPlatformFile _file(String name, {String? mimeType, List<int>? bytes}) => (
  name: name,
  mimeType: mimeType,
  readBytes: () async => Uint8List.fromList(bytes ?? [1, 2, 3]),
);

void main() {
  group('PlatformFilePickerService', () {
    test('returns the picked file as an upload with its bytes', () async {
      final service = PlatformFilePickerService(
        pick: ({extensions}) async => [
          _file('bill.pdf', mimeType: 'application/pdf', bytes: [9, 8]),
        ],
      );

      final files = await service.pickFiles();

      expect(files, hasLength(1));
      expect(files.single.fileName, 'bill.pdf');
      expect(files.single.bytes, [9, 8]);
      expect(files.single.contentType, 'application/pdf');
      expect(files.single.fieldName, 'files');
    });

    test('falls back to the extension when the platform has no type', () async {
      final service = PlatformFilePickerService(
        pick: ({extensions}) async => [_file('site.JPG')],
      );

      final files = await service.pickFiles();

      expect(files.single.contentType, 'image/jpeg');
    });

    test('passes the kind as allowed extensions', () async {
      List<String>? asked;
      final service = PlatformFilePickerService(
        pick: ({extensions}) async {
          asked = extensions;
          return const [];
        },
      );

      await service.pickFiles(kind: PickableFileKind.pdf);

      expect(asked, ['pdf']);
    });

    test('asks for any file when the kind is any', () async {
      List<String>? asked = ['x'];
      final service = PlatformFilePickerService(
        pick: ({extensions}) async {
          asked = extensions;
          return const [];
        },
      );

      await service.pickFiles();

      expect(asked, isNull);
    });

    test('keeps only the first file unless several are allowed', () async {
      final service = PlatformFilePickerService(
        pick: ({extensions}) async => [_file('a.png'), _file('b.png')],
      );

      final one = await service.pickFiles();
      final many = await service.pickFiles(
        allowMultiple: true,
        fieldName: 'Files',
      );

      expect(one.map((f) => f.fileName), ['a.png']);
      expect(many.map((f) => f.fileName), ['a.png', 'b.png']);
      expect(many.map((f) => f.fieldName), everyElement('Files'));
    });

    test('returns an empty list when the user cancels', () async {
      final service = PlatformFilePickerService(
        pick: ({extensions}) async => const [],
      );

      expect(await service.pickFiles(), isEmpty);
    });

    test('throws FileAccessException when the plugin fails', () async {
      final service = PlatformFilePickerService(
        pick: ({extensions}) async => throw StateError('no activity'),
      );

      await expectLater(
        service.pickFiles(),
        throwsA(isA<FileAccessException>()),
      );
    });

    test('throws FileAccessException when a file cannot be read', () async {
      final service = PlatformFilePickerService(
        pick: ({extensions}) async => [
          (
            name: 'gone.pdf',
            mimeType: null,
            readBytes: () async => throw StateError('deleted'),
          ),
        ],
      );

      await expectLater(
        service.pickFiles(),
        throwsA(isA<FileAccessException>()),
      );
    });
  });
}
