import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_material_bills.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late GetMaterialBills useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = GetMaterialBills(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = MaterialBillQuery(search: 'MB');
    when(
      () => repository.getBills(params),
    ).thenAnswer((_) async => Right(pagedBills));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), pagedBills);
    verify(() => repository.getBills(params)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = MaterialBillQuery(search: 'MB');
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.getBills(params),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
