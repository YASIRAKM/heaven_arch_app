import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_copy.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Export history (`GET /exports`), newest first, one page at a time.
///
/// Download links are never kept: "Get link" asks the server for a fresh
/// one, because signed links expire after 30 minutes.
class ExportHistoryView extends StatelessWidget {
  const ExportHistoryView({
    required this.exports,
    required this.views,
    required this.ownOnly,
    required this.onPageChanged,
    required this.onRetry,
    required this.onGetLink,
    required this.onRunPreview,
    super.key,
  });

  final AsyncValue<Paged<ExportJob>> exports;
  final ModuleOptionSet<ReportsView> views;

  /// True for roles that see only their own exports (not Owner or
  /// Administrator), which changes the copy.
  final bool ownOnly;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onRetry;
  final ValueChanged<ExportJob> onGetLink;
  final VoidCallback onRunPreview;

  @override
  Widget build(BuildContext context) {
    return ModuleListScaffold<ExportJob>(
      eyebrow: ReportsCopy.eyebrow,
      title: ReportsCopy.title,
      subtitle: ReportsCopy.subtitle,
      icon: LucideIcons.chartNoAxesCombined,
      primaryAction: ModuleAction(
        label: 'Run preview',
        icon: LucideIcons.play,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: onRunPreview,
      ),
      views: views,
      notices: const [Callout(message: ReportsCopy.linkNote)],
      recordsTitle: ownOnly ? 'Your exports' : 'Export history',
      records: exports,
      onRetry: onRetry,
      columns: [
        RecordColumn(
          label: 'Report',
          width: 200,
          cell: (_, job) => Text(job.reportType.label),
        ),
        RecordColumn(
          label: 'Format',
          width: 90,
          cell: (_, job) => Text(job.format.label),
        ),
        RecordColumn(
          label: 'Status',
          width: 120,
          cell: (_, job) =>
              StatusBadge(label: job.status.label, tone: job.status.tone),
        ),
        RecordColumn(
          label: 'Created',
          width: 180,
          cell: (_, job) => Text(formatDateTime(job.createdAtUtc)),
        ),
        RecordColumn(
          label: 'Expires',
          width: 180,
          cell: (_, job) => Text(formatDateTime(job.expiresAtUtc)),
        ),
        RecordColumn(
          label: 'File',
          width: 240,
          cell: (_, job) => Text(
            job.fileName ?? 'No file',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
      rowKey: (job) => job.id,
      rowActionLabel: 'Get link',
      onRowAction: onGetLink,
      query: ModuleRecordsQuery(onPageChanged: onPageChanged),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No exports yet',
        emptyMessage:
            'Open a report preview and choose Export to create a file.',
        emptyAction: ModuleAction(
          label: 'Run preview',
          icon: LucideIcons.play,
          onPressed: onRunPreview,
        ),
      ),
    );
  }
}
