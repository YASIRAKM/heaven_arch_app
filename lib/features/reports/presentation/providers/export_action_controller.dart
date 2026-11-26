import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/create_export.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/export_history_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'export_action_controller.g.dart';

/// Creates an export (`POST /exports`) and reports progress as state.
///
/// The idempotency key comes from the export dialog, which keeps one per
/// intent and reuses it on retry. Success is set only after the server
/// answers; a job the server reports as failed is still a server answer and
/// is shown with its error text.
@riverpod
class ExportActionController extends _$ExportActionController {
  @override
  ReportMutation<ExportJob> build() => const ReportMutationIdle<ExportJob>();

  /// Clears a previous result when a new export dialog opens.
  void reset() => state = const ReportMutationIdle<ExportJob>();

  Future<void> create(
    ExportRequest request, {
    required IdempotencyKey idempotencyKey,
  }) async {
    if (state.isRunning) return;
    state = const ReportMutationRunning<ExportJob>();
    final createExport = ref.read(createExportProvider);
    final result = await createExport(
      CreateExportParams(request: request, idempotencyKey: idempotencyKey),
    );
    if (!ref.mounted) return;
    state = result.fold(ReportMutationFailed<ExportJob>.new, (job) {
      // A new job appears at the top of the history.
      ref.invalidate(exportHistoryControllerProvider);
      return ReportMutationDone<ExportJob>(job);
    });
  }
}

/// Fetches a fresh signed download link for an existing export
/// (`GET /exports/{id}`), because links expire after 30 minutes.
@riverpod
class ExportLinkController extends _$ExportLinkController {
  @override
  ReportMutation<ExportJob> build() => const ReportMutationIdle<ExportJob>();

  void reset() => state = const ReportMutationIdle<ExportJob>();

  Future<void> refresh(String exportId) async {
    if (state.isRunning) return;
    state = const ReportMutationRunning<ExportJob>();
    final getExport = ref.read(getExportProvider);
    final result = await getExport(exportId);
    if (!ref.mounted) return;
    state = result.fold(
      ReportMutationFailed<ExportJob>.new,
      ReportMutationDone<ExportJob>.new,
    );
  }
}
