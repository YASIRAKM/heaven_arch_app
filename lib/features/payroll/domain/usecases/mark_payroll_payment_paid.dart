import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

/// Pays one employee line of an approved run
/// (`POST /payroll/payments/{paymentId}/mark-paid`, idempotent). The server
/// posts the cashbook outflow and the project labour debits.
final class MarkPayrollPaymentPaid
    implements UseCase<PayrollPayment, MarkPayrollPaymentPaidParams> {
  const MarkPayrollPaymentPaid(this._repository);

  final PayrollRunRepository _repository;

  @override
  FutureEither<PayrollPayment> call(MarkPayrollPaymentPaidParams params) =>
      _repository.markPaid(params);
}
