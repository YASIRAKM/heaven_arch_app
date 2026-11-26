import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_draft_line_model.dart';
import 'package:heavens_architecture/features/materials/data/models/materials_wire_enums.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';

part 'capture_draft_model.freezed.dart';
part 'capture_draft_model.g.dart';

/// `CaptureDraft` on the wire, read in `CaptureDto` and sent in
/// `ReviewCaptureRequest.fields`.
@freezed
abstract class CaptureDraftModel with _$CaptureDraftModel {
  const factory CaptureDraftModel({
    required String? vendorId,
    required String? vendorName,
    required String? projectId,
    required String? billNumber,
    @NullableDateOnlyConverter() required DateTime? date,
    required String? category,
    @DecimalConverter() required Decimal freight,
    @DecimalConverter() required Decimal loading,
    @DecimalConverter() required Decimal otherCharges,
    @DecimalConverter() required Decimal otherAdjustment,
    @DecimalConverter() required Decimal rounding,
    required List<CaptureDraftLineModel> lines,
    required String? expenseKind,
    required String? expenseName,
    @NullableDecimalConverter() required Decimal? amount,
    required String? notes,
  }) = _CaptureDraftModel;

  const CaptureDraftModel._();

  factory CaptureDraftModel.fromJson(Map<String, dynamic> json) =>
      _$CaptureDraftModelFromJson(json);

  factory CaptureDraftModel.fromEntity(CaptureDraft draft) => CaptureDraftModel(
    vendorId: draft.vendorId,
    vendorName: draft.vendorName,
    projectId: draft.projectId,
    billNumber: draft.billNumber,
    date: draft.date,
    category: draft.category,
    freight: draft.freight,
    loading: draft.loading,
    otherCharges: draft.otherCharges,
    otherAdjustment: draft.otherAdjustment,
    rounding: draft.rounding,
    lines: [for (final l in draft.lines) CaptureDraftLineModel.fromEntity(l)],
    expenseKind: MaterialsWireEnums.expenseKindToWire(draft.expenseKind),
    expenseName: draft.expenseName,
    amount: draft.amount,
    notes: draft.notes,
  );

  CaptureDraft toEntity() => CaptureDraft(
    vendorId: vendorId,
    vendorName: vendorName,
    projectId: projectId,
    billNumber: billNumber,
    date: date,
    category: category,
    freight: freight,
    loading: loading,
    otherCharges: otherCharges,
    otherAdjustment: otherAdjustment,
    rounding: rounding,
    lines: [for (final l in lines) l.toEntity()],
    expenseKind: MaterialsWireEnums.expenseKind(expenseKind),
    expenseName: expenseName,
    amount: amount,
    notes: notes,
  );
}
