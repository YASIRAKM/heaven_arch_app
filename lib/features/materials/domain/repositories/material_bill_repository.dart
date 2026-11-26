import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';

/// `/material-bills`: Draft → Reviewed → Posted → (returns) | Voided.
/// The server owns totals, posting and ledgers; this only calls it.
abstract interface class MaterialBillRepository {
  FutureEither<Paged<MaterialBill>> getBills(MaterialBillQuery query);

  FutureEither<MaterialBill> getBill(String billId);

  FutureEither<MaterialBill> createBill(MaterialBillInput input);

  /// Draft or reviewed bills only; the server sends the bill back to Draft.
  FutureEither<MaterialBill> updateBill(String billId, MaterialBillInput input);

  FutureEither<MaterialBill> reviewBill(String billId);

  /// Idempotent: [confirmedNetAmount] must equal the server's net.
  FutureEither<MaterialBill> postBill(
    String billId, {
    required Decimal confirmedNetAmount,
    IdempotencyKey? idempotencyKey,
  });

  FutureEither<MaterialBill> voidBill(String billId, {required String reason});

  /// Idempotent. Posted bills only.
  FutureEither<MaterialBill> recordReturn(
    String billId,
    MaterialReturnInput input, {
    IdempotencyKey? idempotencyKey,
  });

  FutureEither<MaterialBill> addAttachments(
    String billId,
    List<CaptureFile> files,
  );
}
