import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';

part 'cashbook.freezed.dart';

/// The cashbook for a period (`CashbookDto`). Every figure is the server's
/// (closing = opening + inflows − outflows, [rule]); the app shows them and
/// never adds them up.
@freezed
abstract class Cashbook with _$Cashbook {
  const factory Cashbook({
    required DateTime from,
    required DateTime to,
    required Decimal opening,
    required Decimal inflows,
    required Decimal outflows,
    required Decimal closing,
    required String rule,
    required List<CashbookAccountSummary> accounts,
    required List<CashbookEntry> entries,
    String? accountId,
  }) = _Cashbook;
}

/// One account's figures for the period (`CashbookAccountSummaryDto`).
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

/// One real cash or bank movement (`CashbookEntryDto`). [amount] is always
/// positive; [direction] says which way it moved. Entries are corrected by a
/// reversal from the source module, never edited.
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

  const CashbookEntry._();

  bool get isReconciled =>
      reconciliationState == ReconciliationState.reconciled;

  /// This entry reverses an earlier one.
  bool get isReversal => reversesEntryId != null;
}
