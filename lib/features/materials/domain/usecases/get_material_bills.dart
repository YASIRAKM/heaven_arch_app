import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

/// Lists bills, newest bill date first (`GET /material-bills`).
final class GetMaterialBills
    implements UseCase<Paged<MaterialBill>, MaterialBillQuery> {
  const GetMaterialBills(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<Paged<MaterialBill>> call(MaterialBillQuery params) =>
      repository.getBills(params);
}
