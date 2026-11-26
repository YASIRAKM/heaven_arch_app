import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';

/// Lists active employees for payroll forms (`GET /employees?isActive=true`).
final class ListPayrollEmployeeOptions
    implements UseCase<Paged<PayrollEmployeeOption>, PageRequest> {
  const ListPayrollEmployeeOptions(this._repository);

  final PayrollLookupRepository _repository;

  @override
  FutureEither<Paged<PayrollEmployeeOption>> call(PageRequest params) =>
      _repository.listActiveEmployees(params);
}
