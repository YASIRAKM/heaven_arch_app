import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/capture_images.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockCaptureRepository repository;
  late CaptureImages useCase;

  setUp(() {
    repository = MockCaptureRepository();
    useCase = CaptureImages(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = CaptureUpload(files: []);
    when(
      () => repository.uploadImages(params),
    ).thenAnswer((_) async => Right(capture));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), capture);
    verify(() => repository.uploadImages(params)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = CaptureUpload(files: []);
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.uploadImages(params),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
