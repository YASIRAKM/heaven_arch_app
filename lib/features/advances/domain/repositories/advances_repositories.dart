import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';

/// Client cash received against projects (`/projects/{id}/advances`).
abstract interface class ClientAdvancesRepository {
  FutureEither<List<ClientAdvance>> listClientAdvances(String projectId);

  /// Idempotent: [key] is sent as `Idempotency-Key`. Owner, Admin.
  FutureEither<ClientAdvance> recordClientAdvance({
    required String projectId,
    required ClientAdvanceDraft draft,
    required IdempotencyKey key,
  });

  FutureEither<Paged<AdvanceProject>> searchProjects({
    String? search,
    int page = 1,
  });

  FutureEither<AdvanceProjectSummary> getProjectSummary(String projectId);
}

/// Employee salary advances (`/employees/{id}/advances`). Owner, Admin.
abstract interface class EmployeeAdvancesRepository {
  FutureEither<List<EmployeeAdvance>> listEmployeeAdvances(String employeeId);

  /// Idempotent: [key] is sent as `Idempotency-Key`.
  FutureEither<EmployeeAdvance> payEmployeeAdvance({
    required String employeeId,
    required EmployeeAdvanceDraft draft,
    required IdempotencyKey key,
  });

  /// Not idempotent on the server; never retried automatically.
  FutureEither<EmployeeAdvance> cancelEmployeeAdvance({
    required String employeeId,
    required String advanceId,
    required String reason,
  });

  FutureEither<Paged<AdvanceEmployee>> searchEmployees({
    String? search,
    int page = 1,
  });

  FutureEither<AdvanceEmployee> getEmployee(String employeeId);
}

/// Accounts money can be received into or paid from (Owner, Admin).
// ignore: one_member_abstracts, a seam so the account list can be mocked.
abstract interface class CashAccountsRepository {
  FutureEither<List<CashAccountOption>> listCashAccounts();
}
