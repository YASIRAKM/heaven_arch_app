import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/approve_quotation.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late ApproveQuotation useCase;

  setUp(() {
    repository = MockQuotationsRepository();
    useCase = ApproveQuotation(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = Right<Failure, Quotation>(quotation());
    when(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: IdempotencyKey('key-1'),
        notes: 'ok',
      ),
    ).thenAnswer((_) async => expected);

    final result = await useCase(
      ApproveQuotationParams(
        quotationId: quotationId,
        idempotencyKey: IdempotencyKey('key-1'),
        notes: 'ok',
      ),
    );

    expect(result, same(expected));
    verify(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: IdempotencyKey('key-1'),
        notes: 'ok',
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Quotation not found');
    when(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: IdempotencyKey('key-1'),
        notes: 'ok',
      ),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(
      ApproveQuotationParams(
        quotationId: quotationId,
        idempotencyKey: IdempotencyKey('key-1'),
        notes: 'ok',
      ),
    );

    expect(result.getLeft().toNullable(), failure);
  });
}
