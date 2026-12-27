import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/workspace_tab.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/workspace_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Callbacks of the workspace header and quick actions. A null callback
/// disables its action; the matching reason explains why.
@immutable
final class ProjectWorkspaceActions {
  const ProjectWorkspaceActions({
    required this.onBackToProjects,
    required this.onOpenClient,
    required this.onRefresh,
    this.onAddBill,
    this.onAddQuotation,
    this.onAddCredit,
    this.onAddDebit,
    this.onAddSettlement,
    this.onEdit,
    this.onReopen,
    this.manageReason,
    this.closedReason,
    this.onReturn,
    this.returnLabel,
  });

  final VoidCallback onBackToProjects;
  final VoidCallback onOpenClient;
  final VoidCallback onRefresh;
  final VoidCallback? onAddBill;
  final VoidCallback? onAddQuotation;
  final VoidCallback? onAddCredit;
  final VoidCallback? onAddDebit;
  final VoidCallback? onAddSettlement;
  final VoidCallback? onEdit;

  /// Only for a closed project and an Owner.
  final VoidCallback? onReopen;

  /// Why owner/administrator actions are off for this role, if they are.
  final String? manageReason;

  /// Why routine actions are off because the project is closed, if it is.
  final String? closedReason;

  /// Set when the workspace was opened through a handoff.
  final VoidCallback? onReturn;
  final String? returnLabel;
}

/// The project workspace (React `ProjectWorkspace`): context heading with
/// the client owner link, header actions, quick actions, route-driven tabs
/// and the selected tab's [body].
class ProjectWorkspaceView extends StatelessWidget {
  const ProjectWorkspaceView({
    required this.project,
    required this.tab,
    required this.onTabSelected,
    required this.actions,
    required this.body,
    this.billCount,
    super.key,
  });

  final Project project;
  final WorkspaceTab tab;
  final ValueChanged<WorkspaceTab> onTabSelected;
  final ProjectWorkspaceActions actions;
  final Widget body;

  /// Bills awaiting attention, shown as the Bills tab count when known.
  final int? billCount;

  String? get _reason => actions.closedReason ?? actions.manageReason;

  @override
  Widget build(BuildContext context) {
    final a = actions;
    final returnLabel = a.returnLabel;
    final onReturn = a.onReturn;
    // Compact mobile already has a leading BackButton in the AppBar.
    final showInPageBack = context.screenSizeClass != ScreenSize.compact;
    return WorkspaceScaffold(
      eyebrow: 'Project workspace · ${project.clientName}',
      title: project.name,
      meta: [
        WorkspaceMetaItem(text: project.clientName, onTap: a.onOpenClient),
        WorkspaceMetaItem(text: project.category.label),
        if (project.place ?? project.siteAddress case final site?)
          WorkspaceMetaItem(text: site),
        WorkspaceMetaItem(text: formatArea(project.totalSqft)),
      ],
      status: StatusBadge(
        label: project.status.label,
        tone: project.status.tone,
      ),
      subtitle: project.totalSqftOverridden
          ? 'Total area set by an owner or administrator.'
          : 'Total area is ground + first floor.',
      actions: [
        if (showInPageBack && onReturn != null && returnLabel != null)
          ModuleAction(
            label: 'Back to $returnLabel',
            icon: LucideIcons.arrowLeft,
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: onReturn,
          ),
        if (showInPageBack)
          ModuleAction(
            label: 'Projects',
            icon: LucideIcons.arrowLeft,
            onPressed: a.onBackToProjects,
          ),
        ModuleAction(
          label: 'Add bill',
          icon: LucideIcons.plus,
          emphasis: ModuleActionEmphasis.primary,
          onPressed: a.onAddBill,
          disabledReason: a.onAddBill == null ? a.closedReason : null,
        ),
      ],
      moreActions: [
        ModuleAction(
          label: 'Edit project',
          icon: LucideIcons.pencil,
          onPressed: a.onEdit,
          disabledReason: a.onEdit == null ? _reason : null,
        ),
        if (a.onReopen case final reopen?)
          ModuleAction(
            label: 'Reopen project',
            icon: LucideIcons.rotateCcw,
            onPressed: reopen,
          ),
        ModuleAction(
          label: 'Refresh',
          icon: LucideIcons.refreshCw,
          onPressed: a.onRefresh,
        ),
      ],
      quickActions: [
        ModuleAction(
          label: 'Add quotation',
          icon: LucideIcons.fileText,
          onPressed: a.onAddQuotation,
          disabledReason: a.onAddQuotation == null ? _reason : null,
        ),
        ModuleAction(
          label: 'Add project credit',
          icon: LucideIcons.plus,
          onPressed: a.onAddCredit,
          disabledReason: a.onAddCredit == null ? _reason : null,
        ),
        ModuleAction(
          label: 'Add project debit',
          icon: LucideIcons.plus,
          onPressed: a.onAddDebit,
          disabledReason: a.onAddDebit == null
              ? (a.closedReason ??
                    'Only owners, administrators and site supervisors can add '
                        'project debits.')
              : null,
        ),
        ModuleAction(
          label: 'Add material bill',
          icon: LucideIcons.receipt,
          emphasis: ModuleActionEmphasis.primary,
          onPressed: a.onAddBill,
          disabledReason: a.onAddBill == null ? a.closedReason : null,
        ),
        ModuleAction(
          label: 'Add settlement',
          icon: LucideIcons.badgeCheck,
          onPressed: a.onAddSettlement,
          disabledReason: a.onAddSettlement == null ? _reason : null,
        ),
      ],
      tabs: ModuleOptionSet<WorkspaceTab>(
        options: [
          for (final t in WorkspaceTab.values)
            ModuleOption(
              value: t,
              label: t.label,
              count: t == WorkspaceTab.bills ? billCount : null,
            ),
        ],
        selected: tab,
        onChanged: onTabSelected,
      ),
      body: body,
    );
  }
}
