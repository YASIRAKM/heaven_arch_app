import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_unwrap.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_runs_controller.g.dart';

/// One page of payroll runs for a status filter, newest week first.
@Riverpod(retry: noAutoRetry)
class PayrollRunsController extends _$PayrollRunsController {
  @override
  Future<Paged<PayrollRun>> build(PayrollRunsQuery query) async {
    final result = await ref
        .watch(listPayrollRunsProvider)
        .call(
          ListPayrollRunsParams(
            page: PageRequest(page: query.page),
            status: query.filter.status,
          ),
        );
    return unwrapPayrollResult(result);
  }
}
