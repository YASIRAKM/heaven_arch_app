import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_json.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';

/// Wire form of `QuotationSummaryDto` inside a settlement.
final class SettlementQuotationModel {
  const SettlementQuotationModel(this._quotation);

  factory SettlementQuotationModel.fromJson(Json json) =>
      SettlementQuotationModel(
        SettlementQuotation(
          id: json.str('id'),
          quotationNumber: json.str('quotationNumber'),
          version: json.integer('version'),
          kind: json.readEnum(
            'kind',
            QuotationKind.values,
            QuotationKind.unknown,
          ),
          title: json.str('title'),
          quotationDate: json.date('quotationDate'),
          status: json.readEnum(
            'status',
            QuotationStatus.values,
            QuotationStatus.unknown,
          ),
          grandTotal: json.decimal('grandTotal'),
          approvedAtUtc: json.utcOrNull('approvedAtUtc'),
        ),
      );

  final SettlementQuotation _quotation;

  Json toJson() => {
    'id': _quotation.id,
    'quotationNumber': _quotation.quotationNumber,
    'version': _quotation.version,
    'kind': settlementEnumToWire(_quotation.kind),
    'title': _quotation.title,
    'quotationDate': DateOnly.format(_quotation.quotationDate),
    'status': settlementEnumToWire(_quotation.status),
    'grandTotal': decimalToJson(_quotation.grandTotal),
    'approvedAtUtc': _quotation.approvedAtUtc?.toUtc().toIso8601String(),
  };

  SettlementQuotation toEntity() => _quotation;
}

/// Wire form of `SettlementDto`. `id` and `settlementNumber` are null on
/// the preview.
final class SettlementModel {
  const SettlementModel(this._settlement);

  factory SettlementModel.fromJson(Json json) => SettlementModel(
    Settlement(
      id: json.strOrNull('id'),
      projectId: json.str('projectId'),
      projectName: json.str('projectName'),
      clientName: json.str('clientName'),
      settlementNumber: json.strOrNull('settlementNumber'),
      version: json.integer('version'),
      status: json.readEnum(
        'status',
        SettlementStatus.values,
        SettlementStatus.unknown,
      ),
      settlementDate: json.date('settlementDate'),
      approvedQuotations: json.decimal('approvedQuotations'),
      approvedVariations: json.decimal('approvedVariations'),
      contractValue: json.decimal('contractValue'),
      clientAdvances: json.decimal('clientAdvances'),
      materialCostNet: json.decimal('materialCostNet'),
      laborAllocated: json.decimal('laborAllocated'),
      siteExpenses: json.decimal('siteExpenses'),
      vehicleCosts: json.decimal('vehicleCosts'),
      totalProjectCost: json.decimal('totalProjectCost'),
      priorSettlements: json.decimal('priorSettlements'),
      netAmount: json.decimal('netAmount'),
      direction: json.readEnum(
        'direction',
        SettlementDirection.values,
        SettlementDirection.unknown,
      ),
      projectMargin: json.decimal('projectMargin'),
      rule: json.str('rule'),
      quotations: [
        for (final q in json.objects('quotations'))
          SettlementQuotationModel.fromJson(q).toEntity(),
      ],
      notes: json.strOrNull('notes'),
      certificateAttachmentId: json.strOrNull('certificateAttachmentId'),
      certificateUrl: json.strOrNull('certificateUrl'),
      finalizedByUserId: json.strOrNull('finalizedByUserId'),
      finalizedAtUtc: json.utcOrNull('finalizedAtUtc'),
      createdAtUtc: json.utcOrNull('createdAtUtc'),
    ),
  );

  final Settlement _settlement;

  Json toJson() {
    final s = _settlement;
    return {
      'id': s.id,
      'projectId': s.projectId,
      'projectName': s.projectName,
      'clientName': s.clientName,
      'settlementNumber': s.settlementNumber,
      'version': s.version,
      'status': settlementEnumToWire(s.status),
      'settlementDate': DateOnly.format(s.settlementDate),
      'approvedQuotations': decimalToJson(s.approvedQuotations),
      'approvedVariations': decimalToJson(s.approvedVariations),
      'contractValue': decimalToJson(s.contractValue),
      'clientAdvances': decimalToJson(s.clientAdvances),
      'materialCostNet': decimalToJson(s.materialCostNet),
      'laborAllocated': decimalToJson(s.laborAllocated),
      'siteExpenses': decimalToJson(s.siteExpenses),
      'vehicleCosts': decimalToJson(s.vehicleCosts),
      'totalProjectCost': decimalToJson(s.totalProjectCost),
      'priorSettlements': decimalToJson(s.priorSettlements),
      'netAmount': decimalToJson(s.netAmount),
      'direction': settlementEnumToWire(s.direction),
      'projectMargin': decimalToJson(s.projectMargin),
      'rule': s.rule,
      'quotations': [
        for (final q in s.quotations) SettlementQuotationModel(q).toJson(),
      ],
      'notes': s.notes,
      'certificateAttachmentId': s.certificateAttachmentId,
      'certificateUrl': s.certificateUrl,
      'finalizedByUserId': s.finalizedByUserId,
      'finalizedAtUtc': s.finalizedAtUtc?.toUtc().toIso8601String(),
      'createdAtUtc': s.createdAtUtc?.toUtc().toIso8601String(),
    };
  }

  Settlement toEntity() => _settlement;
}

/// `CreateSettlementRequest`. Blank notes are sent as null.
final class CreateSettlementRequestModel {
  const CreateSettlementRequestModel(this._draft);

  final CreateSettlementDraft _draft;

  Json toJson() {
    final notes = _draft.notes?.trim();
    final date = _draft.settlementDate;
    return {
      'settlementDate': date == null ? null : DateOnly.format(date),
      'notes': notes == null || notes.isEmpty ? null : notes,
    };
  }
}
