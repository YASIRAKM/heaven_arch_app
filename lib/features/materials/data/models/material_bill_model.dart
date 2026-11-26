import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/materials/data/models/file_attachment_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_line_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_return_model.dart';
import 'package:heavens_architecture/features/materials/data/models/materials_wire_enums.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';

part 'material_bill_model.freezed.dart';
part 'material_bill_model.g.dart';

/// `MaterialBillDto` on the wire. Enums stay as their PascalCase strings
/// here and are mapped in [toEntity].
@freezed
abstract class MaterialBillModel with _$MaterialBillModel {
  const factory MaterialBillModel({
    required String id,
    required String? projectId,
    required String? projectName,
    required String vendorId,
    required String vendorName,
    required String billNumber,
    @DateOnlyConverter() required DateTime billDate,
    required String? category,
    required String? siteReference,
    required String captureMode,
    required String status,
    @DecimalConverter() required Decimal grossAmount,
    @DecimalConverter() required Decimal freight,
    @DecimalConverter() required Decimal loading,
    @DecimalConverter() required Decimal otherCharges,
    @DecimalConverter() required Decimal returnTotal,
    @DecimalConverter() required Decimal otherAdjustment,
    @DecimalConverter() required Decimal rounding,
    @DecimalConverter() required Decimal netAmount,
    @DecimalConverter() required Decimal postedReturnTotal,
    @DecimalConverter() required Decimal netAfterReturns,
    required String? notes,
    required String? sourceCaptureId,
    @NullableUtcDateTimeConverter() required DateTime? reviewedAtUtc,
    @NullableUtcDateTimeConverter() required DateTime? postedAtUtc,
    @NullableUtcDateTimeConverter() required DateTime? voidedAtUtc,
    required String? voidReason,
    required List<MaterialBillLineModel> lines,
    required List<MaterialReturnModel> returns,
    required List<FileAttachmentModel> attachments,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    @UtcDateTimeConverter() required DateTime updatedAtUtc,
  }) = _MaterialBillModel;

  const MaterialBillModel._();

  factory MaterialBillModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillModelFromJson(json);

  MaterialBill toEntity() => MaterialBill(
    id: id,
    projectId: projectId,
    projectName: projectName,
    vendorId: vendorId,
    vendorName: vendorName,
    billNumber: billNumber,
    billDate: billDate,
    category: category,
    siteReference: siteReference,
    captureMode: MaterialsWireEnums.captureMode(captureMode),
    status: MaterialsWireEnums.billStatus(status),
    grossAmount: grossAmount,
    freight: freight,
    loading: loading,
    otherCharges: otherCharges,
    returnTotal: returnTotal,
    otherAdjustment: otherAdjustment,
    rounding: rounding,
    netAmount: netAmount,
    postedReturnTotal: postedReturnTotal,
    netAfterReturns: netAfterReturns,
    notes: notes,
    sourceCaptureId: sourceCaptureId,
    reviewedAtUtc: reviewedAtUtc,
    postedAtUtc: postedAtUtc,
    voidedAtUtc: voidedAtUtc,
    voidReason: voidReason,
    lines: [for (final line in lines) line.toEntity()],
    returns: [for (final r in returns) r.toEntity()],
    attachments: [for (final a in attachments) a.toEntity()],
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
