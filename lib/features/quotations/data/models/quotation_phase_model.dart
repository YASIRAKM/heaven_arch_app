import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_line_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_wire_enums.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';

part 'quotation_phase_model.freezed.dart';
part 'quotation_phase_model.g.dart';

/// Wire shape of `QuotationPhaseDto`.
@freezed
abstract class QuotationPhaseModel with _$QuotationPhaseModel {
  const factory QuotationPhaseModel({
    required String id,
    required String name,
    @QuotationPhaseKindConverter() required QuotationPhaseKind kind,
    required int sortOrder,
    @DecimalConverter() required Decimal laborSubtotal,
    @DecimalConverter() required Decimal materialSubtotal,
    @DecimalConverter() required Decimal subtotal,
    required List<QuotationLineModel> lines,
  }) = _QuotationPhaseModel;

  const QuotationPhaseModel._();

  factory QuotationPhaseModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationPhaseModelFromJson(json);

  QuotationPhase toEntity() => QuotationPhase(
    id: id,
    name: name,
    kind: kind,
    sortOrder: sortOrder,
    laborSubtotal: laborSubtotal,
    materialSubtotal: materialSubtotal,
    subtotal: subtotal,
    lines: [for (final line in lines) line.toEntity()],
  );
}
