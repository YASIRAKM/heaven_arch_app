import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/void_material_bill.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late VoidMaterialBill useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = VoidMaterialBill(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = VoidMaterialBillParams(
      billId: 'bill-1',
      reason: 'Duplicate',
    );
    when(
      () => repository.voidBill('bill-1', reason: 'Duplicate'),
    ).thenAnswer((_) async => Right(bill));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), bill);
    verify(() => repository.voidBill('bill-1', reason: 'Duplicate')).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = VoidMaterialBillParams(
      billId: 'bill-1',
      reason: 'Duplicate',
    );
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.voidBill('bill-1', reason: 'Duplicate'),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
