import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/update_quotation.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late UpdateQuotation useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = UpdateQuotation(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, Quotation>(quotation());
    when(
      () => repository.updateQuotation(quotationId, draft()),
    ).thenAnswer((_) async => expected);

    final result = await useCase(
      UpdateQuotationParams(quotationId: quotationId, draft: draft()),
    );

    expect(result, same(expected));
    verify(() => repository.updateQuotation(quotationId, draft())).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.updateQuotation(quotationId, draft()),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(
      UpdateQuotationParams(quotationId: quotationId, draft: draft()),
    );

    expect(result.getLeft().toNullable(), failure);
  });
}
