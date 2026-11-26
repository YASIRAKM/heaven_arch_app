import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/file_fakes.dart';
import '../../helpers/mocks.dart';

void main() {
  late MockApiClient api;
  late FakeFileSaver saver;
  late ApiFileDownloader downloader;

  final pdf = DownloadedFile(
    fileName: 'Settlement-P-7.pdf',
    bytes: Uint8List.fromList([1, 2]),
    mimeType: 'application/pdf',
  );

  setUp(() {
    api = MockApiClient();
    saver = FakeFileSaver(result: Uri.file('/tmp/Settlement-P-7.pdf'));
    downloader = ApiFileDownloader(api: api, saver: saver);
  });

  test('fetches the bytes and saves them', () async {
    when(
      () => api.getBytes(
        'settlements/s-1/pdf',
        fallbackFileName: 'settlement.pdf',
      ),
    ).thenAnswer((_) async => pdf);

    final result = await downloader.downloadAndSave(
      'settlements/s-1/pdf',
      fallbackFileName: 'settlement.pdf',
    );

    expect(result, Right<Failure, Uri?>(Uri.file('/tmp/Settlement-P-7.pdf')));
    expect(saver.saved, [pdf]);
  });

  test('returns Right(null) when the user cancels the save', () async {
    saver.result = null;
    when(
      () =>
          api.getBytes(any(), fallbackFileName: any(named: 'fallbackFileName')),
    ).thenAnswer((_) async => pdf);

    final result = await downloader.downloadAndSave(
      'quotations/q-1/pdf',
      fallbackFileName: 'quotation.pdf',
    );

    expect(result, const Right<Failure, Uri?>(null));
  });

  test('maps a server error to its Failure and saves nothing', () async {
    when(
      () =>
          api.getBytes(any(), fallbackFileName: any(named: 'fallbackFileName')),
    ).thenThrow(
      const ServerException(
        'Settlement is not finalized.',
        statusCode: 409,
        code: 'INVALID_STATE',
      ),
    );

    final result = await downloader.downloadAndSave(
      'settlements/s-1/pdf',
      fallbackFileName: 'settlement.pdf',
    );

    expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    expect(saver.saved, isEmpty);
  });

  test('maps a save failure to FileAccessFailure', () async {
    when(
      () =>
          api.getBytes(any(), fallbackFileName: any(named: 'fallbackFileName')),
    ).thenAnswer((_) async => pdf);
    final failing = ApiFileDownloader(api: api, saver: _ThrowingSaver());

    final result = await failing.downloadAndSave(
      'payroll/runs/r-1/pdf',
      fallbackFileName: 'payroll.pdf',
    );

    expect(result.getLeft().toNullable(), isA<FileAccessFailure>());
  });
}

final class _ThrowingSaver implements FileSaver {
  @override
  Future<Uri?> save(DownloadedFile file) async =>
      throw const FileAccessException('disk full');
}
