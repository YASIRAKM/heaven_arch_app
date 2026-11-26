import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_unwrap.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_lookup_providers.g.dart';

/// The business's first day of the payroll week, for the generate form.
@Riverpod(retry: noAutoRetry)
Future<PayrollWeekDay> payrollWeekConvention(Ref ref) async {
  final result = await ref
      .watch(getPayrollWeekConventionProvider)
      .call(const NoParams());
  return unwrapPayrollResult(result);
}

/// Active employees for payroll forms: the first page at the API's maximum
/// size (200). Larger crews need a searchable picker (follow-up).
@Riverpod(retry: noAutoRetry)
Future<List<PayrollEmployeeOption>> payrollEmployeeOptions(Ref ref) async {
  final result = await ref
      .watch(listPayrollEmployeeOptionsProvider)
      .call(const PageRequest(pageSize: PageRequest.maxPageSize));
  return unwrapPayrollResult(result).items;
}

/// Accounts a payment can be paid from, for the mark-paid form.
@Riverpod(retry: noAutoRetry)
Future<List<PayrollCashAccount>> payrollCashAccounts(Ref ref) async {
  final result = await ref
      .watch(listPayrollCashAccountsProvider)
      .call(const NoParams());
  return unwrapPayrollResult(result);
}
