import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/data/models/wire_enum.dart';
import 'package:heavens_architecture/features/reports/domain/entities/cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';

part 'cashbook_report_model.freezed.dart';
part 'cashbook_report_model.g.dart';

/// Wire form of `CashbookReportDto`: `{ meta, cashbook }`.
@freezed
abstract class CashbookReportModel with _$CashbookReportModel {
  const factory CashbookReportModel({
    required ReportMetaModel meta,
    required CashbookModel cashbook,
  }) = _CashbookReportModel;

  const CashbookReportModel._();

  factory CashbookReportModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookReportModelFromJson(json);

  CashbookReport toEntity() => CashbookReport(
    meta: meta.toEntity(),
    opening: cashbook.opening,
    inflows: cashbook.inflows,
    outflows: cashbook.outflows,
    closing: cashbook.closing,
    rule: cashbook.rule,
    accounts: [for (final account in cashbook.accounts) account.toEntity()],
    entries: [for (final entry in cashbook.entries) entry.toEntity()],
    accountId: cashbook.accountId,
  );
}

/// Wire form of `CashbookDto`.
@freezed
abstract class CashbookModel with _$CashbookModel {
  const factory CashbookModel({
    @DateOnlyConverter() required DateTime from,
    @DateOnlyConverter() required DateTime to,
    @DecimalConverter() required Decimal opening,
    @DecimalConverter() required Decimal inflows,
    @DecimalConverter() required Decimal outflows,
    @DecimalConverter() required Decimal closing,
    required String rule,
    required List<CashbookAccountSummaryModel> accounts,
    required List<CashbookEntryModel> entries,
    String? accountId,
  }) = _CashbookModel;

  factory CashbookModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookModelFromJson(json);
}

/// Wire form of `CashbookAccountSummaryDto`.
@freezed
abstract class CashbookAccountSummaryModel with _$CashbookAccountSummaryModel {
  const factory CashbookAccountSummaryModel({
    required String accountId,
    required String name,
    required String type,
    @DecimalConverter() required Decimal opening,
    @DecimalConverter() required Decimal inflows,
    @DecimalConverter() required Decimal outflows,
    @DecimalConverter() required Decimal closing,
  }) = _CashbookAccountSummaryModel;

  const CashbookAccountSummaryModel._();

  factory CashbookAccountSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookAccountSummaryModelFromJson(json);

  CashbookAccountSummary toEntity() => CashbookAccountSummary(
    accountId: accountId,
    name: name,
    type: WireEnum.parse(
      CashAccountType.values,
      type,
      CashAccountType.unknown,
    ),
    opening: opening,
    inflows: inflows,
    outflows: outflows,
    closing: closing,
  );
}

/// Wire form of `CashbookEntryDto`.
@freezed
abstract class CashbookEntryModel with _$CashbookEntryModel {
  const factory CashbookEntryModel({
    required String id,
    @DateOnlyConverter() required DateTime entryDate,
    required String accountId,
    required String accountName,
    required String direction,
    @DecimalConverter() required Decimal amount,
    required String description,
    required String sourceType,
    required String sourceId,
    required String reconciliationState,
    required bool isReversed,
    String? projectId,
    String? reversesEntryId,
  }) = _CashbookEntryModel;

  const CashbookEntryModel._();

  factory CashbookEntryModel.fromJson(Map<String, dynamic> json) =>
      _$CashbookEntryModelFromJson(json);

  CashbookEntry toEntity() => CashbookEntry(
    id: id,
    entryDate: entryDate,
    accountId: accountId,
    accountName: accountName,
    direction: WireEnum.parse(
      CashDirection.values,
      direction,
      CashDirection.unknown,
    ),
    amount: amount,
    description: description,
    sourceType: sourceType,
    sourceId: sourceId,
    reconciliationState: WireEnum.parse(
      ReconciliationState.values,
      reconciliationState,
      ReconciliationState.unknown,
    ),
    isReversed: isReversed,
    projectId: projectId,
    reversesEntryId: reversesEntryId,
  );
}
