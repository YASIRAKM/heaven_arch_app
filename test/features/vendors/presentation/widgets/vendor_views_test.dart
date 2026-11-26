import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_detail_tab.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_detail_view.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_directory_view.dart';

import '../../../../helpers/pump_app.dart';
import '../../fixtures/vendor_fixtures.dart';

const _compact = Size(400, 800);
const _expanded = Size(1280, 800);

Future<void> _pump(WidgetTester tester, Size size, Widget child) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpApp(Scaffold(body: child));
  await tester.pump();
}

VendorDirectoryView _directory({
  AsyncValue<Paged<Vendor>>? records,
  VoidCallback? onAdd,
  ValueChanged<Vendor>? onOpen,
  ValueChanged<VendorDirectoryFilter>? onFilter,
  VoidCallback? onRetry,
}) => VendorDirectoryView(
  records: records ?? AsyncData(pagedVendors()),
  filter: VendorDirectoryFilter.active,
  search: '',
  onSearchChanged: (_) {},
  onFilterChanged: onFilter ?? (_) {},
  onPageChanged: (_) {},
  onOpenVendor: onOpen ?? (_) {},
  onRetry: onRetry ?? () {},
  onAddVendor: onAdd,
);

VendorDetailView _detail({
  AsyncValue<Vendor>? vendor,
  VendorDetailTab tab = VendorDetailTab.statement,
  bool canManage = true,
  AsyncValue<VendorLedger>? ledger,
  AsyncValue<List<VendorPayment>>? payments,
  ValueChanged<String>? onOpenBill,
  ValueChanged<VendorDetailTab>? onTab,
  VoidCallback? onBack,
  VoidCallback? onEdit,
}) => VendorDetailView(
  vendor: vendor ?? AsyncData(sampleVendor()),
  tab: tab,
  tabs: VendorDetailTab.available(canManage: canManage),
  ledger: ledger ?? AsyncData(sampleLedger()),
  payments: payments ?? AsyncData([samplePayment()]),
  period: const VendorLedgerPeriod(),
  onRetryVendor: () {},
  onBack: onBack ?? () {},
  onTabSelected: onTab ?? (_) {},
  onChangePeriod: () {},
  onClearPeriod: () {},
  onRetryLedger: () {},
  onRetryPayments: () {},
  onOpenBill: onOpenBill ?? (_) {},
  onOpenProject: (_) {},
  onEditVendor: canManage ? (onEdit ?? () {}) : null,
  onArchiveVendor: canManage ? () {} : null,
);

void main() {
  group('VendorDirectoryView', () {
    for (final size in [_compact, _expanded]) {
      testWidgets('shows vendors at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await _pump(tester, size, _directory(onAdd: () {}));

        expect(find.text('Vendors & statements'), findsOneWidget);
        expect(find.text('Bright Electricals'), findsWidgets);
        expect(find.text('Active vendors'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('shows the empty state at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await _pump(
          tester,
          size,
          _directory(records: AsyncData(pagedVendors(const []))),
        );

        expect(find.text('No vendors yet'), findsOneWidget);
      });
    }

    testWidgets('shows loading', (tester) async {
      await _pump(
        tester,
        _expanded,
        _directory(records: const AsyncLoading()),
      );

      expect(find.text('Bright Electricals'), findsNothing);
    });

    testWidgets('shows an error with retry', (tester) async {
      var retried = 0;
      await _pump(
        tester,
        _expanded,
        _directory(
          records: const AsyncError(
            Failure.network(),
            StackTrace.empty,
          ),
          onRetry: () => retried++,
        ),
      );

      await tester.tap(find.text('Try again'));

      expect(retried, 1);
    });

    testWidgets('row action opens the vendor', (tester) async {
      Vendor? opened;
      await _pump(tester, _expanded, _directory(onOpen: (v) => opened = v));

      await tester.tap(find.text('Open statement').first);

      expect(opened?.id, vendorId);
    });

    testWidgets('Add vendor fires when allowed', (tester) async {
      var added = 0;
      await _pump(tester, _expanded, _directory(onAdd: () => added++));

      await tester.tap(find.text('Add vendor').first);

      expect(added, 1);
    });

    testWidgets('Add vendor is disabled without permission', (tester) async {
      await _pump(tester, _expanded, _directory());

      await tester.tap(find.text('Add vendor').first, warnIfMissed: false);

      expect(
        find.byTooltip('Only owners and administrators can add vendors'),
        findsWidgets,
      );
    });

    testWidgets('filter chip reports the archived filter', (tester) async {
      VendorDirectoryFilter? picked;
      await _pump(tester, _expanded, _directory(onFilter: (f) => picked = f));

      await tester.tap(find.text('Including archived'));

      expect(picked, VendorDirectoryFilter.includingArchived);
    });
  });

  group('VendorDetailView', () {
    for (final size in [_compact, _expanded]) {
      testWidgets('shows the statement at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await _pump(tester, size, _detail());

        expect(find.text('Bright Electricals'), findsWidgets);
        expect(find.text('Supplier statement'), findsOneWidget);
        expect(find.text('Closing payable'), findsOneWidget);
        // The entries are a lazy list under the summary; on a phone the
        // first entry starts below the fold.
        await tester.dragUntilVisible(
          find.text('Bill W-17'),
          find.byKey(const ValueKey('vendor-statement-list')),
          const Offset(0, -200),
        );
        expect(find.text('Bill W-17'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Open bill passes the bill id', (tester) async {
      String? bill;
      await _pump(tester, _expanded, _detail(onOpenBill: (id) => bill = id));

      await tester.tap(find.text('Open bill'));

      expect(bill, 'bill-1');
    });

    testWidgets('an empty period keeps the opening and closing', (
      tester,
    ) async {
      await _pump(
        tester,
        _expanded,
        _detail(ledger: AsyncData(sampleLedger(entries: const []))),
      );

      expect(find.text('No entries in this period'), findsOneWidget);
      expect(find.text('Opening payable'), findsOneWidget);
    });

    testWidgets('shows payments', (tester) async {
      await _pump(
        tester,
        _expanded,
        _detail(tab: VendorDetailTab.payments),
      );

      expect(find.text('Reference: UPI-1793039273'), findsOneWidget);
    });

    testWidgets('viewer sees only the profile, without actions', (
      tester,
    ) async {
      await _pump(
        tester,
        _compact,
        _detail(tab: VendorDetailTab.profile, canManage: false),
      );

      expect(find.text('Contact & notes'), findsOneWidget);
      expect(find.text('Statement'), findsNothing);
      expect(find.text('Edit vendor'), findsNothing);
    });

    testWidgets('archived vendor cannot be edited or archived again', (
      tester,
    ) async {
      var edits = 0;
      await _pump(
        tester,
        _expanded,
        _detail(
          vendor: AsyncData(sampleVendor(isArchived: true)),
          onEdit: () => edits++,
        ),
      );

      await tester.tap(find.text('Edit vendor'), warnIfMissed: false);

      expect(edits, 0);
      expect(find.text('Archive vendor'), findsNothing);
      expect(find.text('Archived'), findsWidgets);
    });

    testWidgets('not found offers the way back', (tester) async {
      var back = 0;
      await _pump(
        tester,
        _expanded,
        _detail(
          vendor: const AsyncError(
            Failure.notFound(message: 'Vendor not found'),
            StackTrace.empty,
          ),
          onBack: () => back++,
        ),
      );

      expect(find.text("Not found, or you don't have access."), findsOneWidget);
      await tester.tap(find.text('Back to vendors'));
      expect(back, 1);
    });

    testWidgets('selecting a tab reports it', (tester) async {
      VendorDetailTab? picked;
      await _pump(tester, _expanded, _detail(onTab: (t) => picked = t));

      await tester.tap(find.text('Payments'));

      expect(picked, VendorDetailTab.payments);
    });
  });
}
