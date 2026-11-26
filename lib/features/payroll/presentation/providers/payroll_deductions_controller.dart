import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_unwrap.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_deductions_controller.g.dart';

/// One page of payroll deductions, newest date first.
@Riverpod(retry: noAutoRetry)
class PayrollDeductionsController extends _$PayrollDeductionsController {
  @override
  Future<Paged<PayrollDeduction>> build(int page) async {
    final result = await ref
        .watch(listPayrollDeductionsProvider)
        .call(ListPayrollDeductionsParams(page: PageRequest(page: page)));
    return unwrapPayrollResult(result);
  }
}
