import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_counts.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_async.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'employee_counts_controller.g.dart';

/// Active and inactive totals for the directory metrics.
@Riverpod(retry: noAutoRetry)
class EmployeeCountsController extends _$EmployeeCountsController {
  @override
  Future<EmployeeCounts> build() async {
    ref.watch(ledgerRevisionProvider);
    final count = ref.watch(countEmployeesProvider);
    final results = await Future.wait([
      count(const EmployeeListQuery(isActive: true)),
      count(const EmployeeListQuery(isActive: false)),
    ]);
    final active = await futureOf(results[0]);
    final inactive = await futureOf(results[1]);
    return EmployeeCounts(active: active, inactive: inactive);
  }
}
