import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/attach_material_bill_files.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockMaterialBillRepository repository;
  late AttachMaterialBillFiles useCase;

  setUp(() {
    repository = MockMaterialBillRepository();
    useCase = AttachMaterialBillFiles(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = AttachMaterialBillFilesParams(billId: 'bill-1', files: []);
    when(
      () => repository.addAttachments('bill-1', const []),
    ).thenAnswer((_) async => Right(bill));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), bill);
    verify(() => repository.addAttachments('bill-1', const [])).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = AttachMaterialBillFilesParams(billId: 'bill-1', files: []);
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.addAttachments('bill-1', const []),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
