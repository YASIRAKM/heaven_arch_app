import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

// Display text for the cashbook's enums. Every `switch` is exhaustive, so a
// new value is a compile error here until it has a label.

extension CashDirectionViewLabel on CashDirectionView {
  String get label => switch (this) {
    CashDirectionView.inflow => 'Inflow',
    CashDirectionView.outflow => 'Outflow',
    CashDirectionView.unknown => 'Unknown',
  };
}

extension CashAccountKindViewLabel on CashAccountKindView {
  String get label => switch (this) {
    CashAccountKindView.cash => 'Cash',
    CashAccountKindView.bank => 'Bank',
    CashAccountKindView.upi => 'UPI',
    CashAccountKindView.unknown => 'Other',
  };
}

extension CashbookFilterLabel on CashbookFilter {
  String get label => switch (this) {
    CashbookFilter.all => 'All movements',
    CashbookFilter.inflows => 'Inflows',
    CashbookFilter.outflows => 'Outflows',
    CashbookFilter.unreconciled => 'Unreconciled',
  };
}

extension CashbookTabLabel on CashbookTab {
  String get label => switch (this) {
    CashbookTab.daybook => 'Daybook',
    CashbookTab.accounts => 'Accounts',
  };
}

/// Reconciliation as a badge: text and tone, never color alone.
({String label, StatusTone tone}) reconciliationBadge({
  required bool isReconciled,
}) => isReconciled
    ? (label: 'Reconciled', tone: StatusTone.success)
    : (label: 'Unreconciled', tone: StatusTone.warning);

/// Account state as a badge.
({String label, StatusTone tone}) accountStatusBadge({
  required bool isActive,
  required bool isDefault,
}) => switch ((isActive, isDefault)) {
  (true, true) => (label: 'Active · default', tone: StatusTone.success),
  (true, false) => (label: 'Active', tone: StatusTone.success),
  (false, _) => (label: 'Inactive', tone: StatusTone.neutral),
};
