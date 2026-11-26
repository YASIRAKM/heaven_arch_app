import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_entry_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_summary_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_accounts_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_daybook_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_view.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/cashbook_fixtures.dart';

void _noop() {}

final class _Calls {
  CashbookTab? tab;
  CashbookFilter? filter;
  String? search;
  String? account = 'unset';
  CashEntryViewData? opened;
  CashAccountViewData? edited;
  int periodTaps = 0;
  int recordTaps = 0;
  int transferTaps = 0;
  int reconcileTaps = 0;
  int addAccountTaps = 0;
  int retries = 0;
  int returns = 0;
}

Widget _view({
  _Calls? calls,
  CashbookTab tab = CashbookTab.daybook,
  AsyncValue<Paged<CashEntryViewData>>? entries,
  CashbookSummaryViewData? summary,
  bool noSummary = false,
  AsyncValue<Paged<CashAccountViewData>>? accounts,
  CashbookFilter filter = CashbookFilter.all,
  bool canManage = true,
  ReturnContext? returnContext,
}) {
  final c = calls ?? _Calls();
  return Scaffold(
    body: CashbookView(
      tab: tab,
      onTabChanged: (value) => c.tab = value,
      daybook: (views) => CashbookDaybookView(
        views: views,
        entries: entries ?? AsyncValue.data(onePage(cashEntries)),
        summary: noSummary ? null : summary ?? cashbookSummary,
        filter: filter,
        onFilterChanged: (value) => c.filter = value,
        search: '',
        onSearchChanged: (value) => c.search = value,
        periodLabel: '01 Oct 2026 – 31 Dec 2026',
        onPickPeriod: () => c.periodTaps++,
        accountOptions: const [
          ModuleOption<String?>(value: null, label: 'All accounts'),
          ModuleOption<String?>(value: 'a1', label: 'Cash in hand'),
          ModuleOption<String?>(value: 'a2', label: 'Bank'),
        ],
        selectedAccountId: null,
        onAccountChanged: (value) => c.account = value,
        onOpenEntry: (entry) => c.opened = entry,
        onRecordMovement: canManage ? () => c.recordTaps++ : null,
        recordDisabledReason: canManage
            ? null
            : 'Only an Owner or Administrator can record cash movements.',
        onTransfer: canManage ? () => c.transferTaps++ : null,
        onReconcileShown: canManage ? () => c.reconcileTaps++ : null,
        onRetry: () => c.retries++,
        returnContext: returnContext,
        onReturn: () => c.returns++,
      ),
      accounts: (views) => CashAccountsView(
        views: views,
        accounts: accounts ?? AsyncValue.data(onePage(cashAccounts)),
        onAddAccount: canManage ? () => c.addAccountTaps++ : null,
        onEditAccount: canManage ? (account) => c.edited = account : null,
        onRetry: _noop,
      ),
    ),
  );
}

Future<void> _setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Scrolls the page header away so the records card fills the viewport.
/// The rows are lazily built, so they exist only once they are on screen.
Future<void> _scrollToRecords(WidgetTester tester) async {
  await tester.drag(find.byType(NestedScrollView), const Offset(0, -4000));
  await tester.pumpAndSettle();
}

void main() {
  for (final width in [400.0, 1280.0]) {
    final label = width < 600 ? 'compact' : 'expanded';

    group('daybook at $label', () {
      testWidgets('shows the header, metrics, balance panel and rows', (
        tester,
      ) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_view());

        expect(find.text('Cashbook & daybook'), findsOneWidget);
        expect(find.text('Opening balance'), findsWidgets);
        expect(find.text('Opening-to-closing balance'), findsOneWidget);

        await _scrollToRecords(tester);
        expect(find.textContaining('Bank charges'), findsWidgets);
        expect(find.text('3 records'), findsOneWidget);
      });

      testWidgets('offers the way back after a handoff', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(
          _view(
            calls: calls,
            returnContext: const ReturnContext(
              path: '/money/vendors',
              label: 'Vendors & payables',
            ),
          ),
        );

        await tester.tap(find.text('Back to Vendors & payables'));
        expect(calls.returns, 1);
      });

      testWidgets('shows no way back without a handoff', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_view());

        expect(find.textContaining('Back to'), findsNothing);
      });

      testWidgets('shows loading before the first page', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(
          _view(
            entries: const AsyncValue.loading(),
            noSummary: true,
          ),
        );

        expect(find.byType(LoadingState), findsOneWidget);
        expect(find.text('Opening-to-closing balance'), findsNothing);
      });

      testWidgets('shows an error with retry', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(
          _view(
            calls: calls,
            noSummary: true,
            entries: const AsyncValue.error(
              Failure.server(message: 'Server unavailable'),
              StackTrace.empty,
            ),
          ),
        );

        expect(find.byType(ErrorState), findsOneWidget);
        await tester.tap(find.text('Try again'));
        expect(calls.retries, 1);
      });

      testWidgets('shows the empty copy for an empty period', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(
          _view(entries: AsyncValue.data(onePage(const <CashEntryViewData>[]))),
        );
        await _scrollToRecords(tester);

        expect(find.text('No cash movements in this period'), findsOneWidget);
      });

      testWidgets('reports the row action with its entry', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_view(calls: calls));
        await _scrollToRecords(tester);

        await tester.ensureVisible(find.text('View source').first);
        await tester.tap(find.text('View source').first);
        expect(calls.opened?.id, 'e1');
      });

      testWidgets('reports filter, period and record taps', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_view(calls: calls));

        await tester.tap(find.text('Record cash movement').first);
        await _scrollToRecords(tester);
        await tester.ensureVisible(
          find.byKey(const ValueKey('filter-Inflows')),
        );
        await tester.tap(find.byKey(const ValueKey('filter-Inflows')));
        await tester.ensureVisible(
          find.byKey(const ValueKey('cashbook-period')),
        );
        await tester.tap(find.byKey(const ValueKey('cashbook-period')));

        expect(calls.recordTaps, 1);
        expect(calls.filter, CashbookFilter.inflows);
        expect(calls.periodTaps, 1);
      });

      testWidgets('reports the chosen account', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_view(calls: calls));
        await _scrollToRecords(tester);

        await tester.ensureVisible(
          find.byKey(const ValueKey('cashbook-account')),
        );
        await tester.tap(find.byKey(const ValueKey('cashbook-account')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('cashbook-account-2')));
        // The menu reports the choice after it has closed.
        await tester.pumpAndSettle();

        expect(calls.account, 'a2');
      });

      testWidgets('offers bulk reconcile only on the Unreconciled filter', (
        tester,
      ) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_view());
        expect(find.text('Mark shown reconciled'), findsNothing);

        await tester.pumpApp(_view(filter: CashbookFilter.unreconciled));
        expect(find.text('Mark shown reconciled'), findsOneWidget);
      });

      testWidgets('disables writes with a reason for read-only roles', (
        tester,
      ) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_view(canManage: false));

        final button = tester.widget<FilledButton>(
          find.ancestor(
            of: find.text('Record cash movement').first,
            matching: find.byWidgetPredicate((w) => w is FilledButton),
          ),
        );
        expect(button.onPressed, isNull);
        expect(
          find.byTooltip(
            'Only an Owner or Administrator can record cash movements.',
          ),
          findsWidgets,
        );
      });

      testWidgets('switches to the accounts view', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_view(calls: calls));

        await tester.tap(find.text('Accounts').first);
        expect(calls.tab, CashbookTab.accounts);
      });
    });

    group('accounts at $label', () {
      testWidgets('lists accounts with balances and edits a row', (
        tester,
      ) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_view(calls: calls, tab: CashbookTab.accounts));

        expect(find.textContaining('Cash in hand'), findsWidgets);
        expect(find.text('−₹28,431.00'), findsOneWidget);

        await tester.ensureVisible(find.text('Edit account').first);
        await tester.tap(find.text('Edit account').first);
        expect(calls.edited?.id, 'a1');
      });

      testWidgets('shows the empty copy with Add account', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(
          _view(
            calls: calls,
            tab: CashbookTab.accounts,
            accounts: AsyncValue.data(
              onePage(const <CashAccountViewData>[]),
            ),
          ),
        );

        expect(find.text('No cash accounts yet'), findsOneWidget);
        await tester.tap(find.text('Add account').last);
        expect(calls.addAccountTaps, 1);
      });

      testWidgets('hides the row action for read-only roles', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(
          _view(tab: CashbookTab.accounts, canManage: false),
        );

        expect(find.text('Edit account'), findsNothing);
      });
    });
  }

  testLayoutMatrix('daybook', _view);
  testLayoutMatrix('accounts', () => _view(tab: CashbookTab.accounts));
}
