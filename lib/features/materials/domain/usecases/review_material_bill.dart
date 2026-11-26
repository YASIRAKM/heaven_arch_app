import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

/// Marks a draft bill as reviewed (Owner, Administrator, Site Supervisor).
final class ReviewMaterialBill implements UseCase<MaterialBill, String> {
  const ReviewMaterialBill(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(String params) =>
      repository.reviewBill(params);
}
