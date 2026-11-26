import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'material_return_line.freezed.dart';

/// `MaterialReturnLineDto`.
@freezed
abstract class MaterialReturnLine with _$MaterialReturnLine {
  const factory MaterialReturnLine({
    required String itemName,
    required Decimal quantity,
    required String unit,
    required Decimal rate,
    required Decimal amount,
  }) = _MaterialReturnLine;
}
