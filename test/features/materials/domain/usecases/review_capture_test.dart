import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_capture.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockCaptureRepository repository;
  late ReviewCapture useCase;

  setUp(() {
    repository = MockCaptureRepository();
    useCase = ReviewCapture(repository);
  });

  test('returns the repository result unchanged', () async {
    final params = ReviewCaptureParams(captureId: 'cap-1', fields: draft);
    when(
      () => repository.review('cap-1', draft),
    ).thenAnswer((_) async => Right(capture));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), capture);
    verify(() => repository.review('cap-1', draft)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    final params = ReviewCaptureParams(captureId: 'cap-1', fields: draft);
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.review('cap-1', draft),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
