import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotation_line.freezed.dart';

/// One numbered item of a saved quotation phase. Amounts are server values.
@freezed
abstract class QuotationLine with _$QuotationLine {
  const factory QuotationLine({
    required String id,
    required String itemNo,
    required String description,
    required Decimal laborAmount,
    required Decimal materialAmount,
    required Decimal lineTotal,
    required int sortOrder,
  }) = _QuotationLine;
}
