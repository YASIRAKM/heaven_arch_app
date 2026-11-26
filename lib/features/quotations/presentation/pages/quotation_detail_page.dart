import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/download_quotation_pdf.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_pdf_messages.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_permissions.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_revisions.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotation_dialogs.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_pdf_download_controller.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_queries.dart';
import 'package:heavens_architecture/features/quotations/presentation/quotations_query.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_detail_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// The project workspace tab that lists a project's quotations
/// (React `ProjectWorkspace` tab key `quotations`).
const quotationsWorkspaceTab = 'quotations';

/// `/money/quotations/:quotationId`: binds one quotation version, its
/// revisions and the role-dependent actions to [QuotationDetailView]. The id
/// comes from the path and the record is fetched here, so a refresh or deep
/// link works.
class QuotationDetailPage extends ConsumerWidget {
  const QuotationDetailPage({
    required this.quotationId,
    this.location,
    this.returnContext,
    super.key,
  });

  final String quotationId;

  /// This page's own location, the way back from the project workspace.
  final String? location;
  final ReturnContext? returnContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(quotationDetailProvider(quotationId));
    final quotation = detail.value;
    final projectRows = quotation == null
        ? null
        : ref.watch(projectQuotationsProvider(quotation.projectId));
    final revisions = quotation == null
        ? const AsyncLoading<List<QuotationSummary>>()
        : projectRows!.whenData(
            (rows) => revisionsOf(rows, quotation.quotationNumber),
          );
    final canManage = canManageQuotations(ref.watch(currentUserRoleProvider));
    // Until the project loads (or if it fails) actions follow the status
    // only; the server still refuses a write on a closed project.
    final projectClosed =
        quotation != null &&
        (ref
                .watch(quotationProjectProvider(quotation.projectId))
                .value
                ?.isClosed ??
            false);
    // Watched so the download controller stays alive while it runs.
    final downloadingPdf = ref
        .watch(quotationPdfDownloadControllerProvider)
        .isLoading;
    final back = returnContext;
    return QuotationDetailView(
      quotation: detail,
      revisions: revisions,
      actions: quotation == null
          ? const QuotationDetailActions()
          : _actions(
              context,
              ref,
              quotation,
              QuotationActionAvailability.of(
                quotation,
                canManage: canManage,
                versions: projectRows?.value ?? const [],
                projectClosed: projectClosed,
              ),
              closedNotice: projectClosed ? quotationProjectClosedReason : null,
              downloadingPdf: downloadingPdf,
            ),
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onBack: () => context.goNamed(
        AppRoutes.quotationsName,
        queryParameters: QuotationsQuery.build(
          projectId: quotation?.projectId,
          filter: QuotationListFilter.all,
        ),
      ),
      onRetry: () => ref.invalidate(quotationDetailProvider(quotationId)),
      onRetryRevisions: quotation == null
          ? null
          : () =>
                ref.invalidate(projectQuotationsProvider(quotation.projectId)),
      onOpenRevision: (id) => _openQuotation(context, id),
      onOpenProject: (projectId) => context.goNamed(
        AppRoutes.projectWorkspaceTabName,
        pathParameters: {
          RouteParams.projectId: projectId,
          RouteParams.tab: quotationsWorkspaceTab,
        },
        queryParameters: _backHere(quotation),
      ),
    );
  }

  QuotationDetailActions _actions(
    BuildContext context,
    WidgetRef ref,
    Quotation q,
    QuotationActionAvailability can, {
    String? closedNotice,
    bool downloadingPdf = false,
  }) => QuotationDetailActions(
    onEdit: can.canEdit
        ? () => _afterWrite(
            context,
            showQuotationBuilder(
              context,
              ref,
              projectId: q.projectId,
              projectName: q.projectName,
              editing: q,
            ),
            (saved) => 'Draft ${saved.quotationNumber} saved.',
          )
        : null,
    onSubmit: can.canSubmit
        ? () => _afterWrite(
            context,
            showSubmitQuotationDialog(context, ref, q),
            (saved) => '${saved.quotationNumber} submitted for review.',
          )
        : null,
    onApprove: can.canDecide
        ? () => _afterWrite(
            context,
            showApproveQuotationDialog(context, ref, q),
            (saved) =>
                '${saved.quotationNumber} v${saved.version} approved. '
                'Project credit updated; no cash receipt was recorded.',
          )
        : null,
    onReject: can.canDecide
        ? () => _afterWrite(
            context,
            showRejectQuotationDialog(context, ref, q),
            (saved) => '${saved.quotationNumber} rejected.',
          )
        : null,
    onRevise: can.canRevise
        ? () => _afterWrite(
            context,
            showReviseQuotationDialog(context, ref, q),
            (saved) => 'Revision v${saved.version} created as a draft.',
            openSaved: true,
          )
        : null,
    // `GET /quotations/{id}/pdf` is open to any member who can see the
    // project, for every status, so it is not gated by role.
    onDownloadPdf: () => unawaited(_downloadPdf(context, ref, q)),
    isDownloadingPdf: downloadingPdf,
    editBlockedReason: can.editBlockedReason,
    approveBlockedReason: can.approveBlockedReason,
    reviseBlockedReason: can.canRevise ? can.reviseBlockedReason : null,
    closedNotice: closedNotice,
  );

  Future<void> _downloadPdf(
    BuildContext context,
    WidgetRef ref,
    Quotation q,
  ) async {
    final params = DownloadQuotationPdfParams(
      quotationId: q.id,
      quotationNumber: q.quotationNumber,
      version: q.version,
    );
    final result = await ref
        .read(quotationPdfDownloadControllerProvider.notifier)
        .download(params);
    if (result == null || !context.mounted) return;
    final isWeb = ref.read(platformInfoProvider).isWeb;
    context.showSnackBar(
      result.fold(
        failureMessage,
        (saved) => quotationPdfSavedMessage(
          saved,
          fileName: params.fallbackFileName,
          isWeb: isWeb,
        ),
      ),
    );
  }

  /// Shows the server-confirmed result. A new revision opens on its own page.
  Future<void> _afterWrite(
    BuildContext context,
    Future<Quotation?> dialog,
    String Function(Quotation saved) message, {
    bool openSaved = false,
  }) async {
    final saved = await dialog;
    if (saved == null || !context.mounted) return;
    context.showSnackBar(message(saved));
    if (openSaved && saved.id != quotationId) _openQuotation(context, saved.id);
  }

  /// "Back to QT-… v…" on the project workspace (UX §2: a cross-module link
  /// returns to the calling workflow).
  Map<String, String> _backHere(Quotation? q) {
    final location = this.location;
    if (location == null) return const {};
    return ReturnContext(
      path: location,
      label: q == null
          ? 'Quotation'
          : 'Quotation ${q.quotationNumber} v${q.version}',
    ).toQueryParameters();
  }

  void _openQuotation(BuildContext context, String id) => context.goNamed(
    AppRoutes.quotationDetailName,
    pathParameters: {RouteParams.quotationId: id},
    queryParameters: returnContext?.toQueryParameters() ?? const {},
  );
}
