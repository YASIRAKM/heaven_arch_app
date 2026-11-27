import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_async.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'employee_detail_controller.g.dart';

/// One employee, re-fetched from the id in the path.
@Riverpod(retry: noAutoRetry)
class EmployeeDetailController extends _$EmployeeDetailController {
  @override
  Future<Employee> build(String employeeId) async {
    ref.watch(ledgerRevisionProvider);
    return futureOf(await ref.watch(getEmployeeProvider).call(employeeId));
  }

  void refresh() => ref.invalidateSelf();
}
