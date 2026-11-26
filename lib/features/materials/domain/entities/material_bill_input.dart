import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';

part 'material_bill_input.freezed.dart';

/// `MaterialBillRequest`: the fields a person enters for a draft bill. The
/// server calculates every total from these.
@freezed
abstract class MaterialBillInput with _$MaterialBillInput {
  const factory MaterialBillInput({
    required String? projectId,
    required String vendorId,
    required String billNumber,
    required DateTime billDate,
    required String? category,
    required String? siteReference,
    required Decimal freight,
    required Decimal loading,
    required Decimal otherCharges,
    required Decimal otherAdjustment,
    required Decimal rounding,
    required String? notes,
    required List<BillLineInput> lines,
  }) = _MaterialBillInput;
}
