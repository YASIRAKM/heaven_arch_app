import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_bills.dart';
import 'package:heavens_architecture/features/projects/presentation/models/project_links.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_files_flows.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_dialogs.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_permissions.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/ledger_tab_view.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/overview_tab_view.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/plans_tab_view.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/project_records_tabs.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/project_workspace_view.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/settlements_tab_view.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/workspace_tab.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/projects/:projectId/workspace[/:tab]`. The project comes from the path
/// and is re-fetched, so a deep link or web refresh opens the same view.
/// The ledger range and bills page are URL query parameters.
class ProjectWorkspacePage extends ConsumerStatefulWidget {
  const ProjectWorkspacePage({
    required this.projectId,
    required this.uri,
    this.tab,
    super.key,
  });

  final String projectId;
  final String? tab;
  final Uri uri;

  @override
  ConsumerState<ProjectWorkspacePage> createState() =>
      _ProjectWorkspacePageState();
}

class _ProjectWorkspacePageState extends ConsumerState<ProjectWorkspacePage> {
  static const _closedReason =
      'This project is closed by a finalized settlement. An owner can reopen '
      'it.';
  static const _manageReason = 'Only an owner or administrator can do this.';

  String get _id => widget.projectId;
  WorkspaceTab get _tab => WorkspaceTab.fromSlug(widget.tab);

  DateTime? _date(String key) {
    final raw = widget.uri.queryParameters[key];
    if (raw == null) return null;
    try {
      return DateOnly.parse(raw);
    } on FormatException {
      return null;
    }
  }

  ProjectLedgerParams get _ledgerParams => ProjectLedgerParams(
    projectId: _id,
    from: _date(ProjectsQuery.from),
    to: _date(ProjectsQuery.to),
  );

  ProjectBillsParams get _billsParams => ProjectBillsParams(
    projectId: _id,
    page:
        int.tryParse(
          widget.uri.queryParameters[ProjectsQuery.billsPage] ?? '',
        ) ??
        1,
  );

  void _goTab(WorkspaceTab tab, {Map<String, String> query = const {}}) {
    if (tab == WorkspaceTab.overview) {
      context.goNamed(
        AppRoutes.projectWorkspaceName,
        pathParameters: {RouteParams.projectId: _id},
        queryParameters: query,
      );
    } else {
      context.goNamed(
        AppRoutes.projectWorkspaceTabName,
        pathParameters: {RouteParams.projectId: _id, RouteParams.tab: tab.slug},
        queryParameters: query,
      );
    }
  }

  /// Whether this page's shell branch was showing at the last dependency
  /// change; null before the first one.
  bool? _visible;
  bool _refreshScheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The shell is an indexed stack: this branch stays mounted, with tickers
    // off, while another destination shows. Money posted there (a client
    // receipt in Advances, a settlement, a cashbook entry) changes this
    // project's balance and ledger, so becoming visible again re-fetches,
    // however the user came back (nav destination, back link or snackbar).
    final visible = TickerMode.of(context);
    final was = _visible;
    _visible = visible;
    if (was == false && visible) _scheduleRefresh();
  }

  /// One refresh after this frame, however many triggers arrive in it.
  void _scheduleRefresh() {
    if (_refreshScheduled) return;
    _refreshScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshScheduled = false;
      if (mounted) _refresh();
    });
  }

  /// The way back from a handoff. No refresh marker: money posted in the
  /// other module bumps `LedgerRevision`, which these reads watch (F13).
  ReturnContext get _here =>
      ReturnContext(path: widget.uri.toString(), label: 'Project workspace');

  /// A handoff to another module's route, carrying this project and the way
  /// back here.
  void _handoff(
    String routeName, {
    Map<String, String> pathParameters = const {},
    Map<String, String> query = const {},
  }) {
    context.go(
      GoRouter.of(context).namedLocation(
        routeName,
        pathParameters: pathParameters,
        queryParameters: {...query, ..._here.toQueryParameters()},
      ),
    );
  }

  Map<String, String> get _projectQuery => {
    ProjectHandoffQuery.projectId: _id,
  };

  void _refresh() {
    ref
      ..invalidate(projectDetailProvider(_id))
      ..invalidate(projectLedgerProvider)
      ..invalidate(projectQuotationsProvider(_id))
      ..invalidate(projectBillsProvider)
      ..invalidate(projectSettlementsProvider(_id))
      ..invalidate(settlementPreviewProvider(_id))
      ..invalidate(projectAssignmentsProvider(_id))
      ..invalidate(projectAttachmentsProvider(_id));
  }

  Future<void> _assign(
    List<BusinessMember> members,
    List<String> assignedIds,
  ) async {
    final options = assignableMembers(members, assignedIds);
    if (options.isEmpty) {
      context.showSnackBar(
        'Every active site supervisor and viewer is already assigned.',
      );
      return;
    }
    final saved = await showAssignMemberDialog(
      context,
      ref,
      projectId: _id,
      members: options,
    );
    if (saved != null && mounted) {
      context.showSnackBar('${saved.fullName} can now see this project.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(projectDetailProvider(_id));
    final permissions = ProjectPermissions(ref.watch(currentUserRoleProvider));
    return AsyncValueView<ProjectDetail>(
      value: detail,
      onRetry: () => ref.invalidate(projectDetailProvider(_id)),
      onBack: () => context.goNamed(AppRoutes.projectsName),
      backLabel: 'Back to projects',
      loadingMessage: 'Loading project',
      data: (context, detail, _) => _workspace(detail, permissions),
    );
  }

  void _addQuotation(ProjectDetail detail) {
    final launcher = ref.read(workspaceActionLauncherProvider);
    if (launcher == null) {
      _handoff(AppRoutes.quotationsName, query: _projectQuery);
      return;
    }
    unawaited(
      launcher.addQuotation(context, ref, detail: detail, onSaved: _refresh),
    );
  }

  void _addCredit(ProjectDetail detail) {
    final launcher = ref.read(workspaceActionLauncherProvider);
    if (launcher == null) {
      _handoff(
        AppRoutes.advancesName,
        query: {
          ..._projectQuery,
          ProjectHandoffQuery.flow: ProjectHandoffQuery.clientFlow,
          ProjectHandoffQuery.action: ProjectHandoffQuery.recordAction,
        },
      );
      return;
    }
    unawaited(
      launcher.addCredit(context, ref, detail: detail, onSaved: _refresh),
    );
  }

  void _addBill(ProjectDetail detail) {
    final launcher = ref.read(workspaceActionLauncherProvider);
    if (launcher == null) {
      _handoff(AppRoutes.materialsName, query: _projectQuery);
      return;
    }
    unawaited(
      launcher.addBill(context, ref, detail: detail, onSaved: _refresh),
    );
  }

  void _addSettlement(ProjectDetail detail) {
    final launcher = ref.read(workspaceActionLauncherProvider);
    if (launcher == null) {
      _handoff(AppRoutes.settlementName, query: _projectQuery);
      return;
    }
    unawaited(
      launcher.addSettlement(context, ref, detail: detail, onSaved: _refresh),
    );
  }

  Future<void> _addDebit(
    ProjectDetail detail,
    ProjectPermissions permissions,
  ) async {
    final kind = await showAddProjectDebitDialog(
      context,
      projectName: detail.project.name,
      canManage: permissions.canManage,
    );
    if (kind == null || !mounted) return;
    switch (kind) {
      case ProjectDebitKind.materialBill:
        _addBill(detail);
      case ProjectDebitKind.siteExpense:
        final launcher = ref.read(workspaceActionLauncherProvider);
        if (launcher == null) {
          _handoff(AppRoutes.equipmentName, query: _projectQuery);
        } else {
          await launcher.addSiteExpense(
            context,
            ref,
            detail: detail,
            onSaved: _refresh,
          );
        }
      case ProjectDebitKind.payroll:
        _handoff(AppRoutes.payrollName);
    }
  }

  Widget _workspace(ProjectDetail detail, ProjectPermissions permissions) {
    final project = detail.project;
    final closed = project.isClosed;
    final canWrite = permissions.canManage && !closed;
    final canAddDebit = !closed && (canWrite || permissions.canDraftBills);
    final back = ReturnContext.fromUri(widget.uri);
    String? manageReason() => permissions.canManage ? null : _manageReason;
    return ProjectWorkspaceView(
      project: project,
      tab: _tab,
      onTabSelected: _goTab,
      actions: ProjectWorkspaceActions(
        onBackToProjects: () => context.goNamed(AppRoutes.projectsName),
        onOpenClient: () => _handoff(
          AppRoutes.clientProfileName,
          pathParameters: {RouteParams.clientId: project.clientId},
        ),
        onRefresh: _refresh,
        // Site Supervisors may draft bills (`POST /material-bills` is
        // Owner, Admin, Supervisor); Viewers may not.
        onAddBill: closed || !permissions.canDraftBills
            ? null
            : () => _addBill(detail),
        onAddQuotation: canWrite ? () => _addQuotation(detail) : null,
        onAddCredit: canWrite ? () => _addCredit(detail) : null,
        onAddDebit: canAddDebit
            ? () => unawaited(_addDebit(detail, permissions))
            : null,
        onAddSettlement: canWrite ? () => _addSettlement(detail) : null,
        onEdit: canWrite ? () => unawaited(_edit(detail)) : null,
        onReopen: closed && permissions.canReopen
            ? () => unawaited(_reopen(detail))
            : null,
        manageReason: manageReason(),
        closedReason: closed ? _closedReason : null,
        onReturn: back == null ? null : () => context.go(back.path),
        returnLabel: back?.label,
      ),
      body: _body(detail, permissions, canWrite: canWrite),
    );
  }

  Future<void> _edit(ProjectDetail detail) async {
    final saved = await showEditProjectDialog(context, ref, detail.project);
    if (saved != null && mounted) {
      context.showSnackBar('Project ${saved.name} saved.');
    }
  }

  Future<void> _uploadPlans(ProjectDetail detail) async {
    final created = await showPlanUploadFlow(
      context,
      ref,
      projectId: _id,
      projectName: detail.project.name,
    );
    if (created != null && mounted) {
      final n = created.length;
      context.showSnackBar('$n ${n == 1 ? 'file' : 'files'} added.');
    }
  }

  Future<void> _reopen(ProjectDetail detail) async {
    final saved = await showReopenProjectDialog(context, ref, detail.project);
    if (saved != null && mounted) {
      context.showSnackBar('Project ${saved.name} reopened.');
    }
  }

  Widget _body(
    ProjectDetail detail,
    ProjectPermissions permissions, {
    required bool canWrite,
  }) {
    final writeReason = detail.project.isClosed
        ? _closedReason
        : (permissions.canManage ? null : _manageReason);
    switch (_tab) {
      case WorkspaceTab.overview:
        final ledgerParams = ProjectLedgerParams(projectId: _id);
        final members = permissions.canManage
            ? ref.watch(businessMembersProvider).value
            : null;
        return OverviewTabView(
          detail: detail,
          ledger: ref.watch(projectLedgerProvider(ledgerParams)),
          assignments: ref.watch(projectAssignmentsProvider(_id)),
          onViewLedger: () => _goTab(WorkspaceTab.ledger),
          onRetryLedger: () =>
              ref.invalidate(projectLedgerProvider(ledgerParams)),
          onRetryAssignments: () =>
              ref.invalidate(projectAssignmentsProvider(_id)),
          onAssign: members == null
              ? null
              : () => unawaited(_assign(members, detail.assignedUserIds)),
          onUnassign: permissions.canManage
              ? (a) => unawaited(
                  showUnassignDialog(
                    context,
                    ref,
                    projectId: _id,
                    assignment: a,
                  ),
                )
              : null,
          closedNotice: detail.project.isClosed ? _closedReason : null,
        );
      case WorkspaceTab.plans:
        return PlansTabView(
          attachments: ref.watch(projectAttachmentsProvider(_id)),
          onOpen: (a) => unawaited(openProjectLink(context, ref, a.file.url)),
          onRefresh: () => ref.invalidate(projectAttachmentsProvider(_id)),
          // The API accepts uploads on a closed project (no closed check in
          // `ProjectService.AddAttachmentsAsync`), so only the role gates it.
          onAdd: permissions.canUploadPlans
              ? () => unawaited(_uploadPlans(detail))
              : null,
          addDisabledReason:
              'Only owners, administrators and site supervisors can add '
              'files.',
        );
      case WorkspaceTab.quotations:
        return QuotationsTabView(
          quotations: ref.watch(projectQuotationsProvider(_id)),
          onRetry: () => ref.invalidate(projectQuotationsProvider(_id)),
          onOpenInQuotations: () => _handoff(
            AppRoutes.quotationsName,
            query: ProjectLinks.quotationsQuery(_id),
          ),
          onOpen: (q) => _handoff(
            AppRoutes.quotationDetailName,
            pathParameters: {RouteParams.quotationId: q.id},
          ),
          onAdd: canWrite ? () => _addQuotation(detail) : null,
          addDisabledReason: writeReason,
        );
      case WorkspaceTab.bills:
        final params = _billsParams;
        return BillsTabView(
          bills: ref.watch(projectBillsProvider(params)),
          onRetry: () => ref.invalidate(projectBillsProvider(params)),
          onPageChanged: (page) => _goTab(
            WorkspaceTab.bills,
            query: {ProjectsQuery.billsPage: '$page'},
          ),
          onOpen: (b) => _handoff(
            AppRoutes.billDetailName,
            pathParameters: {RouteParams.billId: b.id},
          ),
          onAdd: detail.project.isClosed || !permissions.canDraftBills
              ? null
              : () => _addBill(detail),
          addDisabledReason: detail.project.isClosed
              ? _closedReason
              : 'Only owners, administrators and site supervisors can add '
                    'bills.',
        );
      case WorkspaceTab.ledger:
        final params = _ledgerParams;
        return LedgerTabView(
          ledger: ref.watch(projectLedgerProvider(params)),
          from: params.from,
          to: params.to,
          onRetry: () => ref.invalidate(projectLedgerProvider(params)),
          onExport: () => unawaited(
            showStatementExportFlow(
              context,
              ref,
              projectId: _id,
              projectName: detail.project.name,
              from: params.from,
              to: params.to,
            ),
          ),
          onOpenStatement: () => _handoff(
            AppRoutes.reportsName,
            query: ProjectLinks.statementQuery(
              projectId: _id,
              clientId: detail.project.clientId,
              from: params.from,
              to: params.to,
            ),
          ),
          onRangeChanged: (from, to) => _goTab(
            WorkspaceTab.ledger,
            query: {
              if (from != null) ProjectsQuery.from: DateOnly.format(from),
              if (to != null) ProjectsQuery.to: DateOnly.format(to),
            },
          ),
        );
      case WorkspaceTab.settlements:
        final canView = permissions.canViewSettlements;
        return SettlementsTabView(
          canView: canView,
          preview: canView
              ? ref.watch(settlementPreviewProvider(_id))
              : const AsyncLoading(),
          settlements: canView
              ? ref.watch(projectSettlementsProvider(_id))
              : const AsyncLoading(),
          onRetryPreview: () => ref.invalidate(settlementPreviewProvider(_id)),
          onRetrySettlements: () =>
              ref.invalidate(projectSettlementsProvider(_id)),
          onOpen: (s) {
            final id = s.id;
            if (id == null) return;
            _handoff(
              AppRoutes.settlementDetailName,
              pathParameters: {RouteParams.settlementId: id},
            );
          },
          onStart: canWrite ? () => _addSettlement(detail) : null,
          startDisabledReason: writeReason,
        );
    }
  }
}
