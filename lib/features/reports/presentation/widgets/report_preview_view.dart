import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_result.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_copy.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_body.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_meta_card.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A read-only report preview (UX §4.14): way back, header with Export,
/// the period and scope filters, then the report's own statement of period
/// and sources followed by its figures.
///
/// One `CustomScrollView`, so long ledgers are built lazily row by row.
class ReportPreviewView extends StatelessWidget {
  const ReportPreviewView({
    required this.family,
    required this.filters,
    required this.report,
    required this.backLabel,
    required this.onBack,
    required this.onRetry,
    required this.onExport,
    this.missingSubject,
    this.periodInvalid = false,
    this.filterNames = const {},
    super.key,
  });

  /// The widest the report content grows on a desktop monitor.
  static const maxContentWidth = 1200.0;

  final ReportFamily family;

  /// The filter bar, built by the page.
  final Widget filters;

  /// The loaded report, or null when it is not requested because a required
  /// record is missing or the period is invalid.
  final AsyncValue<ReportResult>? report;
  final ReportLookupKind? missingSubject;
  final bool periodInvalid;

  /// Display names for filter ids in the report's own filter list.
  final Map<String, String> filterNames;
  final String backLabel;
  final VoidCallback onBack;
  final VoidCallback onRetry;

  /// Null while there is no report to export.
  final VoidCallback? onExport;

  @override
  Widget build(BuildContext context) {
    final size = context.screenSizeClass;
    final padding = ModulePageSpacing.padding(size);
    final gap = ModulePageSpacing.gap(size);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxContentWidth + padding.horizontal,
        ),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: padding,
              sliver: SliverMainAxisGroup(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: gap,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: onBack,
                            icon: const Icon(LucideIcons.arrowLeft, size: 15),
                            label: Text('Back to $backLabel'),
                          ),
                        ),
                        PageHeader(
                          eyebrow: ReportsCopy.previewEyebrow,
                          title: family.label,
                          subtitle: family.scope,
                          icon: LucideIcons.chartNoAxesCombined,
                          actions: [
                            ModuleActionButton(
                              action: ModuleAction(
                                label: 'Export',
                                icon: LucideIcons.download,
                                emphasis: ModuleActionEmphasis.primary,
                                onPressed: onExport,
                                disabledReason: onExport == null
                                    ? 'Load the report to export it'
                                    : null,
                              ),
                            ),
                          ],
                        ),
                        filters,
                      ],
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: gap)),
                  _PreviewContent(view: this),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The part below the filters, as a sliver: a prompt, a state or the
/// report.
class _PreviewContent extends StatelessWidget {
  const _PreviewContent({required this.view});

  final ReportPreviewView view;

  @override
  Widget build(BuildContext context) {
    final missing = view.missingSubject;
    if (missing != null) {
      final noun = missing.label.toLowerCase();
      return SliverFillRemaining(
        hasScrollBody: false,
        child: EmptyState(
          title: 'Choose a $noun',
          message: 'This report needs a $noun. Pick one above to load it.',
          icon: LucideIcons.listFilter,
        ),
      );
    }
    final report = view.report;
    if (view.periodInvalid || report == null) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: EmptyState(
          title: 'Check the period',
          message: 'Fix the dates above to load the report.',
          icon: LucideIcons.calendar,
        ),
      );
    }
    final result = report.value;
    if (result != null) {
      return _LoadedReport(
        result: result,
        isRefreshing: report.isLoading,
        refreshError: report.hasError ? report.error : null,
        filterNames: view.filterNames,
        onRetry: view.onRetry,
      );
    }
    if (report.hasError) {
      final error = report.error;
      final retryable = isRetryable(error);
      return SliverFillRemaining(
        hasScrollBody: false,
        child: ErrorState(
          title: retryable ? 'Could not load this report' : 'Not available',
          message: asyncErrorMessage(error),
          retryLabel: retryable ? 'Try again' : 'Back to ${view.backLabel}',
          onRetry: retryable ? view.onRetry : view.onBack,
        ),
      );
    }
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: LoadingState(message: 'Loading report'),
    );
  }
}

class _LoadedReport extends StatelessWidget {
  const _LoadedReport({
    required this.result,
    required this.isRefreshing,
    required this.refreshError,
    required this.filterNames,
    required this.onRetry,
  });

  final ReportResult result;
  final bool isRefreshing;
  final Object? refreshError;
  final Map<String, String> filterNames;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final refreshError = this.refreshError;
    return SliverMainAxisGroup(
      slivers: [
        if (isRefreshing)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(
                semanticsLabel: 'Refreshing report',
              ),
            ),
          ),
        if (refreshError != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Callout(
                    message:
                        'Could not refresh: ${asyncErrorMessage(refreshError)}',
                    tone: CalloutTone.danger,
                  ),
                  if (isRetryable(refreshError))
                    TextButton(
                      onPressed: onRetry,
                      child: const Text('Try again'),
                    ),
                ],
              ),
            ),
          ),
        SliverToBoxAdapter(
          child: ReportMetaCard(meta: result.meta, filterNames: filterNames),
        ),
        const ReportSliverGap(),
        ReportBody(result: result),
      ],
    );
  }
}
