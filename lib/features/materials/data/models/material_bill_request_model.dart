import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_line_request_model.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';

part 'material_bill_request_model.freezed.dart';
part 'material_bill_request_model.g.dart';

/// `MaterialBillRequest` body for `POST` and `PUT /material-bills`.
@freezed
abstract class MaterialBillRequestModel with _$MaterialBillRequestModel {
  const factory MaterialBillRequestModel({
    required String? projectId,
    required String vendorId,
    required String billNumber,
    @DateOnlyConverter() required DateTime billDate,
    required String? category,
    required String? siteReference,
    @DecimalConverter() required Decimal freight,
    @DecimalConverter() required Decimal loading,
    @DecimalConverter() required Decimal otherCharges,
    @DecimalConverter() required Decimal otherAdjustment,
    @DecimalConverter() required Decimal rounding,
    required String? notes,
    required List<MaterialBillLineRequestModel> lines,
  }) = _MaterialBillRequestModel;

  factory MaterialBillRequestModel.fromInput(MaterialBillInput input) =>
      MaterialBillRequestModel(
        projectId: input.projectId,
        vendorId: input.vendorId,
        billNumber: input.billNumber.trim(),
        billDate: input.billDate,
        category: _blankToNull(input.category),
        siteReference: _blankToNull(input.siteReference),
        freight: input.freight,
        loading: input.loading,
        otherCharges: input.otherCharges,
        otherAdjustment: input.otherAdjustment,
        rounding: input.rounding,
        notes: _blankToNull(input.notes),
        lines: [
          for (final (index, line) in input.lines.indexed)
            MaterialBillLineRequestModel.fromInput(line, sortOrder: index + 1),
        ],
      );

  factory MaterialBillRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillRequestModelFromJson(json);
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
