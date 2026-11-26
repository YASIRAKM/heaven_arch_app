import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

final class VoidMaterialBillParams {
  const VoidMaterialBillParams({required this.billId, required this.reason});

  final String billId;
  final String reason;
}

/// Voids a bill; a posted bill gets audited reversal entries on the server.
final class VoidMaterialBill
    implements UseCase<MaterialBill, VoidMaterialBillParams> {
  const VoidMaterialBill(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(VoidMaterialBillParams params) =>
      repository.voidBill(params.billId, reason: params.reason);
}
