import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/record_material_return.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late RecordMaterialReturn useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = RecordMaterialReturn(repository);
  });

  test('returns the repository result unchanged', () async {
    final params = RecordMaterialReturnParams(
      billId: 'bill-1',
      input: returnInput,
      idempotencyKey: IdempotencyKey('key-1'),
    );
    when(
      () => repository.recordReturn(
        'bill-1',
        returnInput,
        idempotencyKey: IdempotencyKey('key-1'),
      ),
    ).thenAnswer((_) async => Right(bill));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), bill);
    verify(
      () => repository.recordReturn(
        'bill-1',
        returnInput,
        idempotencyKey: IdempotencyKey('key-1'),
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    final params = RecordMaterialReturnParams(
      billId: 'bill-1',
      input: returnInput,
      idempotencyKey: IdempotencyKey('key-1'),
    );
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.recordReturn(
        'bill-1',
        returnInput,
        idempotencyKey: IdempotencyKey('key-1'),
      ),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
