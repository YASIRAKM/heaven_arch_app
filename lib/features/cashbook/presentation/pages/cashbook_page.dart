import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/presentation/cashbook_route_query.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_movement_links.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_view_mapper.dart';
import 'package:heavens_architecture/features/cashbook/presentation/pages/cashbook_dialogs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_permissions.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_projects_link.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_queries.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_accounts_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_daybook_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_view.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// `/money/cashbook`. The tab, period, account, filter and search live in
/// the URL (`CashbookQuery`), so a refresh or shared link shows the same
/// view. A handoff with `sourceType` and `sourceId` opens that payment's
/// cash movement once the period loads.
class CashbookPage extends ConsumerStatefulWidget {
  const CashbookPage({required this.uri, super.key});

  final Uri uri;

  @override
  ConsumerState<CashbookPage> createState() => _CashbookPageState();
}

class _CashbookPageState extends ConsumerState<CashbookPage> {
  static const _searchDebounce = Duration(milliseconds: 300);

  Timer? _searchTimer;
  late String _search;
  ProviderSubscription<AsyncValue<Cashbook>>? _sourceListener;

  /// The handoff already handled, so a refresh of the period does not
  /// reopen it.
  String? _handledSource;

  CashbookRouteState get _state => CashbookRouteState.fromUri(widget.uri);
  ReturnContext? get _back => ReturnContext.fromUri(widget.uri);

  @override
  void initState() {
    super.initState();
    _search = _state.search;
    _armSourceHandoff();
  }

  @override
  void didUpdateWidget(CashbookPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final was = CashbookRouteState.fromUri(oldWidget.uri);
    if (_searchTimer?.isActive != true) _search = _state.search;
    if (was.sourceId != _state.sourceId || was.period != _state.period) {
      _armSourceHandoff();
    }
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    _sourceListener?.close();
    super.dispose();
  }

  void _armSourceHandoff() {
    _sourceListener?.close();
    _sourceListener = null;
    final state = _state;
    final sourceType = state.sourceType;
    final sourceId = state.sourceId;
    if (sourceType == null || sourceId == null) return;
    final key = '$sourceType/$sourceId';
    if (_handledSource == key) return;
    _sourceListener = ref.listenManual(
      cashbookProvider(state.period),
      fireImmediately: true,
      (_, next) {
        final book = next.value;
        if (book == null || next.isLoading || _handledSource == key) return;
        _handledSource = key;
        _sourceListener?.close();
        _sourceListener = null;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          final match = handoffCashMovement(
            book.entries,
            sourceType: sourceType,
            sourceId: sourceId,
          );
          if (match == null) {
            _snack(
              "This payment's cash movement is not in the selected period.",
            );
          } else {
            unawaited(_openEntry(match));
          }
        });
      },
    );
  }

  CashbookPermissions get _permissions =>
      CashbookPermissions(ref.watch(currentUserRoleProvider));

  void _go(CashbookRouteState next) => context.goNamed(
    AppRoutes.cashbookName,
    queryParameters: {
      ...next.toQueryParameters(),
      ...?_back?.toQueryParameters(),
    },
  );

  void _onSearchChanged(String text) {
    setState(() => _search = text);
    _searchTimer?.cancel();
    _searchTimer = Timer(_searchDebounce, () {
      if (mounted) _go(_state.copyWith(search: text));
    });
  }

  void _snack(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  List<CashAccount> get _accounts =>
      ref.read(cashbookAccountsProvider).value ?? const [];

  Future<void> _pickPeriod(Cashbook? book) async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
      initialDateRange: book == null
          ? null
          : DateTimeRange(
              start: DateTime(book.from.year, book.from.month, book.from.day),
              end: DateTime(book.to.year, book.to.month, book.to.day),
            ),
    );
    if (picked == null || !mounted) return;
    _go(
      _state.copyWith(
        from: DateOnly.from(picked.start),
        to: DateOnly.from(picked.end),
      ),
    );
  }

  Future<void> _recordMovement() async {
    final projects = ref.read(cashbookProjectOptionsProvider).value ?? const [];
    final saved = await showCashEntryDialog(
      context,
      ref,
      accounts: _accounts,
      projects: projects,
    );
    if (saved != null && mounted) _snack('Cash movement recorded.');
  }

  Future<void> _transfer() async {
    final saved = await showCashTransferDialog(
      context,
      ref,
      accounts: _accounts,
    );
    if (saved != null && mounted) _snack('Transfer recorded.');
  }

  Future<void> _reconcileShown(List<CashbookEntry> shown) async {
    final updated = await showReconcileShownDialog(
      context,
      ref,
      entryIds: [for (final e in shown) e.id],
    );
    if (updated != null && mounted) {
      _snack(
        '$updated ${updated == 1 ? 'entry' : 'entries'} marked reconciled.',
      );
    }
  }

  Future<void> _openEntry(CashbookEntry entry) async {
    final projectId = entry.projectId;
    final loaded =
        ref.read(cashbookProvider(_state.period)).value?.entries ??
        const <CashbookEntry>[];
    final updated = await showCashEntryDetailsDialog(
      context,
      ref,
      entry: entry,
      manageDisabledReason: CashbookPermissions(
        ref.read(currentUserRoleProvider),
      ).manageDisabledReason,
      onOpenProject: projectId == null ? null : () => _openProject(projectId),
      linked: linkedCashMovements(entry, loaded),
      onOpenLinked: (id) {
        final other = loaded.where((e) => e.id == id).firstOrNull;
        if (other != null && mounted) unawaited(_openEntry(other));
      },
    );
    if (updated != null && mounted) {
      _snack(
        entry.isReconciled
            ? 'Movement marked unreconciled.'
            : 'Movement marked reconciled.',
      );
    }
  }

  void _openProject(String projectId) => context.go(
    handoffLocation(
      GoRouter.of(context).namedLocation(
        AppRoutes.projectWorkspaceName,
        pathParameters: {RouteParams.projectId: projectId},
      ),
      returnTo: ReturnContext(
        path: widget.uri.toString(),
        label: 'Cashbook',
      ),
    ),
  );

  Future<void> _editAccount(CashAccount? account) async {
    final saved = await showCashAccountDialog(context, ref, account: account);
    if (saved != null && mounted) {
      _snack(account == null ? 'Cash account added.' : 'Cash account saved.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    return CashbookView(
      tab: state.tab,
      onTabChanged: (tab) => _go(state.copyWith(tab: tab)),
      daybook: (views) => _daybook(views, state),
      accounts: _accountsView,
    );
  }

  CashbookDaybookView _daybook(
    ModuleOptionSet<CashbookTab> views,
    CashbookRouteState state,
  ) {
    final permissions = _permissions;
    if (permissions.canManage) {
      // Keeps project options warm for "Record movement".
      ref.watch(cashbookProjectOptionsProvider);
    }
    final reason = permissions.manageDisabledReason;
    final book = ref.watch(cashbookProvider(state.period));
    final accounts = ref.watch(cashbookAccountsProvider).value ?? const [];
    final loaded = book.value;
    final shown = loaded == null
        ? const <CashbookEntry>[]
        : filterCashbookEntries(
            loaded.entries,
            filter: state.filter,
            search: _search,
          );
    final hasActiveAccount = accounts.any((a) => a.isActive);
    final noAccountReason = hasActiveAccount
        ? null
        : 'Add an active cash account first.';
    final reconcileReason =
        reason ??
        (shown.isEmpty
            ? 'No unreconciled movements are shown.'
            : shown.length > CashbookRules.reconcileMax
            ? 'Narrow the period to ${CashbookRules.reconcileMax} movements '
                  'or fewer.'
            : null);
    final back = _back;
    return CashbookDaybookView(
      views: views,
      entries: book.whenData((b) {
        final items = [for (final e in shown) cashEntryViewData(e)];
        return Paged(
          items: items,
          page: 1,
          pageSize: items.isEmpty ? 1 : items.length,
          totalCount: items.length,
          totalPages: 1,
        );
      }),
      summary: loaded == null ? null : cashbookSummaryViewData(loaded),
      filter: state.filter,
      onFilterChanged: (f) => _go(state.copyWith(filter: f)),
      search: _search,
      onSearchChanged: _onSearchChanged,
      periodLabel: loaded == null
          ? (state.from == null && state.to == null
                ? 'This month'
                : _range(state.from, state.to))
          : _range(loaded.from, loaded.to),
      onPickPeriod: () => unawaited(_pickPeriod(loaded)),
      accountOptions: [
        const ModuleOption<String?>(value: null, label: 'All accounts'),
        for (final a in accounts)
          ModuleOption<String?>(value: a.id, label: a.name),
      ],
      selectedAccountId: state.accountId,
      onAccountChanged: (id) => _go(
        id == null
            ? state.copyWith(clearAccount: true)
            : state.copyWith(accountId: id),
      ),
      onOpenEntry: (view) {
        final entry = loaded?.entries.where((e) => e.id == view.id).firstOrNull;
        if (entry != null) unawaited(_openEntry(entry));
      },
      onRecordMovement: reason == null && noAccountReason == null
          ? () => unawaited(_recordMovement())
          : null,
      recordDisabledReason: reason ?? noAccountReason,
      onTransfer:
          reason == null && accounts.where((a) => a.isActive).length >= 2
          ? () => unawaited(_transfer())
          : null,
      transferDisabledReason:
          reason ??
          (accounts.where((a) => a.isActive).length < 2
              ? 'A transfer needs two active accounts.'
              : null),
      onReconcileShown: reconcileReason == null
          ? () => unawaited(_reconcileShown(shown))
          : null,
      reconcileDisabledReason: reconcileReason,
      onRetry: () => ref.invalidate(cashbookProvider(state.period)),
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
    );
  }

  CashAccountsView _accountsView(ModuleOptionSet<CashbookTab> views) {
    final permissions = _permissions;
    final accounts = ref.watch(cashbookAccountsProvider);
    final list = accounts.value ?? const <CashAccount>[];
    return CashAccountsView(
      views: views,
      accounts: accounts.whenData((all) {
        final items = [for (final a in all) cashAccountViewData(a)];
        return Paged(
          items: items,
          page: 1,
          pageSize: items.isEmpty ? 1 : items.length,
          totalCount: items.length,
          totalPages: 1,
        );
      }),
      onAddAccount: permissions.canManage
          ? () => unawaited(_editAccount(null))
          : null,
      onEditAccount: permissions.canManage
          ? (view) {
              final account = list.where((a) => a.id == view.id).firstOrNull;
              if (account != null) unawaited(_editAccount(account));
            }
          : null,
      manageDisabledReason: permissions.manageDisabledReason,
      onRetry: () => ref.invalidate(cashbookAccountsProvider),
    );
  }

  static String _range(DateTime? from, DateTime? to) => [
    if (from != null) formatDate(from) else 'Month start',
    if (to != null) formatDate(to) else 'today',
  ].join(' – ');
}
