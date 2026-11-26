import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/file_attachment.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_line.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return.dart';

part 'material_bill.freezed.dart';

/// `MaterialBillDto`. Every amount is calculated by the server:
/// net = gross + freight + loading + otherCharges − returnTotal
/// + otherAdjustment + rounding. List responses carry no returns or
/// attachments; the detail response does.
@freezed
abstract class MaterialBill with _$MaterialBill {
  const factory MaterialBill({
    required String id,
    required String? projectId,
    required String? projectName,
    required String vendorId,
    required String vendorName,
    required String billNumber,
    required DateTime billDate,
    required String? category,
    required String? siteReference,
    required CaptureMode captureMode,
    required MaterialBillStatus status,
    required Decimal grossAmount,
    required Decimal freight,
    required Decimal loading,
    required Decimal otherCharges,
    required Decimal returnTotal,
    required Decimal otherAdjustment,
    required Decimal rounding,
    required Decimal netAmount,
    required Decimal postedReturnTotal,
    required Decimal netAfterReturns,
    required String? notes,
    required String? sourceCaptureId,
    required DateTime? reviewedAtUtc,
    required DateTime? postedAtUtc,
    required DateTime? voidedAtUtc,
    required String? voidReason,
    required List<MaterialBillLine> lines,
    required List<MaterialReturn> returns,
    required List<FileAttachment> attachments,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
  }) = _MaterialBill;
}
