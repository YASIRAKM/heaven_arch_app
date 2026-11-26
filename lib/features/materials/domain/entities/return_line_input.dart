import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_line_input.freezed.dart';

/// `MaterialReturnLineRequest`: quantity must be greater than zero.
@freezed
abstract class ReturnLineInput with _$ReturnLineInput {
  const factory ReturnLineInput({
    required String itemName,
    required Decimal quantity,
    required String unit,
    required Decimal rate,
  }) = _ReturnLineInput;
}
