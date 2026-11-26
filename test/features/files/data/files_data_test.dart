import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/features/files/data/datasources/api_link_resolver.dart';
import 'package:heavens_architecture/features/files/data/datasources/files_remote_data_source.dart';
import 'package:heavens_architecture/features/files/data/models/file_info_model.dart';
import 'package:heavens_architecture/features/files/data/repositories/files_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/file_fakes.dart';
import '../../../helpers/mocks.dart';
import '../fixtures/files_fixtures.dart';

class _MockRemote extends Mock implements FilesRemoteDataSource {}

void main() {
  group('FileInfoModel', () {
    test('reads the example payload into the entity, dropping the url', () {
      final model = FileInfoModel.fromJson(fileInfoJson());

      expect(model.toEntity(), planInfo);
      expect(model.url, startsWith('/api/v1/files/'));
    });

    test('round-trips through toJson', () {
      final model = FileInfoModel.fromJson(fileInfoJson());

      expect(FileInfoModel.fromJson(model.toJson()).toJson(), model.toJson());
    });

    test('accepts a null page count and owner', () {
      final json = fileInfoJson()
        ..['pageCount'] = null
        ..['ownerId'] = null;

      final info = FileInfoModel.fromJson(json).toEntity();

      expect(info.pageCount, isNull);
      expect(info.ownerId, isNull);
    });
  });

  group('ApiLinkResolver', () {
    const resolver = ApiLinkResolver('http://localhost:5020/api/v1/');

    test('resolves a server-relative signed link against the API host', () {
      expect(
        resolver.resolve('/api/v1/files/$fileId?token=abc%2Bdef').toString(),
        'http://localhost:5020/api/v1/files/$fileId?token=abc%2Bdef',
      );
    });

    test('keeps an absolute link', () {
      expect(
        resolver.resolve('https://cdn.example/x.pdf').toString(),
        'https://cdn.example/x.pdf',
      );
    });

    test('rejects an empty link as a malformed response', () {
      expect(() => resolver.resolve(' '), throwsA(isA<ServerException>()));
    });
  });

  group('FilesRemoteDataSourceImpl', () {
    late MockApiClient client;

    setUp(() => client = MockApiClient());

    test('getInfo calls files/{id}/info', () async {
      when(
        () => client.get<Object>(any()),
      ).thenAnswer(
        (_) async => {'data': fileInfoJson(), 'meta': <String, Object?>{}},
      );

      final model = await FilesRemoteDataSourceImpl(client).getInfo(fileId);

      expect(model.originalFileName, 'plan.pdf');
      verify(() => client.get<Object>('files/$fileId/info')).called(1);
    });

    test('download fetches files/{id} as bytes', () async {
      when(
        () => client.getBytes(
          any(),
          fallbackFileName: any(named: 'fallbackFileName'),
        ),
      ).thenAnswer((_) async => planPdf);

      final file = await FilesRemoteDataSourceImpl(client).download(fileId);

      expect(file, planPdf);
      verify(
        () =>
            client.getBytes('files/$fileId', fallbackFileName: 'file-$fileId'),
      ).called(1);
    });

    test('downloadShared encodes the token', () async {
      when(
        () => client.getBytes(
          any(),
          fallbackFileName: any(named: 'fallbackFileName'),
        ),
      ).thenAnswer((_) async => planPdf);

      await FilesRemoteDataSourceImpl(client).downloadShared('a/b c');

      verify(
        () => client.getBytes(
          'shared/a%2Fb%20c',
          fallbackFileName: 'shared-file',
        ),
      ).called(1);
    });
  });

  group('FilesRepositoryImpl', () {
    late _MockRemote remote;
    late FakeFileSaver saver;
    late FakeExternalLinkLauncher launcher;
    late FilesRepositoryImpl repository;

    setUp(() {
      remote = _MockRemote();
      saver = FakeFileSaver(result: Uri.parse('file:///tmp/plan.pdf'));
      launcher = FakeExternalLinkLauncher();
      repository = FilesRepositoryImpl(
        remote: remote,
        saver: saver,
        launcher: launcher,
        links: const ApiLinkResolver('http://localhost:5020/api/v1/'),
      );
    });

    test('getFileInfo returns the entity', () async {
      when(
        () => remote.getInfo(fileId),
      ).thenAnswer((_) async => FileInfoModel.fromJson(fileInfoJson()));

      final result = await repository.getFileInfo(fileId);

      expect(result.getRight().toNullable(), planInfo);
    });

    test('saveFile downloads and saves the bytes', () async {
      when(() => remote.download(fileId)).thenAnswer((_) async => planPdf);

      final result = await repository.saveFile(fileId);

      expect(result.getRight().toNullable(), Uri.parse('file:///tmp/plan.pdf'));
      expect(saver.saved, [planPdf]);
    });

    test('openFile opens a freshly fetched absolute link', () async {
      when(
        () => remote.getInfo(fileId),
      ).thenAnswer((_) async => FileInfoModel.fromJson(fileInfoJson()));

      final result = await repository.openFile(fileId);

      expect(result.isRight(), isTrue);
      expect(
        launcher.opened.single.toString(),
        'http://localhost:5020/api/v1/files/$fileId?token=abc%2Bdef',
      );
      verify(() => remote.getInfo(fileId)).called(1);
    });

    test(
      'saveSharedFile maps a revoked share (404) to NotFoundFailure',
      () async {
        when(() => remote.downloadShared('tok')).thenThrow(
          const ServerException(
            'Gone',
            statusCode: 404,
            code: ApiErrorCodes.notFound,
          ),
        );

        final result = await repository.saveSharedFile('tok');

        expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
        expect(saver.saved, isEmpty);
      },
    );

    test('a device save error becomes FileAccessFailure', () async {
      when(() => remote.download(fileId)).thenAnswer((_) async => planPdf);
      final failing = FilesRepositoryImpl(
        remote: remote,
        saver: _ThrowingSaver(),
        launcher: launcher,
        links: const ApiLinkResolver('http://localhost:5020/api/v1/'),
      );

      final result = await failing.saveFile(fileId);

      expect(result.getLeft().toNullable(), isA<FileAccessFailure>());
    });

    test('a network error becomes NetworkFailure', () async {
      when(
        () => remote.getInfo(fileId),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getFileInfo(fileId);

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });

    test('a 403 becomes ForbiddenFailure', () async {
      when(() => remote.getInfo(fileId)).thenThrow(
        const ServerException(
          'No',
          statusCode: 403,
          code: ApiErrorCodes.forbidden,
        ),
      );

      final result = await repository.getFileInfo(fileId);

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });
}

/// A saver whose platform call fails, as `PlatformFileSaver` reports it.
final class _ThrowingSaver implements FileSaver {
  @override
  Future<Uri?> save(DownloadedFile file) async =>
      throw const FileAccessException('disk full');
}
