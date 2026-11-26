import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_summary_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_entry_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_summary_view_data.dart';

// Domain entities → View data for the cashbook Views. Exhaustive switches,
// so a new enum value is a compile error here until it is mapped.

CashAccountKindView cashAccountKindView(CashAccountType type) => switch (type) {
  CashAccountType.cash => CashAccountKindView.cash,
  CashAccountType.bank => CashAccountKindView.bank,
  CashAccountType.upi => CashAccountKindView.upi,
  CashAccountType.unknown => CashAccountKindView.unknown,
};

CashAccountType cashAccountTypeOf(CashAccountKindView kind) => switch (kind) {
  CashAccountKindView.cash => CashAccountType.cash,
  CashAccountKindView.bank => CashAccountType.bank,
  CashAccountKindView.upi => CashAccountType.upi,
  CashAccountKindView.unknown => CashAccountType.unknown,
};

CashDirectionView cashDirectionView(CashDirection direction) =>
    switch (direction) {
      CashDirection.inflow => CashDirectionView.inflow,
      CashDirection.outflow => CashDirectionView.outflow,
      CashDirection.unknown => CashDirectionView.unknown,
    };

CashDirection cashDirectionOf(CashDirectionView direction) =>
    switch (direction) {
      CashDirectionView.inflow => CashDirection.inflow,
      CashDirectionView.outflow => CashDirection.outflow,
      CashDirectionView.unknown => CashDirection.unknown,
    };

/// A readable label for the API's free-text `sourceType`. An unknown value
/// is shown as sent.
String cashSourceLabel(String sourceType) => switch (sourceType) {
  CashSourceTypes.manualEntry => 'Manual entry',
  CashSourceTypes.transfer => 'Transfer',
  CashSourceTypes.clientAdvance => 'Client receipt',
  CashSourceTypes.vendorPayment => 'Vendor payment',
  CashSourceTypes.payrollPayment => 'Payroll payment',
  CashSourceTypes.employeeAdvance => 'Employee advance',
  CashSourceTypes.vehicleTransaction => 'Vehicle transaction',
  CashSourceTypes.assetOrExpense => 'Asset or expense',
  _ => sourceType,
};

CashAccountViewData cashAccountViewData(CashAccount a) => CashAccountViewData(
  id: a.id,
  name: a.name,
  kind: cashAccountKindView(a.type),
  openingBalance: a.openingBalance,
  openingDate: a.openingDate,
  currentBalance: a.currentBalance,
  isDefault: a.isDefault,
  isActive: a.isActive,
);

CashEntryViewData cashEntryViewData(CashbookEntry e) => CashEntryViewData(
  id: e.id,
  date: e.entryDate,
  accountName: e.accountName,
  direction: cashDirectionView(e.direction),
  amount: e.amount,
  description: e.description,
  sourceLabel: cashSourceLabel(e.sourceType),
  isReconciled: e.isReconciled,
  projectId: e.projectId,
  isReversed: e.isReversed,
  isReversal: e.isReversal,
);

CashbookSummaryViewData cashbookSummaryViewData(Cashbook c) =>
    CashbookSummaryViewData(
      from: c.from,
      to: c.to,
      opening: c.opening,
      inflows: c.inflows,
      outflows: c.outflows,
      closing: c.closing,
      rule: c.rule,
      accounts: [
        for (final a in c.accounts)
          CashAccountSummaryViewData(
            accountId: a.accountId,
            name: a.name,
            kind: cashAccountKindView(a.type),
            opening: a.opening,
            inflows: a.inflows,
            outflows: a.outflows,
            closing: a.closing,
          ),
      ],
    );

/// The loaded period's entries that match [filter] and [search]. The API
/// filters only by period and account, so the rest runs on the loaded rows.
List<CashbookEntry> filterCashbookEntries(
  List<CashbookEntry> entries, {
  required CashbookFilter filter,
  required String search,
}) {
  final needle = search.trim().toLowerCase();
  return [
    for (final e in entries)
      if (_matchesFilter(e, filter) && _matchesSearch(e, needle)) e,
  ];
}

bool _matchesFilter(CashbookEntry e, CashbookFilter filter) => switch (filter) {
  CashbookFilter.all => true,
  CashbookFilter.inflows => e.direction == CashDirection.inflow,
  CashbookFilter.outflows => e.direction == CashDirection.outflow,
  CashbookFilter.unreconciled => !e.isReconciled,
};

bool _matchesSearch(CashbookEntry e, String needle) =>
    needle.isEmpty ||
    e.description.toLowerCase().contains(needle) ||
    e.accountName.toLowerCase().contains(needle) ||
    cashSourceLabel(e.sourceType).toLowerCase().contains(needle);
