import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft_line.dart';
import 'package:heavens_architecture/features/materials/domain/entities/expense_kind.dart';

part 'capture_draft.freezed.dart';

/// `CaptureDraft`: the editable fields of a capture. OCR or transcript
/// output only ever fills a draft; a person reviews every value.
@freezed
abstract class CaptureDraft with _$CaptureDraft {
  const factory CaptureDraft({
    required String? vendorId,
    required String? vendorName,
    required String? projectId,
    required String? billNumber,
    required DateTime? date,
    required String? category,
    required Decimal freight,
    required Decimal loading,
    required Decimal otherCharges,
    required Decimal otherAdjustment,
    required Decimal rounding,
    required List<CaptureDraftLine> lines,
    required ExpenseKind? expenseKind,
    required String? expenseName,
    required Decimal? amount,
    required String? notes,
  }) = _CaptureDraft;
}
