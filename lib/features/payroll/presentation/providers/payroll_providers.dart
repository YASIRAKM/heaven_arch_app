import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_deduction_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_run_file_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_run_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_file_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/approve_payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/cancel_payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/create_payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/delete_payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/download_payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/export_payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/generate_payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/get_payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/get_payroll_week_convention.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_cash_accounts.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_deductions.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_employee_options.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_runs.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/mark_payroll_payment_paid.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/update_payroll_deduction.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_providers.g.dart';

// Composition root for the payroll feature: the only place that names the
// concrete data classes. Every provider exposes an abstraction or a use case.

@riverpod
PayrollRemoteDataSource payrollRemoteDataSource(Ref ref) =>
    PayrollRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
PayrollRunRepository payrollRunRepository(Ref ref) =>
    PayrollRunRepositoryImpl(ref.watch(payrollRemoteDataSourceProvider));

@riverpod
PayrollDeductionRepository payrollDeductionRepository(Ref ref) =>
    PayrollDeductionRepositoryImpl(ref.watch(payrollRemoteDataSourceProvider));

@riverpod
PayrollLookupRepository payrollLookupRepository(Ref ref) =>
    PayrollLookupRepositoryImpl(ref.watch(payrollRemoteDataSourceProvider));

@riverpod
ListPayrollRuns listPayrollRuns(Ref ref) =>
    ListPayrollRuns(ref.watch(payrollRunRepositoryProvider));

@riverpod
GetPayrollRun getPayrollRun(Ref ref) =>
    GetPayrollRun(ref.watch(payrollRunRepositoryProvider));

@riverpod
GeneratePayrollRun generatePayrollRun(Ref ref) =>
    GeneratePayrollRun(ref.watch(payrollRunRepositoryProvider));

@riverpod
ApprovePayrollRun approvePayrollRun(Ref ref) =>
    ApprovePayrollRun(ref.watch(payrollRunRepositoryProvider));

@riverpod
MarkPayrollPaymentPaid markPayrollPaymentPaid(Ref ref) =>
    MarkPayrollPaymentPaid(ref.watch(payrollRunRepositoryProvider));

@riverpod
CancelPayrollPayment cancelPayrollPayment(Ref ref) =>
    CancelPayrollPayment(ref.watch(payrollRunRepositoryProvider));

@riverpod
ListPayrollDeductions listPayrollDeductions(Ref ref) =>
    ListPayrollDeductions(ref.watch(payrollDeductionRepositoryProvider));

@riverpod
CreatePayrollDeduction createPayrollDeduction(Ref ref) =>
    CreatePayrollDeduction(ref.watch(payrollDeductionRepositoryProvider));

@riverpod
UpdatePayrollDeduction updatePayrollDeduction(Ref ref) =>
    UpdatePayrollDeduction(ref.watch(payrollDeductionRepositoryProvider));

@riverpod
DeletePayrollDeduction deletePayrollDeduction(Ref ref) =>
    DeletePayrollDeduction(ref.watch(payrollDeductionRepositoryProvider));

@riverpod
ListPayrollEmployeeOptions listPayrollEmployeeOptions(Ref ref) =>
    ListPayrollEmployeeOptions(ref.watch(payrollLookupRepositoryProvider));

@riverpod
ListPayrollCashAccounts listPayrollCashAccounts(Ref ref) =>
    ListPayrollCashAccounts(ref.watch(payrollLookupRepositoryProvider));

@riverpod
GetPayrollWeekConvention getPayrollWeekConvention(Ref ref) =>
    GetPayrollWeekConvention(ref.watch(payrollLookupRepositoryProvider));

@riverpod
ExportPayrollRunPdf exportPayrollRunPdf(Ref ref) =>
    ExportPayrollRunPdf(ref.watch(payrollRunRepositoryProvider));

/// The run PDF saved on the device through the shared F14 downloader.
@riverpod
PayrollRunFileRepository payrollRunFileRepository(Ref ref) =>
    PayrollRunFileRepositoryImpl(ref.watch(fileDownloaderProvider));

@riverpod
DownloadPayrollRunPdf downloadPayrollRunPdf(Ref ref) =>
    DownloadPayrollRunPdf(ref.watch(payrollRunFileRepositoryProvider));
