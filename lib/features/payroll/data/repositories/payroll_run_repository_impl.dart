import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_request_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';

final class PayrollRunRepositoryImpl implements PayrollRunRepository {
  const PayrollRunRepositoryImpl(this._remote);

  final PayrollRemoteDataSource _remote;

  @override
  FutureEither<Paged<PayrollRun>> listRuns(ListPayrollRunsParams params) =>
      guard(() async {
        final status = params.status;
        final page = await _remote.listRuns(
          page: params.page,
          from: params.from,
          to: params.to,
          status: status == null ? null : PayrollWire.runStatusToWire(status),
        );
        return page.map((m) => m.toEntity());
      });

  @override
  FutureEither<PayrollRunDetail> getRun(String runId) =>
      guard(() async => (await _remote.getRun(runId)).toEntity());

  @override
  FutureEither<PayrollRunDetail> generate(GeneratePayrollParams params) =>
      guard(() async {
        final detail = await _remote.generate(
          GeneratePayrollRequestModel.fromParams(params),
          idempotencyKey: params.idempotencyKey,
        );
        return detail.toEntity();
      });

  @override
  FutureEither<PayrollRunDetail> approve(ApprovePayrollRunParams params) =>
      guard(() async {
        final detail = await _remote.approve(
          params.runId,
          idempotencyKey: params.idempotencyKey,
        );
        return detail.toEntity();
      });

  @override
  FutureEither<PayrollPayment> markPaid(MarkPayrollPaymentPaidParams params) =>
      guard(() async {
        final payment = await _remote.markPaid(
          params.paymentId,
          MarkPaidRequestModel.fromParams(params),
          idempotencyKey: params.idempotencyKey,
        );
        return payment.toEntity();
      });

  @override
  FutureEither<PayrollPayment> cancelPayment(
    CancelPayrollPaymentParams params,
  ) => guard(() async {
    final payment = await _remote.cancelPayment(
      params.paymentId,
      CancelPaymentRequestModel(reason: params.reason),
    );
    return payment.toEntity();
  });

  @override
  FutureEither<PayrollRunPdf> exportRunPdf(ExportPayrollRunPdfParams params) =>
      guard(() async {
        final job = await _remote.exportRunPdf(
          params.runId,
          idempotencyKey: params.idempotencyKey,
        );
        return job.toEntity();
      });
}
