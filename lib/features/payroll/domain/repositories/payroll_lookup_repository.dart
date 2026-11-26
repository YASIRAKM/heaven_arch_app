import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';

/// Read-only data the payroll forms need from other API modules
/// (`/employees`, `/cash-accounts`, `/business`).
abstract interface class PayrollLookupRepository {
  /// Active employees, one page at a time.
  FutureEither<Paged<PayrollEmployeeOption>> listActiveEmployees(
    PageRequest page,
  );

  FutureEither<List<PayrollCashAccount>> listCashAccounts();

  /// The business's configured first day of the payroll week.
  FutureEither<PayrollWeekDay> getWeekStartsOn();
}
