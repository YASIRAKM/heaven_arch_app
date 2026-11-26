import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/update_material_bill.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late UpdateMaterialBill useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = UpdateMaterialBill(repository);
  });

  test('returns the repository result unchanged', () async {
    final params = UpdateMaterialBillParams(billId: 'bill-1', input: billInput);
    when(
      () => repository.updateBill('bill-1', billInput),
    ).thenAnswer((_) async => Right(bill));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), bill);
    verify(() => repository.updateBill('bill-1', billInput)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    final params = UpdateMaterialBillParams(billId: 'bill-1', input: billInput);
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.updateBill('bill-1', billInput),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
