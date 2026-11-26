import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'cashbook_report.freezed.dart';

/// Real cash and bank movements over a period (`CashbookReportDto` with its
/// nested `CashbookDto`, flattened).
@freezed
abstract class CashbookReport with _$CashbookReport {
  const factory CashbookReport({
    required ReportMeta meta,
    required Decimal opening,
    required Decimal inflows,
    required Decimal outflows,
    required Decimal closing,
    required String rule,
    required List<CashbookAccountSummary> accounts,
    required List<CashbookEntry> entries,
    String? accountId,
  }) = _CashbookReport;
}

/// Opening, inflows, outflows and closing for one account.
@freezed
abstract class CashbookAccountSummary with _$CashbookAccountSummary {
  const factory CashbookAccountSummary({
    required String accountId,
    required String name,
    required CashAccountType type,
    required Decimal opening,
    required Decimal inflows,
    required Decimal outflows,
    required Decimal closing,
  }) = _CashbookAccountSummary;
}

/// One cash movement (`CashbookEntryDto`).
@freezed
abstract class CashbookEntry with _$CashbookEntry {
  const factory CashbookEntry({
    required String id,
    required DateTime entryDate,
    required String accountId,
    required String accountName,
    required CashDirection direction,
    required Decimal amount,
    required String description,
    required String sourceType,
    required String sourceId,
    required ReconciliationState reconciliationState,
    required bool isReversed,
    String? projectId,
    String? reversesEntryId,
  }) = _CashbookEntry;
}
