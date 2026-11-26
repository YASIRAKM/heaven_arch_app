import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';

/// The cashbook field checks the API's FluentValidation validators and
/// `DateRange.Resolve` make, mirrored for fast feedback
/// (`CashbookContracts.cs`, `Common/DateRange.cs`). The server still
/// decides. Field keys are the API's camelCase property names, so a form
/// shows them on the same field the server would.
abstract final class CashbookRules {
  static const accountNameMax = 100;
  static const descriptionMax = 300;
  static const reconcileMax = 500;

  /// `DateRange.Resolve`: `to − from` may not exceed 366 × 3 days.
  static const int maxRangeDays = 366 * 3;

  static final Decimal _openingLimit = Decimal.fromInt(1000000000);

  /// `CashAccountRequestValidator`.
  static ValidationFailure? account(CashAccountDraft draft) {
    final name = draft.name.trim();
    return _failure({
      if (name.isEmpty) 'name': "'Name' must not be empty.",
      if (name.length > accountNameMax)
        'name':
            "The length of 'Name' must be $accountNameMax characters "
            'or fewer.',
      if (draft.type == CashAccountType.unknown)
        'type': "'Type' has a range of values which does not include this.",
      if (draft.openingBalance < -_openingLimit ||
          draft.openingBalance > _openingLimit)
        'openingBalance':
            "'Opening Balance' must be between -1000000000 and 1000000000.",
    });
  }

  /// `ManualCashEntryRequestValidator`.
  static ValidationFailure? manualEntry(ManualCashEntryDraft draft) {
    final description = draft.description.trim();
    return _failure({
      if (draft.accountId.trim().isEmpty)
        'accountId': "'Account Id' must not be empty.",
      if (draft.direction == CashDirection.unknown)
        'direction':
            "'Direction' has a range of values which does not include this.",
      if (draft.amount <= Decimal.zero)
        'amount': "'Amount' must be greater than '0'.",
      if (description.isEmpty)
        'description': "'Description' must not be empty.",
      if (draft.description.length > descriptionMax)
        'description':
            "The length of 'Description' must be $descriptionMax characters "
            'or fewer.',
    });
  }

  /// `CashTransferRequestValidator`.
  static ValidationFailure? transfer(CashTransferDraft draft) {
    final from = draft.fromAccountId.trim();
    final to = draft.toAccountId.trim();
    return _failure({
      if (from.isEmpty) 'fromAccountId': "'From Account Id' must not be empty.",
      if (to.isEmpty)
        'toAccountId': "'To Account Id' must not be empty."
      else if (to == from)
        'toAccountId': 'Choose two different accounts.',
      if (draft.amount <= Decimal.zero)
        'amount': "'Amount' must be greater than '0'.",
      if ((draft.description?.length ?? 0) > descriptionMax)
        'description':
            "The length of 'Description' must be $descriptionMax characters "
            'or fewer.',
    });
  }

  /// `ReconcileRequestValidator`: 1 to 500 entry ids.
  static ValidationFailure? reconcile(List<String> entryIds) => _failure({
    if (entryIds.isEmpty) 'entryIds': "'Entry Ids' must not be empty.",
    if (entryIds.length > reconcileMax)
      'entryIds': 'Reconcile at most $reconcileMax entries at a time.',
  });

  /// `DateRange.Resolve`, for the dates the caller set. A missing date is
  /// the server's default and is not checked here.
  static ValidationFailure? period(CashbookPeriod period) {
    final from = period.from;
    final to = period.to;
    if (from == null || to == null) return null;
    final days = DateTime.utc(
      to.year,
      to.month,
      to.day,
    ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
    return _failure({
      if (days < 0) 'from': "'from' must be on or before 'to'.",
      if (days > maxRangeDays) 'to': 'Date range cannot exceed three years.',
    });
  }

  static ValidationFailure? _failure(Map<String, String> errors) =>
      errors.isEmpty
      ? null
      : ValidationFailure(
          message: errors.values.first,
          fields: {
            for (final MapEntry(:key, :value) in errors.entries) key: [value],
          },
        );
}
