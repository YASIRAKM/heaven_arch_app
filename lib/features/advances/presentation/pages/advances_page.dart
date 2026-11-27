import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/presentation/pages/advance_dialogs.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advance_permissions.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_queries.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_detail_dialog.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/client_receipts_view.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/employee_advances_view.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// `/money/advances`. The flow, the chosen project or employee and the
/// status filter live in the URL, so a refresh or shared link shows the same
/// view. The project workspace hands off with
/// `flow=client&projectId=…&action=record`, which opens the receipt form
/// once the project has loaded.
class AdvancesPage extends ConsumerStatefulWidget {
  const AdvancesPage({required this.uri, super.key});

  final Uri uri;

  @override
  ConsumerState<AdvancesPage> createState() => _AdvancesPageState();
}

/// The `:tab` value of the project workspace ledger (projects feature
/// `WorkspaceTab.ledger.slug`; features may not share presentation code).
const _ledgerTab = 'ledger';

class _AdvancesPageState extends ConsumerState<AdvancesPage> {
  ProviderSubscription<AsyncValue<AdvanceProjectSummary>>? _autoRecord;

  /// One-shot guard: a refresh of the summary must not reopen the form.
  bool _autoRecordPending = false;

  Map<String, String> get _q => widget.uri.queryParameters;
  AdvanceFlow get _flow => AdvanceFlow.fromSlug(_q[AdvancesQuery.flow]);
  String? get _projectId => _nonBlank(_q[AdvancesQuery.projectId]);
  String? get _employeeId => _nonBlank(_q[AdvancesQuery.employeeId]);
  ReturnContext? get _back => ReturnContext.fromUri(widget.uri);

  static String? _nonBlank(String? value) =>
      value == null || value.trim().isEmpty ? null : value;

  @override
  void initState() {
    super.initState();
    _armAutoRecord(widget.uri);
  }

  @override
  void didUpdateWidget(AdvancesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final was = oldWidget.uri.queryParameters;
    if (_q[AdvancesQuery.action] != was[AdvancesQuery.action] ||
        _projectId != was[AdvancesQuery.projectId]) {
      _armAutoRecord(widget.uri);
    }
  }

  @override
  void dispose() {
    _autoRecord?.close();
    super.dispose();
  }

  /// Opens the receipt form once for a `action=record` handoff, after the
  /// project loads, and only when the role may record and the project is
  /// open. The action is dropped from the URL once the form closes, so a
  /// refresh does not reopen it.
  void _armAutoRecord(Uri uri) {
    _autoRecord?.close();
    _autoRecord = null;
    _autoRecordPending = false;
    final q = uri.queryParameters;
    final projectId = _nonBlank(q[AdvancesQuery.projectId]);
    if (q[AdvancesQuery.action] != AdvancesQuery.recordAction ||
        projectId == null ||
        AdvanceFlow.fromSlug(q[AdvancesQuery.flow]) != AdvanceFlow.client) {
      return;
    }
    _autoRecordPending = true;
    _autoRecord = ref.listenManual(
      advanceProjectSummaryProvider(projectId),
      fireImmediately: true,
      (_, next) {
        if (!_autoRecordPending || next.isLoading) return;
        _autoRecordPending = false;
        _autoRecord?.close();
        _autoRecord = null;
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (!mounted) return;
          final summary = next.value;
          final permissions = AdvancePermissions(
            ref.read(currentUserRoleProvider),
          );
          if (summary != null &&
              !summary.project.isClosed &&
              permissions.canRecordClientReceipt) {
            await _record(summary);
          }
          // Dropped after the form closes, so navigation never disturbs an
          // open dialog.
          if (mounted) _go(dropAction: true);
        });
      },
    );
  }

  /// Navigates to this page with changed URL state, keeping the way back.
  void _go({
    AdvanceFlow? flow,
    String? projectId,
    String? employeeId,
    String? status,
    bool keepStatus = true,
    bool dropAction = false,
  }) {
    final f = flow ?? _flow;
    final project = projectId ?? _projectId;
    final employee = employeeId ?? _employeeId;
    final s = keepStatus ? (status ?? _q[AdvancesQuery.status]) : status;
    final action = dropAction ? null : _q[AdvancesQuery.action];
    context.goNamed(
      AppRoutes.advancesName,
      queryParameters: {
        AdvancesQuery.flow: f.slug,
        AdvancesQuery.projectId: ?project,
        AdvancesQuery.employeeId: ?employee,
        AdvancesQuery.status: ?s,
        if (action != null && !dropAction) AdvancesQuery.action: action,
        ...?_back?.toQueryParameters(),
      },
    );
  }

  ReturnContext get _here =>
      ReturnContext(path: widget.uri.toString(), label: 'Advances');

  void _openProjectLedger(String projectId) => context.go(
    GoRouter.of(context).namedLocation(
      AppRoutes.projectWorkspaceTabName,
      pathParameters: {
        RouteParams.projectId: projectId,
        RouteParams.tab: _ledgerTab,
      },
      queryParameters: _here.toQueryParameters(),
    ),
  );

  void _openCashbook({
    required String sourceType,
    required String sourceId,
    required DateTime date,
  }) {
    final day = DateOnly.format(date);
    context.go(
      GoRouter.of(context).namedLocation(
        AppRoutes.cashbookName,
        queryParameters: {
          CashbookQuery.sourceType: sourceType,
          CashbookQuery.sourceId: sourceId,
          CashbookQuery.from: day,
          CashbookQuery.to: day,
          ..._here.toQueryParameters(),
        },
      ),
    );
  }

  void _showSnack(
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: actionLabel == null || onAction == null
              ? null
              : SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }

  List<CashAccountOption> get _accounts =>
      ref.read(cashAccountsProvider).value ?? const [];

  Future<void> _record(AdvanceProjectSummary summary) async {
    final saved = await showRecordClientReceiptDialog(
      context,
      ref,
      summary: summary,
      accounts: _accounts,
    );
    if (saved == null || !mounted) return;
    _showSnack(
      'Receipt of ${formatMoney(saved.amount)} recorded: project credit and '
      'cashbook inflow posted.',
      actionLabel: 'View ledger',
      onAction: () => _openProjectLedger(saved.projectId),
    );
  }

  Future<void> _pay(AdvanceEmployee employee) async {
    final saved = await showPayEmployeeAdvanceDialog(
      context,
      ref,
      employee: employee,
      accounts: _accounts,
    );
    if (saved == null || !mounted) return;
    _showSnack(
      'Advance of ${formatMoney(saved.amount)} paid to ${employee.fullName}: '
      'cashbook outflow posted.',
    );
  }

  Future<void> _chooseProject() async {
    final id = await showProjectPicker(context);
    if (id != null && mounted) _go(projectId: id, dropAction: true);
  }

  Future<void> _chooseEmployee() async {
    final id = await showEmployeePicker(context);
    if (id != null && mounted) _go(employeeId: id, dropAction: true);
  }

  String _accountName(String id) {
    final all =
        ref.read(allCashAccountsProvider).value ??
        ref.read(cashAccountsProvider).value;
    final account = all?.where((a) => a.id == id).firstOrNull;
    return account == null ? '—' : '${account.name} · ${account.type.label}';
  }

  Future<void> _openReceipt(
    ClientAdvance r,
    AdvancePermissions p,
  ) => showDialog<void>(
    context: context,
    builder: (dialogContext) => AdvanceDetailDialog(
      title: 'Client receipt',
      subtitle: formatMoney(r.amount),
      statusLabel: r.status.label,
      statusTone: r.status.tone,
      fields: [
        DetailField(label: 'Date received', value: formatDate(r.receivedDate)),
        DetailField(label: 'Amount', value: formatMoney(r.amount)),
        DetailField(label: 'Payment method', value: r.mode.label),
        if (p.canSeeCashAccounts)
          DetailField(label: 'Account', value: _accountName(r.cashAccountId)),
        DetailField(label: 'Reference', value: r.reference),
        DetailField(label: 'Note', value: r.notes),
        DetailField(label: 'Recorded', value: formatDateTime(r.createdAtUtc)),
      ],
      actions: [
        ModuleAction(
          label: 'Open project ledger',
          icon: LucideIcons.bookOpen,
          onPressed: () {
            Navigator.of(dialogContext).pop();
            _openProjectLedger(r.projectId);
          },
        ),
        if (p.canSeeCashAccounts)
          ModuleAction(
            label: 'Open cashbook',
            icon: LucideIcons.wallet,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              _openCashbook(
                sourceType: CashSourceTypes.clientAdvance,
                sourceId: r.id,
                date: r.receivedDate,
              );
            },
          ),
      ],
      onClose: () => Navigator.of(dialogContext).pop(),
    ),
  );

  Future<void> _openAdvance(
    EmployeeAdvance a,
    AdvancePermissions p,
  ) => showDialog<void>(
    context: context,
    builder: (dialogContext) => AdvanceDetailDialog(
      title: 'Salary advance',
      subtitle: formatMoney(a.amount),
      statusLabel: a.status.label,
      statusTone: a.status.tone,
      fields: [
        DetailField(label: 'Issue date', value: formatDate(a.advanceDate)),
        DetailField(label: 'Amount', value: formatMoney(a.amount)),
        DetailField(label: 'Reason', value: a.reason),
        DetailField(label: 'Paid from', value: _accountName(a.cashAccountId)),
        DetailField(
          label: 'Payroll recovery',
          value: a.payrollRecovery,
        ),
        DetailField(label: 'Recorded', value: formatDateTime(a.createdAtUtc)),
      ],
      actions: [
        if (p.canSeeCashAccounts)
          ModuleAction(
            label: 'Open cashbook',
            icon: LucideIcons.wallet,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              _openCashbook(
                sourceType: CashSourceTypes.employeeAdvance,
                sourceId: a.id,
                date: a.advanceDate,
              );
            },
          ),
        if (p.canCancelEmployeeAdvance && a.isCancellable)
          ModuleAction(
            label: 'Cancel advance',
            icon: LucideIcons.ban,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              unawaited(_cancel(a));
            },
          ),
      ],
      onClose: () => Navigator.of(dialogContext).pop(),
    ),
  );

  Future<void> _cancel(EmployeeAdvance a) async {
    final saved = await showCancelEmployeeAdvanceDialog(
      context,
      ref,
      advance: a,
    );
    if (saved == null || !mounted) return;
    _showSnack(
      'Advance of ${formatMoney(saved.amount)} cancelled: cash outflow '
      'reversed.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final permissions = AdvancePermissions(ref.watch(currentUserRoleProvider));
    if (permissions.canSeeCashAccounts) {
      // Keeps the account list warm for the forms and detail.
      ref
        ..watch(cashAccountsProvider)
        ..watch(allCashAccountsProvider);
    }
    return switch (_flow) {
      AdvanceFlow.client => _client(permissions),
      AdvanceFlow.employee => _employee(permissions),
    };
  }

  Widget _client(AdvancePermissions p) {
    final id = _projectId;
    final project = id == null
        ? null
        : ref.watch(advanceProjectSummaryProvider(id));
    final receipts = id == null ? null : ref.watch(clientAdvancesProvider(id));
    final summary = project?.value;
    final back = _back;
    final String? reason;
    if (!p.canRecordClientReceipt) {
      reason = 'Only an owner or administrator can record client receipts.';
    } else if (summary == null) {
      reason = 'Choose a project first.';
    } else if (summary.project.isClosed) {
      reason = 'This project is closed. An owner can reopen it.';
    } else {
      reason = null;
    }
    return ClientReceiptsView(
      project: project,
      receipts: receipts,
      status: RecordStatus.values.asNameMap()[_q[AdvancesQuery.status]],
      actions: ClientReceiptsActions(
        onFlowChanged: (flow) => _go(flow: flow, keepStatus: false),
        onStatusChanged: (s) => _go(status: s?.name, keepStatus: s != null),
        onChooseProject: () => unawaited(_chooseProject()),
        onOpen: (r) => unawaited(_openReceipt(r, p)),
        onRetry: () {
          if (id == null) return;
          ref
            ..invalidate(advanceProjectSummaryProvider(id))
            ..invalidate(clientAdvancesProvider(id));
        },
        onRecord: reason == null && summary != null
            ? () => unawaited(_record(summary))
            : null,
        recordDisabledReason: reason,
        onOpenProjectLedger: id == null ? null : () => _openProjectLedger(id),
        onReturn: back == null ? null : () => context.go(back.path),
        returnLabel: back?.label,
      ),
    );
  }

  Widget _employee(AdvancePermissions p) {
    final id = p.canViewEmployeeAdvances ? _employeeId : null;
    final employee = id == null ? null : ref.watch(advanceEmployeeProvider(id));
    final advances = id == null
        ? null
        : ref.watch(employeeAdvancesProvider(id));
    final person = employee?.value;
    final back = _back;
    final String? reason;
    if (!p.canPayEmployeeAdvance) {
      reason = 'Only an owner or administrator can issue employee advances.';
    } else if (person == null) {
      reason = 'Choose an employee first.';
    } else if (!person.isActive) {
      reason = 'Inactive employees cannot receive a new advance.';
    } else {
      reason = null;
    }
    return EmployeeAdvancesView(
      canView: p.canViewEmployeeAdvances,
      employee: employee,
      advances: advances,
      status: AdvanceStatus.values.asNameMap()[_q[AdvancesQuery.status]],
      actions: EmployeeAdvancesActions(
        onFlowChanged: (flow) => _go(flow: flow, keepStatus: false),
        onStatusChanged: (s) => _go(status: s?.name, keepStatus: s != null),
        onChooseEmployee: () => unawaited(_chooseEmployee()),
        onOpen: (a) => unawaited(_openAdvance(a, p)),
        onRetry: () {
          if (id == null) return;
          ref
            ..invalidate(advanceEmployeeProvider(id))
            ..invalidate(employeeAdvancesProvider(id));
        },
        onPay: reason == null && person != null
            ? () => unawaited(_pay(person))
            : null,
        payDisabledReason: reason,
        onReturn: back == null ? null : () => context.go(back.path),
        returnLabel: back?.label,
      ),
    );
  }
}
