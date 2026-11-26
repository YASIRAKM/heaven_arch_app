import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotation_line_draft.freezed.dart';

/// One line as the user enters it (API `QuotationLineRequest`). Either amount
/// may be zero; the server computes the line total.
@freezed
abstract class QuotationLineDraft with _$QuotationLineDraft {
  const factory QuotationLineDraft({
    required String itemNo,
    required String description,
    required Decimal laborAmount,
    required Decimal materialAmount,
    required int sortOrder,
  }) = _QuotationLineDraft;
}
