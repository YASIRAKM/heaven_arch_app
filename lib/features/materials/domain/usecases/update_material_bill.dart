import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

final class UpdateMaterialBillParams {
  const UpdateMaterialBillParams({required this.billId, required this.input});

  final String billId;
  final MaterialBillInput input;
}

/// Edits a draft or reviewed bill; the server returns it to Draft.
final class UpdateMaterialBill
    implements UseCase<MaterialBill, UpdateMaterialBillParams> {
  const UpdateMaterialBill(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(UpdateMaterialBillParams params) =>
      repository.updateBill(params.billId, params.input);
}
