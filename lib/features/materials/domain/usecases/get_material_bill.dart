import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

/// Loads one bill with lines, returns and attachments.
final class GetMaterialBill implements UseCase<MaterialBill, String> {
  const GetMaterialBill(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(String params) => repository.getBill(params);
}
