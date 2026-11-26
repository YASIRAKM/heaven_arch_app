import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_captures.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockCaptureRepository repository;
  late GetCaptures useCase;

  setUp(() {
    repository = MockCaptureRepository();
    useCase = GetCaptures(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = CaptureQuery();
    when(
      () => repository.getCaptures(params),
    ).thenAnswer((_) async => Right(pagedCaptures));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), pagedCaptures);
    verify(() => repository.getCaptures(params)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = CaptureQuery();
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.getCaptures(params),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
