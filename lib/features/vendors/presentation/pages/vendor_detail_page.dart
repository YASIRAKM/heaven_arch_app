import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_dialogs.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_payment_dialog.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_access.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_detail_tab.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_detail_view.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/vendors/:vendorId?tab=&from=&to=`. The id, tab and statement period
/// come from the URL, so a refresh or shared link reopens the same view.
class VendorDetailPage extends ConsumerWidget {
  const VendorDetailPage({
    required this.vendorId,
    required this.uri,
    super.key,
  });

  final String vendorId;

  /// The current location, for the tab, period and return context.
  final Uri uri;

  VendorDetailTab? get _requestedTab =>
      VendorDetailTab.fromQuery(uri.queryParameters[VendorRouteQuery.tab]);

  /// The period in the URL. A malformed date is ignored rather than guessed.
  VendorLedgerPeriod get _period => VendorLedgerPeriod(
    from: _date(uri.queryParameters[VendorRouteQuery.from]),
    to: _date(uri.queryParameters[VendorRouteQuery.to]),
  );

  static DateTime? _date(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return DateOnly.parse(value);
    } on FormatException {
      return null;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = ref.watch(canManageVendorsProvider);
    final tab = VendorDetailTab.resolve(_requestedTab, canManage: canManage);
    final period = _period;
    final vendor = ref.watch(vendorDetailProvider(vendorId));
    final ledger = tab == VendorDetailTab.statement
        ? ref.watch(vendorLedgerProvider(vendorId, period))
        : null;
    final payments = tab == VendorDetailTab.payments
        ? ref.watch(vendorPaymentsProvider(vendorId))
        : null;
    final returnContext = ReturnContext.fromUri(uri);
    final loaded = vendor.value;
    return VendorDetailView(
      vendor: vendor,
      tab: tab,
      tabs: VendorDetailTab.available(canManage: canManage),
      ledger: ledger,
      payments: payments,
      period: period,
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
      onRetryVendor: () => ref.invalidate(vendorDetailProvider(vendorId)),
      onBack: () => context.goNamed(AppRoutes.vendorsName),
      onTabSelected: (next) => _go(context, tab: next, period: period),
      onChangePeriod: () => _pickPeriod(context, tab, period),
      onClearPeriod: () =>
          _go(context, tab: tab, period: const VendorLedgerPeriod()),
      // A period the API rejects cannot succeed on retry; show all dates.
      onRetryLedger: period.isValid
          ? () => ref.invalidate(vendorLedgerProvider(vendorId, period))
          : () => _go(context, tab: tab, period: const VendorLedgerPeriod()),
      onRetryPayments: () => ref.invalidate(vendorPaymentsProvider(vendorId)),
      onOpenBill: (billId) => context.go(
        handoffLocation(
          AppRoutes.billDetail.replaceFirst(
            ':${RouteParams.billId}',
            Uri.encodeComponent(billId),
          ),
          returnTo: _returnHere(loaded),
        ),
      ),
      onOpenProject: (projectId) => context.go(
        handoffLocation(
          AppRoutes.projectWorkspace.replaceFirst(
            ':${RouteParams.projectId}',
            Uri.encodeComponent(projectId),
          ),
          returnTo: _returnHere(loaded),
        ),
      ),
      onRecordPayment: canManage && loaded != null
          ? () => _recordPayment(context, ref, loaded, period)
          : null,
      onEditVendor: canManage && loaded != null
          ? () => _edit(context, ref, loaded)
          : null,
      onArchiveVendor: canManage && loaded != null
          ? () => _archive(context, ref, loaded)
          : null,
      onOpenCashbook: canManage
          ? (sourceId, entryDate) {
              final day = DateOnly.format(entryDate);
              context.go(
                handoffLocation(
                  AppRoutes.cashbook,
                  query: {
                    CashbookQuery.sourceType: CashSourceTypes.vendorPayment,
                    CashbookQuery.sourceId: sourceId,
                    CashbookQuery.from: day,
                    CashbookQuery.to: day,
                  },
                  returnTo: _returnHere(loaded),
                ),
              );
            }
          : null,
    );
  }

  ReturnContext _returnHere(Vendor? vendor) =>
      ReturnContext(path: uri.toString(), label: vendor?.name ?? 'vendor');

  void _go(
    BuildContext context, {
    required VendorDetailTab tab,
    required VendorLedgerPeriod period,
  }) {
    final from = period.from;
    final to = period.to;
    context.goNamed(
      AppRoutes.vendorDetailName,
      pathParameters: {RouteParams.vendorId: vendorId},
      queryParameters: {
        VendorRouteQuery.tab: tab.queryValue,
        if (from != null) VendorRouteQuery.from: DateOnly.format(from),
        if (to != null) VendorRouteQuery.to: DateOnly.format(to),
        ...?ReturnContext.fromUri(uri)?.toQueryParameters(),
      },
    );
  }

  Future<void> _pickPeriod(
    BuildContext context,
    VendorDetailTab tab,
    VendorLedgerPeriod period,
  ) async {
    final from = period.from;
    final to = period.to;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
      initialDateRange: from != null && to != null && period.isValid
          ? DateTimeRange(
              start: DateTime(from.year, from.month, from.day),
              end: DateTime(to.year, to.month, to.day),
            )
          : null,
      helpText: 'Statement period',
    );
    if (picked == null || !context.mounted) return;
    _go(
      context,
      tab: tab,
      period: VendorLedgerPeriod(
        from: DateOnly.from(picked.start),
        to: DateOnly.from(picked.end),
      ),
    );
  }

  Future<void> _recordPayment(
    BuildContext context,
    WidgetRef ref,
    Vendor vendor,
    VendorLedgerPeriod period,
  ) async {
    final saved = await showRecordVendorPaymentDialog(
      context,
      ref,
      vendor: vendor,
    );
    if (saved == null || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Payment of ${formatMoney(saved.amount)} recorded: vendor payable '
            'reduced and cashbook outflow posted.',
          ),
          action: SnackBarAction(
            label: 'View payments',
            onPressed: () {
              if (!context.mounted) return;
              _go(context, tab: VendorDetailTab.payments, period: period);
            },
          ),
        ),
      );
  }

  Future<void> _edit(BuildContext context, WidgetRef ref, Vendor vendor) async {
    final saved = await showVendorEditorDialog(context, ref, vendor: vendor);
    if (saved == null || !context.mounted) return;
    context.showSnackBar('Vendor ${saved.name} saved.');
  }

  Future<void> _archive(
    BuildContext context,
    WidgetRef ref,
    Vendor vendor,
  ) async {
    final archived = await showArchiveVendorDialog(
      context,
      ref,
      vendor: vendor,
    );
    if (archived != true || !context.mounted) return;
    context.showSnackBar('Vendor ${vendor.name} archived.');
  }
}
