import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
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

/// The business's expiring share links (`GET /shares`). Owner and
/// Administrator only; the page does not show this view to other roles.
class ShareLinksView extends StatelessWidget {
  const ShareLinksView({
    required this.shares,
    required this.now,
    required this.views,
    required this.onRetry,
    required this.onManage,
    required this.onRunPreview,
    super.key,
  });

  final AsyncValue<List<ShareLink>> shares;

  /// The time each link's state is judged at.
  final DateTime now;
  final ModuleOptionSet<ReportsView> views;
  final VoidCallback onRetry;
  final ValueChanged<ShareLink> onManage;
  final VoidCallback onRunPreview;

  @override
  Widget build(BuildContext context) {
    // `GET /shares` is not paged; one page holds the whole list.
    final records = shares.whenData(
      (list) => Paged<ShareLink>(
        items: list,
        page: 1,
        pageSize: list.isEmpty ? 1 : list.length,
        totalCount: list.length,
        totalPages: 1,
      ),
    );
    return ModuleListScaffold<ShareLink>(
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
      notices: const [
        Callout(
          message:
              'Anyone with a share link can download its file until the '
              'link expires or is revoked.',
          tone: CalloutTone.warning,
        ),
      ],
      recordsTitle: 'Share links',
      records: records,
      onRetry: onRetry,
      columns: [
        RecordColumn(
          label: 'Label',
          width: 220,
          cell: (_, link) => Text(
            link.label ?? 'No label',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        RecordColumn(
          label: 'Shares',
          width: 120,
          cell: (_, link) =>
              Text(link.exportId != null ? 'Export' : 'Attachment'),
        ),
        RecordColumn(
          label: 'Status',
          width: 120,
          cell: (_, link) {
            final state = ShareLinkState.of(link, now);
            return StatusBadge(label: state.label, tone: state.tone);
          },
        ),
        RecordColumn(
          label: 'Expires',
          width: 180,
          cell: (_, link) => Text(formatDateTime(link.expiresAtUtc)),
        ),
        RecordColumn(
          label: 'Downloads',
          width: 110,
          numeric: true,
          cell: (_, link) => Text('${link.downloadCount}'),
        ),
      ],
      rowKey: (link) => link.id,
      rowActionLabel: 'Manage',
      onRowAction: onManage,
      emptyCopy: const ModuleEmptyCopy(
        emptyTitle: 'No share links yet',
        emptyMessage:
            'Create a share link from a completed export to send a file '
            'to someone outside the app.',
      ),
    );
  }
}
