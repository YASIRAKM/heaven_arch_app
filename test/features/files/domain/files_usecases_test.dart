import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';
import 'package:heavens_architecture/features/files/domain/usecases/get_file_info.dart';
import 'package:heavens_architecture/features/files/domain/usecases/open_file.dart';
import 'package:heavens_architecture/features/files/domain/usecases/save_file.dart';
import 'package:heavens_architecture/features/files/domain/usecases/save_shared_file.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/files_fixtures.dart';

class _MockFilesRepository extends Mock implements FilesRepository {}

void main() {
  late _MockFilesRepository repository;
  const failure = Failure.notFound(message: 'Not found');

  setUp(() => repository = _MockFilesRepository());

  test('GetFileInfo returns the repository result', () async {
    when(
      () => repository.getFileInfo(fileId),
    ).thenAnswer((_) async => Right(planInfo));

    expect(
      await GetFileInfo(repository).call(fileId),
      Right<Failure, FileInfo>(planInfo),
    );
  });

  test('SaveFile returns the saved location', () async {
    final location = Uri.parse('file:///tmp/plan.pdf');
    when(
      () => repository.saveFile(fileId),
    ).thenAnswer((_) async => Right(location));

    expect(
      await SaveFile(repository).call(fileId),
      Right<Failure, Uri?>(location),
    );
  });

  test('OpenFile passes a failure through', () async {
    when(
      () => repository.openFile(fileId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await OpenFile(repository).call(fileId),
      const Left<Failure, void>(failure),
    );
  });

  test('SaveSharedFile returns the repository result', () async {
    when(
      () => repository.saveSharedFile('tok'),
    ).thenAnswer((_) async => const Right(null));

    expect(
      await SaveSharedFile(repository).call('tok'),
      const Right<Failure, Uri?>(null),
    );
  });
}
