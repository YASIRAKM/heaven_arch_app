import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/submit_quotation.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late SubmitQuotation useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = SubmitQuotation(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, Quotation>(quotation());
    when(
      () => repository.submitQuotation(quotationId),
    ).thenAnswer((_) async => expected);

    final result = await useCase(quotationId);

    expect(result, same(expected));
    verify(() => repository.submitQuotation(quotationId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.submitQuotation(quotationId),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(quotationId);

    expect(result.getLeft().toNullable(), failure);
  });
}
