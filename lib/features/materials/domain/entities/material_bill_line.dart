import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'material_bill_line.freezed.dart';

/// `MaterialBillLineDto`. [amount] is the server's quantity × rate.
@freezed
abstract class MaterialBillLine with _$MaterialBillLine {
  const factory MaterialBillLine({
    required String id,
    required String itemName,
    required Decimal quantity,
    required String unit,
    required Decimal rate,
    required Decimal amount,
    required bool isReturn,
    required int sortOrder,
  }) = _MaterialBillLine;
}
