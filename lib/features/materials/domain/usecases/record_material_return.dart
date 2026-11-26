import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

final class RecordMaterialReturnParams {
  const RecordMaterialReturnParams({
    required this.billId,
    required this.input,
    this.idempotencyKey,
  });

  final String billId;
  final MaterialReturnInput input;
  final IdempotencyKey? idempotencyKey;
}

/// Records goods returned after posting (Owner, Administrator).
final class RecordMaterialReturn
    implements UseCase<MaterialBill, RecordMaterialReturnParams> {
  const RecordMaterialReturn(this.repository);

  final MaterialBillRepository repository;

  @override
  FutureEither<MaterialBill> call(RecordMaterialReturnParams params) =>
      repository.recordReturn(
        params.billId,
        params.input,
        idempotencyKey: params.idempotencyKey,
      );
}
