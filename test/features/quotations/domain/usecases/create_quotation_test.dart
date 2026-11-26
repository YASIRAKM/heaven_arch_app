import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/create_quotation.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late CreateQuotation useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = CreateQuotation(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, Quotation>(quotation());
    when(
      () => repository.createQuotation(projectId, draft()),
    ).thenAnswer((_) async => expected);

    final result = await useCase(
      CreateQuotationParams(projectId: projectId, draft: draft()),
    );

    expect(result, same(expected));
    verify(() => repository.createQuotation(projectId, draft())).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.createQuotation(projectId, draft()),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(
      CreateQuotationParams(projectId: projectId, draft: draft()),
    );

    expect(result.getLeft().toNullable(), failure);
  });
}
