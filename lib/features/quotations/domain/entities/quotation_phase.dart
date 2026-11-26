import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';

part 'quotation_phase.freezed.dart';

/// A saved phase with its server-calculated subtotals.
@freezed
abstract class QuotationPhase with _$QuotationPhase {
  const factory QuotationPhase({
    required String id,
    required String name,
    required QuotationPhaseKind kind,
    required int sortOrder,
    required Decimal laborSubtotal,
    required Decimal materialSubtotal,
    required Decimal subtotal,
    required List<QuotationLine> lines,
  }) = _QuotationPhase;
}
