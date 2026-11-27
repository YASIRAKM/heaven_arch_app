import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/party_search_params.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'advances_queries.g.dart';

// Read state for the advances screens. Riverpod 3 retries failed providers
// forever by default; money screens must not hammer the API (`wiring.md`),
// so every read opts out and the screen offers Retry.

/// Returns the value or rethrows the [Failure] as the provider's error.
T advanceValue<T>(Either<Failure, T> result) => result.fold(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
  (value) => value,
);

@Riverpod(retry: noAutoRetry)
Future<List<ClientAdvance>> clientAdvances(Ref ref, String projectId) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(listClientAdvancesProvider).call(projectId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<AdvanceProjectSummary> advanceProjectSummary(
  Ref ref,
  String projectId,
) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(getAdvanceProjectSummaryProvider).call(projectId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<List<EmployeeAdvance>> employeeAdvances(
  Ref ref,
  String employeeId,
) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(listEmployeeAdvancesProvider).call(employeeId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<AdvanceEmployee> advanceEmployee(Ref ref, String employeeId) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(getAdvanceEmployeeProvider).call(employeeId),
  );
}

@Riverpod(retry: noAutoRetry)
Future<Paged<AdvanceProject>> advanceProjects(
  Ref ref,
  PartySearchParams params,
) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(searchAdvanceProjectsProvider).call(params),
  );
}

@Riverpod(retry: noAutoRetry)
Future<Paged<AdvanceEmployee>> advanceEmployees(
  Ref ref,
  PartySearchParams params,
) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(searchAdvanceEmployeesProvider).call(params),
  );
}

/// Every cash account, including inactive ones so historical receipts and
/// advances still resolve their account name.
@Riverpod(retry: noAutoRetry)
Future<List<CashAccountOption>> allCashAccounts(Ref ref) async {
  ref.watch(ledgerRevisionProvider);
  return advanceValue(
    await ref.watch(listCashAccountsProvider).call(const NoParams()),
  );
}

/// Active cash, bank and UPI accounts (Owner, Admin).
@Riverpod(retry: noAutoRetry)
Future<List<CashAccountOption>> cashAccounts(Ref ref) async {
  final all = await ref.watch(allCashAccountsProvider.future);
  return [
    for (final a in all)
      if (a.isActive) a,
  ];
}
