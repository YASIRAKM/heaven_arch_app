import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_summary_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_entry_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_summary_view_data.dart';

// Rows follow the prototype's sample cashbook (`modules.ts`) and the API
// example payloads (`api-examples.json`). Test-only.

Decimal d(String value) => Decimal.parse(value);

final cashEntries = <CashEntryViewData>[
  CashEntryViewData(
    id: 'e1',
    date: DateTime.utc(2026, 10, 28),
    accountName: 'Bank',
    direction: CashDirectionView.outflow,
    amount: d('240000'),
    description: 'Vendor payment — Kaveri Cement & Steel',
    sourceLabel: 'Vendor payment',
    isReconciled: true,
  ),
  CashEntryViewData(
    id: 'e2',
    date: DateTime.utc(2026, 10, 26),
    accountName: 'Bank',
    direction: CashDirectionView.inflow,
    amount: d('800000'),
    description: 'Client advance — Greenfield Residence',
    sourceLabel: 'Client advance',
    isReconciled: false,
    projectId: 'p1',
  ),
  CashEntryViewData(
    id: 'e3',
    date: DateTime.utc(2026, 10, 31),
    accountName: 'Bank',
    direction: CashDirectionView.outflow,
    amount: d('118'),
    description: 'Bank charges',
    sourceLabel: 'Manual entry',
    isReconciled: false,
  ),
];

final cashAccounts = <CashAccountViewData>[
  CashAccountViewData(
    id: 'a1',
    name: 'Cash in hand',
    kind: CashAccountKindView.cash,
    openingBalance: d('0'),
    openingDate: DateTime.utc(2026, 9),
    currentBalance: d('645610'),
    isDefault: true,
    isActive: true,
  ),
  CashAccountViewData(
    id: 'a2',
    name: 'Bank',
    kind: CashAccountKindView.bank,
    openingBalance: d('0'),
    openingDate: DateTime.utc(2026, 9),
    currentBalance: d('-28431'),
    isDefault: false,
    isActive: true,
  ),
];

final cashbookSummary = CashbookSummaryViewData(
  from: DateTime.utc(2026, 10),
  to: DateTime.utc(2026, 12, 31),
  opening: d('101420'),
  inflows: d('984300'),
  outflows: d('461159'),
  closing: d('624561'),
  rule:
      'Closing = opening + inflows − outflows. The cashbook shows actual '
      'cash/bank movements and is never the project balance.',
  accounts: [
    CashAccountSummaryViewData(
      accountId: 'a2',
      name: 'Bank',
      kind: CashAccountKindView.bank,
      opening: d('100000'),
      inflows: d('278000'),
      outflows: d('431549'),
      closing: d('-53549'),
    ),
    CashAccountSummaryViewData(
      accountId: 'a1',
      name: 'Cash in hand',
      kind: CashAccountKindView.cash,
      opening: d('-6080'),
      inflows: d('706300'),
      outflows: d('29610'),
      closing: d('670610'),
    ),
  ],
);

Paged<T> onePage<T>(List<T> items) => Paged(
  items: items,
  page: 1,
  pageSize: items.isEmpty ? 25 : items.length,
  totalCount: items.length,
  totalPages: items.isEmpty ? 0 : 1,
);
