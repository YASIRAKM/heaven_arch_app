import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

/// Creates a draft bill from manual entry. Not idempotent: never auto-retried.
final class CreateMaterialBill
    implements UseCase<MaterialBill, MaterialBillInput> {
  const CreateMaterialBill(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(MaterialBillInput params) =>
      repository.createBill(params);
}
