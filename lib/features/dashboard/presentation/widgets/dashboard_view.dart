import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/dashboard/domain/entities/dashboard_snapshot.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Display descriptor for a quick-access destination tile on the Dashboard.
final class DashboardQuickItem {
  const DashboardQuickItem({
    required this.label,
    required this.subtitle,
    required this.path,
    required this.icon,
    this.badgeText,
  });

  final String label;
  final String subtitle;
  final String path;
  final IconData icon;
  final String? badgeText;
}

/// A titled group of quick-access feature tiles rendered on the Dashboard.
final class DashboardQuickGroup {
  const DashboardQuickGroup({
    required this.title,
    required this.items,
  });

  final String title;
  final List<DashboardQuickItem> items;
}

/// Mobile-first & desktop-ready Dashboard view: shows role-appropriate KPIs,
/// pending operational items, 1-tap access to every feature, active projects,
/// and recent audited activity.
class DashboardView extends StatelessWidget {
  const DashboardView({
    required this.roleLabel,
    required this.snapshot,
    required this.isLoading,
    required this.errorMessage,
    required this.quickGroups,
    required this.onRefresh,
    required this.onNavigate,
    required this.onOpenWorkspace,
    required this.onOpenAllFeatures,
    required this.onOpenProjectWorkspace,
    this.materialsPath,
    this.billsPath,
    this.payrollPath,
    this.reportsPath,
    super.key,
  });

  final String roleLabel;
  final DashboardSnapshot? snapshot;
  final bool isLoading;
  final String? errorMessage;
  final List<DashboardQuickGroup> quickGroups;
  final VoidCallback onRefresh;
  final ValueChanged<String> onNavigate;
  final VoidCallback onOpenWorkspace;
  final VoidCallback onOpenAllFeatures;
  final ValueChanged<String> onOpenProjectWorkspace;
  final String? materialsPath;
  final String? billsPath;
  final String? payrollPath;
  final String? reportsPath;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSizeClass == ScreenSize.compact;
    final expanded = context.screenSizeClass == ScreenSize.expanded;
    final padding = compact
        ? const EdgeInsets.fromLTRB(16, 16, 16, 88)
        : const EdgeInsets.all(24);
    final data = snapshot;

    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: padding,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: compact ? 18 : 22,
              children: [
                PageHeader(
                  eyebrow: 'WORKLEDGER · ${roleLabel.toUpperCase()}',
                  title: 'Dashboard',
                  subtitle:
                      'Live overview and one-tap access to every workspace module.',
                  icon: LucideIcons.layoutDashboard,
                  actions: [
                    if (!compact)
                      OutlinedButton.icon(
                        onPressed: onOpenAllFeatures,
                        icon: const Icon(LucideIcons.layoutGrid, size: 16),
                        label: const Text('All features'),
                      ),
                    OutlinedButton.icon(
                      onPressed: onRefresh,
                      icon: const Icon(LucideIcons.refreshCw, size: 16),
                      label: const Text('Refresh'),
                    ),
                    FilledButton.icon(
                      onPressed: onOpenWorkspace,
                      icon: const Icon(LucideIcons.folderKanban, size: 16),
                      label: const Text('Projects'),
                    ),
                  ],
                ),
                if (errorMessage != null)
                  _DashboardErrorBanner(
                    message: errorMessage!,
                    onRetry: onRefresh,
                  )
                else if (isLoading && data == null)
                  const SurfaceCard(
                    title: 'Business summary',
                    subtitle: 'Loading live metrics…',
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: LoadingState(
                        message: 'Fetching dashboard metrics…',
                      ),
                    ),
                  )
                else if (data != null) ...[
                  if (data.reportWarning != null)
                    Callout(
                      message:
                          'Summary metrics unavailable: ${data.reportWarning}',
                      tone: CalloutTone.warning,
                    ),
                  if (data.projectsWarning != null)
                    Callout(
                      message:
                          'Projects list unavailable: ${data.projectsWarning}',
                      tone: CalloutTone.warning,
                    ),
                  _KpiSection(
                    snapshot: data,
                    onNavigate: onNavigate,
                    materialsPath: materialsPath,
                    billsPath: billsPath,
                    payrollPath: payrollPath,
                    reportsPath: reportsPath,
                  ),
                ],
                _AllFeaturesGridCard(
                  groups: quickGroups,
                  compact: compact,
                  onNavigate: onNavigate,
                ),
                if (data != null)
                  _BottomPanels(
                    expanded: expanded,
                    projects: data.activeProjects,
                    recentActivity: data.report?.recentActivity,
                    onOpenProjectWorkspace: onOpenProjectWorkspace,
                    onOpenProjectsList: onOpenWorkspace,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardErrorBanner extends StatelessWidget {
  const _DashboardErrorBanner({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Callout(
          message: 'Could not load live summary: $message',
          tone: CalloutTone.danger,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(LucideIcons.refreshCw, size: 16),
            label: const Text('Retry summary'),
          ),
        ),
      ],
    );
  }
}

class _KpiSection extends StatelessWidget {
  const _KpiSection({
    required this.snapshot,
    required this.onNavigate,
    this.materialsPath,
    this.billsPath,
    this.payrollPath,
    this.reportsPath,
  });

  final DashboardSnapshot snapshot;
  final ValueChanged<String> onNavigate;
  final String? materialsPath;
  final String? billsPath;
  final String? payrollPath;
  final String? reportsPath;

  @override
  Widget build(BuildContext context) {
    final report = snapshot.report;
    if (report != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          MetricGrid(
            metrics: [
              MetricData(
                label: 'Active projects',
                value: '${report.activeProjects}',
                note: '${report.closedProjects} closed',
                icon: LucideIcons.folderOpen,
              ),
              MetricData(
                label: 'Cash balance',
                value: formatMoneyCompact(report.cashClosingBalance),
                note: 'All accounts',
                icon: LucideIcons.wallet,
              ),
              MetricData(
                label: 'Vendor payables',
                value: formatMoneyCompact(report.vendorPayablesOutstanding),
                note: 'Outstanding',
                icon: LucideIcons.receipt,
              ),
              MetricData(
                label: 'Profit / loss',
                value: formatMoneyCompact(report.profitLoss),
                note: 'Current period',
                icon: LucideIcons.chartNoAxesCombined,
                tone: report.profitLoss.sign < 0
                    ? MetricTone.warning
                    : MetricTone.positive,
              ),
            ],
          ),
          _ActionQueueBar(
            report: report,
            onNavigate: onNavigate,
            materialsPath: materialsPath,
            billsPath: billsPath,
            payrollPath: payrollPath,
            reportsPath: reportsPath,
          ),
        ],
      );
    }

    final activeCount = snapshot.activeProjects
        .where((p) => p.status == ProjectStatus.active)
        .length;
    return MetricGrid(
      metrics: [
        MetricData(
          label: 'Projects visible',
          value: '${snapshot.totalProjectsCount}',
          note: 'Assigned to your workspace',
          icon: LucideIcons.folderKanban,
        ),
        MetricData(
          label: 'Active projects',
          value: '$activeCount',
          note: 'Currently active in recent list',
          icon: LucideIcons.folderOpen,
          tone: activeCount > 0 ? MetricTone.positive : MetricTone.neutral,
        ),
      ],
    );
  }
}

class _ActionQueueBar extends StatelessWidget {
  const _ActionQueueBar({
    required this.report,
    required this.onNavigate,
    this.materialsPath,
    this.billsPath,
    this.payrollPath,
    this.reportsPath,
  });

  final DashboardReport report;
  final ValueChanged<String> onNavigate;
  final String? materialsPath;
  final String? billsPath;
  final String? payrollPath;
  final String? reportsPath;

  @override
  Widget build(BuildContext context) {
    final actions = <({String label, IconData icon, String? path, bool warn})>[
      (
        label: 'Captures to review: ${report.capturesAwaitingReview}',
        icon: LucideIcons.scanLine,
        path: materialsPath,
        warn: report.capturesAwaitingReview > 0,
      ),
      (
        label: 'Bills to post: ${report.billsAwaitingPosting}',
        icon: LucideIcons.fileText,
        path: billsPath,
        warn: report.billsAwaitingPosting > 0,
      ),
      (
        label: 'Payroll pending: ${formatMoneyCompact(report.payrollPending)}',
        icon: LucideIcons.users,
        path: payrollPath,
        warn: report.payrollPending.sign > 0,
      ),
      (
        label: 'Open full reports',
        icon: LucideIcons.chartNoAxesCombined,
        path: reportsPath,
        warn: false,
      ),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final item in actions)
          if (item.path != null)
            _AttentionChip(
              label: item.label,
              icon: item.icon,
              warning: item.warn,
              onTap: () => onNavigate(item.path!),
            ),
      ],
    );
  }
}

class _AttentionChip extends StatelessWidget {
  const _AttentionChip({
    required this.label,
    required this.icon,
    required this.warning,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool warning;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final tokens = context.tokens;
    final bg = warning ? tokens.warningSoft : scheme.surfaceContainerHigh;
    final fg = warning ? tokens.warning : scheme.onSurface;
    return ActionChip(
      avatar: Icon(icon, size: 15, color: fg),
      label: Text(
        label,
        style: context.textTheme.labelMedium?.copyWith(color: fg),
      ),
      backgroundColor: bg,
      side: BorderSide(color: scheme.outlineVariant),
      onPressed: onTap,
    );
  }
}

class _AllFeaturesGridCard extends StatelessWidget {
  const _AllFeaturesGridCard({
    required this.groups,
    required this.compact,
    required this.onNavigate,
  });

  final List<DashboardQuickGroup> groups;
  final bool compact;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Quick access to features',
      subtitle: 'Jump straight to any module available for your role',
      child: Padding(
        padding: EdgeInsets.all(compact ? 14 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 18,
          children: [
            for (final group in groups)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 10,
                children: [
                  Text(
                    group.title.toUpperCase(),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      letterSpacing: 0.7,
                    ),
                  ),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const gap = 10.0;
                      final target = compact ? 2 : 3;
                      final minTile = MediaQuery.textScalerOf(
                        context,
                      ).scale(155);
                      final fit =
                          ((constraints.maxWidth + gap) / (minTile + gap))
                              .floor();
                      final cols = fit.clamp(1, target);
                      final width =
                          (constraints.maxWidth - gap * (cols - 1)) / cols;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final item in group.items)
                            SizedBox(
                              width: width,
                              child: _QuickFeatureTile(
                                item: item,
                                onTap: () => onNavigate(item.path),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _QuickFeatureTile extends StatelessWidget {
  const _QuickFeatureTile({
    required this.item,
    required this.onTap,
  });

  final DashboardQuickItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Material(
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppLayout.radiusCard),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppLayout.radiusCard),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: Row(
            spacing: 11,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  item.icon,
                  size: 17,
                  color: scheme.onSecondaryContainer,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleSmall,
                    ),
                    if (item.subtitle.isNotEmpty)
                      Text(
                        item.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                size: 15,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomPanels extends StatelessWidget {
  const _BottomPanels({
    required this.expanded,
    required this.projects,
    required this.recentActivity,
    required this.onOpenProjectWorkspace,
    required this.onOpenProjectsList,
  });

  final bool expanded;
  final List<Project> projects;
  final List<ReportActivity>? recentActivity;
  final ValueChanged<String> onOpenProjectWorkspace;
  final VoidCallback onOpenProjectsList;

  @override
  Widget build(BuildContext context) {
    final projectsCard = _ActiveProjectsCard(
      projects: projects,
      onOpenProjectWorkspace: onOpenProjectWorkspace,
      onOpenProjectsList: onOpenProjectsList,
    );
    final activity = recentActivity;
    if (activity == null) return projectsCard;

    final activityCard = _RecentActivityCard(activity: activity);
    if (!expanded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 18,
        children: [projectsCard, activityCard],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20,
      children: [
        Expanded(child: projectsCard),
        Expanded(child: activityCard),
      ],
    );
  }
}

class _ActiveProjectsCard extends StatelessWidget {
  const _ActiveProjectsCard({
    required this.projects,
    required this.onOpenProjectWorkspace,
    required this.onOpenProjectsList,
  });

  final List<Project> projects;
  final ValueChanged<String> onOpenProjectWorkspace;
  final VoidCallback onOpenProjectsList;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Recent projects',
      subtitle: 'Open a project workspace directly',
      trailing: TextButton(
        onPressed: onOpenProjectsList,
        child: const Text('All projects'),
      ),
      child: projects.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(20),
              child: EmptyState(
                icon: LucideIcons.folderKanban,
                title: 'No projects yet',
                message: 'Create or assign a project to see it here.',
              ),
            )
          : Column(
              children: [
                for (var i = 0; i < projects.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _ProjectTile(
                    project: projects[i],
                    onTap: () => onOpenProjectWorkspace(projects[i].id),
                  ),
                ],
              ],
            ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({
    required this.project,
    required this.onTap,
  });

  final Project project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (label, tone) = switch (project.status) {
      ProjectStatus.active => ('Active', StatusTone.success),
      ProjectStatus.planned => ('Planned', StatusTone.info),
      ProjectStatus.onHold => ('On hold', StatusTone.warning),
      ProjectStatus.closed => ('Closed', StatusTone.neutral),
      ProjectStatus.unknown => ('Unknown', StatusTone.neutral),
    };
    return ListTile(
      title: Text(
        project.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        project.clientName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          StatusBadge(label: label, tone: tone),
          const Icon(LucideIcons.chevronRight, size: 16),
        ],
      ),
      onTap: onTap,
    );
  }
}

class _RecentActivityCard extends StatelessWidget {
  const _RecentActivityCard({required this.activity});

  final List<ReportActivity> activity;

  @override
  Widget build(BuildContext context) {
    final items = activity.take(6).toList();
    return SurfaceCard(
      title: 'Recent activity',
      subtitle: 'Latest audited changes',
      child: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(20),
              child: EmptyState(
                icon: LucideIcons.history,
                title: 'No activity recorded',
                message: 'Audited actions across the workspace appear here.',
              ),
            )
          : Column(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    dense: true,
                    title: Text(
                      items[i].action,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      '${items[i].entityType} · ${formatDateTime(items[i].atUtc)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
