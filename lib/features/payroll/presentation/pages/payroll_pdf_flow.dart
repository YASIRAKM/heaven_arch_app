import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/download_payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_pdf_messages.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_pdf_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_pdf_download_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_run_pdf_result_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Run PDF (UX §4.12 "wage slip/snapshot … view/print/export").
///
/// [download] fetches `GET /payroll/runs/{runId}/pdf` as the signed-in user
/// and saves it on the device (F14 `FileDownloader`). [export] asks the
/// server for a signed link (`POST /exports`) that can be opened or shared.
abstract final class PayrollPdfFlow {
  /// Downloads and saves the run PDF, then reports the outcome.
  static Future<void> download(
    BuildContext context,
    WidgetRef ref,
    PayrollRun run,
  ) async {
    final result = await ref
        .read(payrollRunPdfDownloadControllerProvider.notifier)
        .download(
          DownloadPayrollRunPdfParams(
            runId: run.id,
            weekStart: run.weekStart,
            weekEnd: run.weekEnd,
          ),
        );
    if (result == null || !context.mounted) return;
    final isWeb = ref.read(platformInfoProvider).isWeb;
    context.showSnackBar(
      result.fold(
        failureMessage,
        (saved) => payrollPdfSavedMessage(saved, isWeb: isWeb),
      ),
    );
  }

  static Future<void> export(
    BuildContext context,
    WidgetRef ref,
    PayrollRun run,
  ) async {
    ref.read(payrollRunPdfControllerProvider.notifier).reset();
    final pdf = await showRecordFormDialog<PayrollRunPdf>(
      context: context,
      builder: (_) => _PdfConfirmDialog(run: run),
    );
    if (pdf == null || !context.mounted) return;
    final base = ref.read(appConfigProvider).apiBaseUrl;
    final download = pdf.downloadUrl;
    await showRecordFormDialog<void>(
      context: context,
      builder: (dialogContext) => PayrollRunPdfResultView(
        pdf: pdf,
        downloadLink: download == null
            ? null
            : resolvePayrollApiLink(base, download),
        onCopyLink: (link) => unawaited(_copy(dialogContext, link)),
        onOpenLink: (link) => unawaited(_open(dialogContext, ref, link)),
        onClose: () => Navigator.of(dialogContext).pop(),
      ),
    );
  }

  /// Opens the signed link in the browser. The launcher is a device
  /// service, not a repository, so its one documented exception is handled
  /// here and the user can still copy the link.
  static Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    String link,
  ) async {
    const failed = 'Could not open the link. Copy it instead.';
    final uri = Uri.tryParse(link);
    if (uri == null) {
      context.showSnackBar(failed);
      return;
    }
    try {
      await ref.read(externalLinkLauncherProvider).open(uri);
    } on FileAccessException {
      if (context.mounted) context.showSnackBar(failed);
    }
  }

  static Future<void> _copy(BuildContext context, String link) async {
    await Clipboard.setData(ClipboardData(text: link));
    if (context.mounted) context.showSnackBar('Link copied');
  }
}

/// Bound to [payrollRunPdfControllerProvider]: busy state, server failures,
/// and closing with the server's answer. The key is created when the dialog
/// opens and reused on retry.
class _PdfConfirmDialog extends ConsumerWidget {
  const _PdfConfirmDialog({required this.run});

  final PayrollRun run;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(payrollRunPdfControllerProvider, (previous, next) {
      if (previous?.isLoading != true) return;
      if (next case AsyncData(value: final pdf?)) {
        Navigator.of(context).pop(pdf);
      }
    });
    final state = ref.watch(payrollRunPdfControllerProvider);
    return ConfirmActionDialog(
      title: 'Create a PDF link?',
      message:
          'The server renders this run with its employee lines as a PDF and '
          'returns a download link you can open or share for 30 minutes. '
          'Nothing about the run changes.',
      summary: PayrollFormat.week(run.weekStart, run.weekEnd),
      confirmLabel: 'Create link',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: switch (state.error) {
        final Failure failure => failure,
        _ => null,
      },
      onConfirm: (key) => unawaited(
        ref
            .read(payrollRunPdfControllerProvider.notifier)
            .export(
              ExportPayrollRunPdfParams(runId: run.id, idempotencyKey: key),
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
