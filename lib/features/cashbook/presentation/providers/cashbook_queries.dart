import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cashbook_queries.g.dart';

// Read state for the cashbook screens. Riverpod 3 retries failed providers
// by default; money screens must not hammer the API (`wiring.md`), so every
// read opts out and the screen offers Retry.

/// Returns the value or rethrows the [Failure] as the provider's error.
T cashbookValue<T>(Either<Failure, T> result) => result.fold(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
  (value) => value,
);

/// The cashbook of one period and account (`GET /cashbook`).
@Riverpod(retry: noAutoRetry)
Future<Cashbook> cashbook(Ref ref, CashbookPeriod period) async {
  ref.watch(ledgerRevisionProvider);
  return cashbookValue(await ref.watch(getCashbookProvider).call(period));
}

/// Every cash account with its current balance (`GET /cash-accounts`).
@Riverpod(retry: noAutoRetry)
Future<List<CashAccount>> cashbookAccounts(Ref ref) async {
  ref.watch(ledgerRevisionProvider);
  return cashbookValue(
    await ref.watch(getCashAccountsProvider).call(const NoParams()),
  );
}
