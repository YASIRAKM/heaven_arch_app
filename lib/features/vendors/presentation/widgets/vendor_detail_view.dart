import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_detail_tab.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_labels.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_payments_tab.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_profile_tab.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_statement_tab.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/workspace_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Vendor detail: supplier statement, payments and profile (UX §4.11).
class VendorDetailView extends StatelessWidget {
  const VendorDetailView({
    required this.vendor,
    required this.tab,
    required this.tabs,
    required this.period,
    required this.onRetryVendor,
    required this.onBack,
    required this.onTabSelected,
    required this.onChangePeriod,
    required this.onClearPeriod,
    required this.onRetryLedger,
    required this.onRetryPayments,
    required this.onOpenBill,
    required this.onOpenProject,
    this.ledger,
    this.payments,
    this.returnContext,
    this.onReturn,
    this.onRecordPayment,
    this.onEditVendor,
    this.onArchiveVendor,
    this.onOpenCashbook,
    super.key,
  });

  final AsyncValue<Vendor> vendor;
  final VendorDetailTab tab;
  final List<VendorDetailTab> tabs;

  /// Null when the statement tab is not shown.
  final AsyncValue<VendorLedger>? ledger;

  /// Null when the payments tab is not shown.
  final AsyncValue<List<VendorPayment>>? payments;
  final VendorLedgerPeriod period;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;
  final VoidCallback onRetryVendor;

  /// Back to the directory, offered when the vendor is not found.
  final VoidCallback onBack;
  final ValueChanged<VendorDetailTab> onTabSelected;
  final VoidCallback onChangePeriod;
  final VoidCallback onClearPeriod;
  final VoidCallback onRetryLedger;
  final VoidCallback onRetryPayments;
  final ValueChanged<String> onOpenBill;
  final ValueChanged<String> onOpenProject;

  /// Null when the role cannot pay vendors (Owner and Administrator only).
  final VoidCallback? onRecordPayment;

  /// Null when the role cannot manage vendors.
  final VoidCallback? onEditVendor;
  final VoidCallback? onArchiveVendor;
  final void Function(String sourceId, DateTime entryDate)? onOpenCashbook;

  @override
  Widget build(BuildContext context) {
    return AsyncValueView<Vendor>(
      value: vendor,
      onRetry: onRetryVendor,
      onBack: onBack,
      backLabel: 'Back to vendors',
      loadingMessage: 'Loading vendor',
      errorTitle: 'Could not load this vendor',
      data: (context, vendor, status) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (status.isRefreshing)
            const LinearProgressIndicator(
              minHeight: 2,
              semanticsLabel: 'Refreshing',
            ),
          if (returnContext case final back? when onReturn != null)
            _ReturnBar(returnContext: back, onReturn: onReturn!),
          Expanded(
            child: _Workspace(view: this, vendor: vendor),
          ),
        ],
      ),
    );
  }
}

class _ReturnBar extends StatelessWidget {
  const _ReturnBar({required this.returnContext, required this.onReturn});

  final ReturnContext returnContext;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final padding = ModulePageSpacing.padding(context.screenSizeClass);
    return Padding(
      padding: EdgeInsets.fromLTRB(padding.left, padding.top, padding.right, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ReturnLink(returnContext: returnContext, onPressed: onReturn),
      ),
    );
  }
}

class _Workspace extends StatelessWidget {
  const _Workspace({required this.view, required this.vendor});

  final VendorDetailView view;
  final Vendor vendor;

  @override
  Widget build(BuildContext context) {
    final pay = view.onRecordPayment;
    final edit = view.onEditVendor;
    final archive = view.onArchiveVendor;
    return WorkspaceScaffold(
      eyebrow: 'Money · Vendor',
      title: vendor.name,
      meta: [
        for (final text in [
          vendor.category,
          vendor.contactPerson,
          vendor.phone,
        ])
          if (text != null && text.trim().isNotEmpty)
            WorkspaceMetaItem(text: text),
      ],
      status: StatusBadge(label: vendor.statusLabel, tone: vendor.statusTone),
      subtitle:
          'Current payable ${formatMoney(vendor.remainingPayable)} · '
          'Opening balance ${formatMoney(vendor.openingBalance)}',
      actions: [
        // The API accepts a payment to an archived vendor (PayAsync has no
        // archive check), so the action stays available.
        if (pay != null)
          ModuleAction(
            label: 'Record payment',
            icon: LucideIcons.wallet,
            emphasis: ModuleActionEmphasis.primary,
            onPressed: pay,
          ),
        if (edit != null)
          ModuleAction(
            label: 'Edit vendor',
            icon: LucideIcons.pencil,
            onPressed: vendor.isArchived ? null : edit,
            disabledReason: vendor.isArchived
                ? 'Archived vendors cannot be edited'
                : null,
          ),
        if (archive != null && !vendor.isArchived)
          ModuleAction(
            label: 'Archive vendor',
            icon: LucideIcons.archive,
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: archive,
          ),
      ],
      tabs: ModuleOptionSet<VendorDetailTab>(
        options: [
          for (final tab in view.tabs)
            ModuleOption(value: tab, label: tab.label),
        ],
        selected: view.tab,
        onChanged: view.onTabSelected,
      ),
      body: _TabBody(view: view, vendor: vendor),
    );
  }
}

class _TabBody extends StatelessWidget {
  const _TabBody({required this.view, required this.vendor});

  final VendorDetailView view;
  final Vendor vendor;

  @override
  Widget build(BuildContext context) {
    final ledger = view.ledger;
    final payments = view.payments;
    final openCashbook = view.onOpenCashbook;
    return switch (view.tab) {
      VendorDetailTab.statement when ledger != null => VendorStatementTab(
        ledger: ledger,
        period: view.period,
        onChangePeriod: view.onChangePeriod,
        onClearPeriod: view.onClearPeriod,
        onRetry: view.onRetryLedger,
        onOpenBill: view.onOpenBill,
        onOpenProject: view.onOpenProject,
        onOpenCashbook: openCashbook == null
            ? null
            : (entry) => openCashbook(entry.sourceId, entry.entryDate),
      ),
      VendorDetailTab.payments when payments != null => VendorPaymentsTab(
        payments: payments,
        onRetry: view.onRetryPayments,
        onOpenProject: view.onOpenProject,
        onOpenCashbook: openCashbook == null
            ? null
            : (payment) => openCashbook(payment.id, payment.paymentDate),
      ),
      _ => VendorProfileTab(vendor: vendor),
    };
  }
}
