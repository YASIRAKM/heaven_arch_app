import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';

/// Cash, bank and UPI accounts (`/cash-accounts`, Owner and Administrator).
/// Create and update are not idempotent on the server and are never
/// retried automatically.
abstract interface class CashAccountsRepository {
  FutureEither<List<CashAccount>> listAccounts();

  FutureEither<CashAccount> createAccount(CashAccountDraft draft);

  FutureEither<CashAccount> updateAccount({
    required String accountId,
    required CashAccountDraft draft,
  });
}

/// The cashbook (`/cashbook`, Owner and Administrator).
abstract interface class CashbookRepository {
  FutureEither<Cashbook> getCashbook(CashbookPeriod period);

  /// Idempotent: [key] is sent as `Idempotency-Key`.
  FutureEither<CashbookEntry> addManualEntry({
    required ManualCashEntryDraft draft,
    required IdempotencyKey key,
  });

  /// Idempotent: [key] is sent as `Idempotency-Key`. Returns the outflow and
  /// the inflow the server posted.
  FutureEither<List<CashbookEntry>> transfer({
    required CashTransferDraft draft,
    required IdempotencyKey key,
  });

  /// Not idempotent; returns how many entries the server updated.
  FutureEither<int> reconcile({
    required List<String> entryIds,
    required bool reconciled,
  });
}
