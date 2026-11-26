// Payloads copied from `../HeavenArchitecture/docs/api/api-examples.json`
// (`/assets-and-expenses` section), plus entities built from them. Test-only.

import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';

const overheadId = '93556d5b-a5e8-4a53-a85d-9bbd1107380c';
const siteExpenseId = 'bc8d6fa8-b570-45dc-9076-c1f2c302eedc';
const projectId = '70b27364-8028-4379-9020-30ca5a48c4ce';
const bankAccountId = '44444444-4444-4444-8444-444444444442';
const cashAccountId = '44444444-4444-4444-8444-444444444441';

/// `POST /assets-and-expenses` response: an overhead paid from the bank.
Map<String, dynamic> overheadJson() => {
  'id': overheadId,
  'kind': 'Overhead',
  'name': 'Office rent - October',
  'category': 'Rent',
  'entryDate': '2026-10-05',
  'quantity': 1,
  'amount': 12000,
  'vendorId': null,
  'vendorName': null,
  'condition': null,
  'status': 'Active',
  'attachmentId': null,
  'projectId': null,
  'vehicleId': null,
  'cashAccountId': bankAccountId,
  'mode': 'Bank',
  'notes': null,
  'sourceMode': 'Manual',
  'voidedAtUtc': null,
  'voidReason': null,
  'createdAtUtc': '2026-10-26T18:27:57.8986718Z',
  'updatedAtUtc': '2026-10-26T18:27:57.8986718Z',
};

/// `GET /assets-and-expenses` item: a site expense confirmed from a voice note.
Map<String, dynamic> siteExpenseJson() => {
  'id': siteExpenseId,
  'kind': 'SiteExpense',
  'name': 'Diesel for site generator',
  'category': 'Fuel',
  'entryDate': '2026-10-22',
  'quantity': 1.0,
  'amount': 1450.0,
  'vendorId': null,
  'vendorName': null,
  'condition': null,
  'status': 'Active',
  'attachmentId': null,
  'projectId': projectId,
  'vehicleId': null,
  'cashAccountId': cashAccountId,
  'mode': null,
  'notes': null,
  'sourceMode': 'Voice',
  'voidedAtUtc': null,
  'voidReason': null,
  'createdAtUtc': '2026-10-26T18:27:53.892891Z',
  'updatedAtUtc': '2026-10-26T18:27:53.892891Z',
};

/// The `POST /assets-and-expenses` request example.
Map<String, dynamic> overheadRequestJson() => {
  'kind': 'Overhead',
  'name': 'Office rent - October',
  'category': 'Rent',
  'entryDate': '2026-10-05',
  'quantity': 1,
  'amount': 12000,
  'vendorId': null,
  'vendorName': null,
  'condition': null,
  'attachmentId': null,
  'projectId': null,
  'vehicleId': null,
  'cashAccountId': bankAccountId,
  'mode': 'Bank',
  'notes': null,
  'paidFromCashAccount': true,
};

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

Map<String, dynamic> pagedEnvelope(List<Object?> items) => {
  'data': items,
  'meta': {
    'page': 1,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': 1,
  },
};

Decimal d(String value) => Decimal.parse(value);

final overhead = AssetExpense(
  id: overheadId,
  kind: AssetExpenseKind.overhead,
  name: 'Office rent - October',
  category: 'Rent',
  entryDate: DateTime.utc(2026, 10, 5),
  quantity: d('1'),
  amount: d('12000'),
  status: ExpenseStatus.active,
  cashAccountId: bankAccountId,
  mode: ExpensePaymentMode.bank,
  sourceMode: ExpenseSourceMode.manual,
  createdAtUtc: DateTime.utc(2026, 10, 26),
  updatedAtUtc: DateTime.utc(2026, 10, 26),
);

final mixer = AssetExpense(
  id: 'e1000000-0000-4000-8000-000000000013',
  kind: AssetExpenseKind.asset,
  name: 'Concrete mixer',
  category: 'Small plant',
  entryDate: DateTime.utc(2026, 10, 14),
  quantity: d('1'),
  amount: d('86000'),
  status: ExpenseStatus.active,
  vendorId: 'v1',
  vendorName: 'BuildPro Tools',
  condition: 'Good',
  attachmentId: 'file-9',
  cashAccountId: cashAccountId,
  sourceMode: ExpenseSourceMode.manual,
  createdAtUtc: DateTime.utc(2026, 10, 26),
  updatedAtUtc: DateTime.utc(2026, 10, 26),
);

final siteExpense = AssetExpense(
  id: siteExpenseId,
  kind: AssetExpenseKind.siteExpense,
  name: 'Diesel for site generator',
  category: 'Fuel',
  entryDate: DateTime.utc(2026, 10, 22),
  quantity: d('1'),
  amount: d('1450'),
  status: ExpenseStatus.active,
  projectId: projectId,
  cashAccountId: cashAccountId,
  sourceMode: ExpenseSourceMode.voice,
  createdAtUtc: DateTime.utc(2026, 10, 26),
  updatedAtUtc: DateTime.utc(2026, 10, 26),
);

final AssetExpense voidedMixer = mixer.copyWith(
  status: ExpenseStatus.voided,
  voidedAtUtc: DateTime.utc(2026, 10, 27, 10),
  voidReason: 'Entered twice',
);

Paged<AssetExpense> pageOf(List<AssetExpense> items) => Paged(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: items.length,
  totalPages: 1,
);

final overheadDraft = AssetExpenseDraft(
  kind: AssetExpenseKind.overhead,
  name: 'Office rent - October',
  category: 'Rent',
  entryDate: DateTime.utc(2026, 10, 5),
  quantity: d('1'),
  amount: d('12000'),
  cashAccountId: bankAccountId,
  mode: ExpensePaymentMode.bank,
);

const projectOption = EquipmentLookupOption(
  id: projectId,
  name: 'Villa - Whitefield',
  detail: 'Mr. Rahul Sharma',
);

const vehicleOption = EquipmentLookupOption(
  id: 'a2000000-0000-4000-8000-000000000001',
  name: 'Tata 407',
  detail: 'KA01AB1234',
);

const vendorOption = EquipmentLookupOption(
  id: 'v1',
  name: 'BuildPro Tools',
  detail: 'Tools',
);

const cashOption = EquipmentLookupOption(
  id: cashAccountId,
  name: 'Cash in hand',
  detail: 'Cash',
);

/// `DashboardDto` (`GET /reports/dashboard`) with no range sent, so the
/// server resolved month to date. Only the fields this feature reads matter.
Map<String, dynamic> dashboardJson() => {
  'meta': {
    'from': '2026-11-01',
    'to': '2026-11-16',
    'timeZoneId': 'Asia/Kolkata',
    'currency': 'INR',
    'filters': <String, dynamic>{},
    'includes': ['posted/active records only'],
    'generatedAtUtc': '2026-11-16T06:30:00Z',
  },
  'activeProjects': 4,
  'closedProjects': 1,
  'siteExpenses': 18500.0,
  'overheadExpenses': 480000.5,
  'assetPurchases': 86000,
  'recentActivity': <Object?>[],
};

final overheadTotal = OverheadPeriodTotal(
  from: DateTime.utc(2026, 11),
  to: DateTime.utc(2026, 11, 16),
  amount: d('480000.5'),
);
