import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Cancels an unpaid payment line with a reason
/// (`POST /payroll/payments/{paymentId}/cancel`).
final class CancelPayrollPayment
    implements UseCase<PayrollPayment, CancelPayrollPaymentParams> {
  const CancelPayrollPayment(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<PayrollPayment> call(CancelPayrollPaymentParams params) =>
      _repository.cancelPayment(params);
}
