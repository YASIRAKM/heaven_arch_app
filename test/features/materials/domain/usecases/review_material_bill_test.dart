import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/review_material_bill.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late ReviewMaterialBill useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = ReviewMaterialBill(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = 'bill-1';
    when(
      () => repository.reviewBill(params),
    ).thenAnswer((_) async => Right(bill));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), bill);
    verify(() => repository.reviewBill(params)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = 'bill-1';
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.reviewBill(params),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
