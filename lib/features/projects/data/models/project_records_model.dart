import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';

/// Wire form of `QuotationSummaryDto`.
final class ProjectQuotationModel {
  const ProjectQuotationModel(this._quotation);

  factory ProjectQuotationModel.fromJson(Json json) => ProjectQuotationModel(
    ProjectQuotation(
      id: json.str('id'),
      quotationNumber: json.str('quotationNumber'),
      version: json.integer('version'),
      kind: json.readEnum('kind', QuotationKind.values, QuotationKind.unknown),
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

  final ProjectQuotation _quotation;

  Json toJson() => {
    'id': _quotation.id,
    'quotationNumber': _quotation.quotationNumber,
    'version': _quotation.version,
    'kind': enumToWire(_quotation.kind),
    'title': _quotation.title,
    'quotationDate': dateToJson(_quotation.quotationDate),
    'status': enumToWire(_quotation.status),
    'grandTotal': decimalToJson(_quotation.grandTotal),
    'approvedAtUtc': _quotation.approvedAtUtc?.toUtc().toIso8601String(),
  };

  ProjectQuotation toEntity() => _quotation;
}

/// The fields of `MaterialBillDto` the project workspace lists.
final class ProjectBillModel {
  const ProjectBillModel(this._bill);

  factory ProjectBillModel.fromJson(Json json) => ProjectBillModel(
    ProjectBill(
      id: json.str('id'),
      vendorName: json.str('vendorName'),
      billNumber: json.str('billNumber'),
      billDate: json.date('billDate'),
      category: json.strOrNull('category'),
      status: json.readEnum(
        'status',
        MaterialBillStatus.values,
        MaterialBillStatus.unknown,
      ),
      netAmount: json.decimal('netAmount'),
      netAfterReturns: json.decimal('netAfterReturns'),
    ),
  );

  final ProjectBill _bill;

  Json toJson() => {
    'id': _bill.id,
    'vendorName': _bill.vendorName,
    'billNumber': _bill.billNumber,
    'billDate': dateToJson(_bill.billDate),
    'category': _bill.category,
    'status': enumToWire(_bill.status),
    'netAmount': decimalToJson(_bill.netAmount),
    'netAfterReturns': decimalToJson(_bill.netAfterReturns),
  };

  ProjectBill toEntity() => _bill;
}

/// The fields of `SettlementDto` the project workspace shows.
final class ProjectSettlementModel {
  const ProjectSettlementModel(this._settlement);

  factory ProjectSettlementModel.fromJson(Json json) => ProjectSettlementModel(
    ProjectSettlement(
      id: json.strOrNull('id'),
      projectId: json.str('projectId'),
      settlementNumber: json.strOrNull('settlementNumber'),
      version: json.integer('version'),
      status: json.readEnum(
        'status',
        SettlementStatus.values,
        SettlementStatus.unknown,
      ),
      settlementDate: json.date('settlementDate'),
      contractValue: json.decimal('contractValue'),
      clientAdvances: json.decimal('clientAdvances'),
      totalProjectCost: json.decimal('totalProjectCost'),
      priorSettlements: json.decimal('priorSettlements'),
      netAmount: json.decimal('netAmount'),
      direction: json.readEnum(
        'direction',
        SettlementDirection.values,
        SettlementDirection.unknown,
      ),
      rule: json.str('rule'),
      finalizedAtUtc: json.utcOrNull('finalizedAtUtc'),
    ),
  );

  final ProjectSettlement _settlement;

  Json toJson() => {
    'id': _settlement.id,
    'projectId': _settlement.projectId,
    'settlementNumber': _settlement.settlementNumber,
    'version': _settlement.version,
    'status': enumToWire(_settlement.status),
    'settlementDate': dateToJson(_settlement.settlementDate),
    'contractValue': decimalToJson(_settlement.contractValue),
    'clientAdvances': decimalToJson(_settlement.clientAdvances),
    'totalProjectCost': decimalToJson(_settlement.totalProjectCost),
    'priorSettlements': decimalToJson(_settlement.priorSettlements),
    'netAmount': decimalToJson(_settlement.netAmount),
    'direction': enumToWire(_settlement.direction),
    'rule': _settlement.rule,
    'finalizedAtUtc': _settlement.finalizedAtUtc?.toUtc().toIso8601String(),
  };

  ProjectSettlement toEntity() => _settlement;
}
