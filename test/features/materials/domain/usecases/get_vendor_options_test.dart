import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/get_vendor_options.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialLookupRepository repository;
  late GetVendorOptions useCase;

  setUp(() {
    repository = MockMaterialLookupRepository();
    useCase = GetVendorOptions(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = NoParams();
    when(
      () => repository.getVendors(),
    ).thenAnswer((_) async => const Right(vendors));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), vendors);
    verify(() => repository.getVendors()).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = NoParams();
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.getVendors(),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
