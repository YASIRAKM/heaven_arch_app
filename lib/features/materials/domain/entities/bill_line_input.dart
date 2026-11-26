import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_line_input.freezed.dart';

/// One bill line as entered (`MaterialBillLineRequest` without the sort
/// order, which follows the list order). Quantity and rate must be zero or
/// greater; a zero rate is valid.
@freezed
abstract class BillLineInput with _$BillLineInput {
  const factory BillLineInput({
    required String itemName,
    required Decimal quantity,
    required String unit,
    required Decimal rate,
    @Default(false) bool isReturn,
  }) = _BillLineInput;
}
