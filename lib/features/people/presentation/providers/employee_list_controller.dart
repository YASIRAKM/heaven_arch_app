import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_async.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'employee_list_controller.g.dart';

/// One page of the directory for [query]. The query comes from the URL, so
/// a filter, search or page change is a new family member and survives a
/// web refresh.
@Riverpod(retry: noAutoRetry)
class EmployeeListController extends _$EmployeeListController {
  @override
  Future<Paged<Employee>> build(EmployeeListQuery query) async {
    ref.watch(ledgerRevisionProvider);
    return futureOf(await ref.watch(getEmployeesProvider).call(query));
  }

  /// Reloads, keeping the current rows on screen while it runs.
  void refresh() => ref.invalidateSelf();
}
