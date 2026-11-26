import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_unwrap.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_run_detail_controller.g.dart';

/// One run with its payment lines, read by id from the route.
@Riverpod(retry: noAutoRetry)
class PayrollRunDetailController extends _$PayrollRunDetailController {
  @override
  Future<PayrollRunDetail> build(String runId) async {
    final result = await ref.watch(getPayrollRunProvider).call(runId);
    return unwrapPayrollResult(result);
  }
}
