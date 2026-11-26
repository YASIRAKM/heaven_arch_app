import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';

/// Weekly payroll runs and their payment lines (`/payroll/weeks`,
/// `/payroll/runs`, `/payroll/payments`). The server owns every calculation,
/// status transition and ledger posting.
abstract interface class PayrollRunRepository {
  FutureEither<Paged<PayrollRun>> listRuns(ListPayrollRunsParams params);

  FutureEither<PayrollRunDetail> getRun(String runId);

  FutureEither<PayrollRunDetail> generate(GeneratePayrollParams params);

  FutureEither<PayrollRunDetail> approve(ApprovePayrollRunParams params);

  FutureEither<PayrollPayment> markPaid(MarkPayrollPaymentPaidParams params);

  FutureEither<PayrollPayment> cancelPayment(CancelPayrollPaymentParams params);

  /// The run's PDF as an export job with a signed download link. A job the
  /// server reports as failed is data, not a failure.
  FutureEither<PayrollRunPdf> exportRunPdf(ExportPayrollRunPdfParams params);
}
