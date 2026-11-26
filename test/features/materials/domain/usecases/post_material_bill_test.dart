import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/post_material_bill.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late PostMaterialBill useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = PostMaterialBill(repository);
  });

  test('returns the repository result unchanged', () async {
    final params = PostMaterialBillParams(
      billId: 'bill-1',
      confirmedNetAmount: Decimal.parse('5398'),
      idempotencyKey: IdempotencyKey('key-1'),
    );
    when(
      () => repository.postBill(
        'bill-1',
        confirmedNetAmount: Decimal.parse('5398'),
        idempotencyKey: IdempotencyKey('key-1'),
      ),
    ).thenAnswer((_) async => Right(bill));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), bill);
    verify(
      () => repository.postBill(
        'bill-1',
        confirmedNetAmount: Decimal.parse('5398'),
        idempotencyKey: IdempotencyKey('key-1'),
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    final params = PostMaterialBillParams(
      billId: 'bill-1',
      confirmedNetAmount: Decimal.parse('5398'),
      idempotencyKey: IdempotencyKey('key-1'),
    );
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.postBill(
        'bill-1',
        confirmedNetAmount: Decimal.parse('5398'),
        idempotencyKey: IdempotencyKey('key-1'),
      ),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
