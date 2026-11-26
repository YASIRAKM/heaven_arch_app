import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/reject_quotation.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late RejectQuotation useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = RejectQuotation(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, Quotation>(quotation());
    when(
      () => repository.rejectQuotation(quotationId, 'Scope unclear'),
    ).thenAnswer((_) async => expected);

    final result = await useCase(
      const RejectQuotationParams(
        quotationId: quotationId,
        reason: 'Scope unclear',
      ),
    );

    expect(result, same(expected));
    verify(
      () => repository.rejectQuotation(quotationId, 'Scope unclear'),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.rejectQuotation(quotationId, 'Scope unclear'),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(
      const RejectQuotationParams(
        quotationId: quotationId,
        reason: 'Scope unclear',
      ),
    );

    expect(result.getLeft().toNullable(), failure);
  });
}
