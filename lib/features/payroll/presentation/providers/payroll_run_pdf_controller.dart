import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_run_pdf_controller.g.dart';

/// Creates a run's PDF (`POST /exports`, `reportType: PayrollRun`).
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), answered
/// (`AsyncData(pdf)`, which may be a job the server reports as failed) or
/// failed (`AsyncError(Failure)`). Nothing about the run changes, so no
/// payroll screen is invalidated.
@riverpod
class PayrollRunPdfController extends _$PayrollRunPdfController {
  @override
  AsyncValue<PayrollRunPdf?> build() => const AsyncData(null);

  /// Clears a previous result before a new dialog opens.
  void reset() => state = const AsyncData(null);

  Future<void> export(ExportPayrollRunPdfParams params) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(exportPayrollRunPdfProvider).call(params);
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      AsyncData.new,
    );
  }
}
