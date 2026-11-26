import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';

part 'cashbook_inputs.freezed.dart';

/// `CashbookQuery`: the period and optional account of `GET /cashbook`.
/// Null dates let the server apply its defaults (`DateRange.Resolve`).
@freezed
abstract class CashbookPeriod with _$CashbookPeriod {
  const factory CashbookPeriod({
    DateTime? from,
    DateTime? to,
    String? accountId,
  }) = _CashbookPeriod;
}

/// `ManualCashEntryRequest`: a manual movement such as bank charges or
/// interest. A null [projectId] leaves it unlinked.
@freezed
abstract class ManualCashEntryDraft with _$ManualCashEntryDraft {
  const factory ManualCashEntryDraft({
    required String accountId,
    required DateTime entryDate,
    required CashDirection direction,
    required Decimal amount,
    required String description,
    String? projectId,
  }) = _ManualCashEntryDraft;
}

/// `CashTransferRequest`: one outflow and one inflow between own accounts.
/// A blank [description] lets the server write "Transfer A → B".
@freezed
abstract class CashTransferDraft with _$CashTransferDraft {
  const factory CashTransferDraft({
    required String fromAccountId,
    required String toAccountId,
    required DateTime transferDate,
    required Decimal amount,
    String? description,
  }) = _CashTransferDraft;
}
