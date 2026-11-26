import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

final class PostMaterialBillParams {
  const PostMaterialBillParams({
    required this.billId,
    required this.confirmedNetAmount,
    this.idempotencyKey,
  });

  final String billId;

  /// The net the user confirmed; the server rejects it unless it matches.
  final Decimal confirmedNetAmount;
  final IdempotencyKey? idempotencyKey;
}

/// Posts a bill: vendor payable up, project material cost. Not a payment.
final class PostMaterialBill
    implements UseCase<MaterialBill, PostMaterialBillParams> {
  const PostMaterialBill(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(PostMaterialBillParams params) =>
      repository.postBill(
        params.billId,
        confirmedNetAmount: params.confirmedNetAmount,
        idempotencyKey: params.idempotencyKey,
      );
}
