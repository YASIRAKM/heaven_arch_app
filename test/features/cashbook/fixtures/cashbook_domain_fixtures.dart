import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';

// Payloads copied from `../HeavenArchitecture/docs/api/api-examples.json`
// (GET /cash-accounts, GET /cashbook, POST /cashbook/transfers) and the
// entities they map to. Test-only data.

const cashAccountId = '44444444-4444-4444-8444-444444444441';
const bankAccountId = '44444444-4444-4444-8444-444444444442';
const transferEntryId = '694a8645-990b-4e45-a5f8-5866ad4942bd';

Decimal d(String value) => Decimal.parse(value);

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

Map<String, dynamic> cashAccountJson() => {
  'id': cashAccountId,
  'name': 'Cash in hand',
  'type': 'Cash',
  'openingBalance': 0.0,
  'openingDate': '2026-09-01',
  'isDefault': true,
  'isActive': true,
  'currentBalance': 645610.0,
};

Map<String, dynamic> bankAccountJson() => {
  'id': bankAccountId,
  'name': 'Bank',
  'type': 'Bank',
  'openingBalance': 0.0,
  'openingDate': '2026-09-01',
  'isDefault': false,
  'isActive': true,
  'currentBalance': -28431.0,
};

CashAccount sampleCashAccount() => CashAccount(
  id: cashAccountId,
  name: 'Cash in hand',
  type: CashAccountType.cash,
  openingBalance: d('0'),
  openingDate: DateTime.utc(2026, 9),
  isDefault: true,
  isActive: true,
  currentBalance: d('645610'),
);

CashAccount sampleBankAccount() => CashAccount(
  id: bankAccountId,
  name: 'Bank',
  type: CashAccountType.bank,
  openingBalance: d('0'),
  openingDate: DateTime.utc(2026, 9),
  isDefault: false,
  isActive: true,
  currentBalance: d('-28431'),
);

CashAccountDraft sampleAccountDraft({String name = 'Petty cash'}) =>
    CashAccountDraft(
      name: name,
      type: CashAccountType.cash,
      openingBalance: d('1500.50'),
      openingDate: DateTime.utc(2026, 10),
      isDefault: false,
      isActive: true,
    );

Map<String, dynamic> transferOutJson() => {
  'id': transferEntryId,
  'entryDate': '2026-10-06',
  'accountId': bankAccountId,
  'accountName': 'Bank',
  'direction': 'Outflow',
  'amount': 25000,
  'description': 'Transfer Bank → Cash in hand',
  'sourceType': 'CashTransfer',
  'sourceId': '02b42ef9-e618-4670-98d9-88d1e73cb6e5',
  'projectId': null,
  'reconciliationState': 'Unreconciled',
  'reversesEntryId': null,
  'isReversed': false,
};

Map<String, dynamic> transferInJson() => {
  ...transferOutJson(),
  'id': 'f9e4fa31-94e3-4731-a2a4-3f43696dfbb3',
  'accountId': cashAccountId,
  'accountName': 'Cash in hand',
  'direction': 'Inflow',
};

CashbookEntry sampleEntry({
  String id = transferEntryId,
  CashDirection direction = CashDirection.outflow,
  ReconciliationState state = ReconciliationState.unreconciled,
  String sourceType = 'CashTransfer',
  String sourceId = '02b42ef9-e618-4670-98d9-88d1e73cb6e5',
  String description = 'Transfer Bank → Cash in hand',
  String accountName = 'Bank',
  String? projectId,
}) => CashbookEntry(
  id: id,
  entryDate: DateTime.utc(2026, 10, 6),
  accountId: bankAccountId,
  accountName: accountName,
  direction: direction,
  amount: d('25000'),
  description: description,
  sourceType: sourceType,
  sourceId: sourceId,
  projectId: projectId,
  reconciliationState: state,
  isReversed: false,
);

Map<String, dynamic> cashbookJson() => {
  'from': '2026-10-01',
  'to': '2026-12-31',
  'accountId': null,
  'opening': 101420.0,
  'inflows': 984300.0,
  'outflows': 461159.0,
  'closing': 624561.0,
  'rule':
      'Closing = opening + inflows − outflows. The cashbook shows actual '
      'cash/bank movements and is never the project balance.',
  'accounts': [
    {
      'accountId': bankAccountId,
      'name': 'Bank',
      'type': 'Bank',
      'opening': 100000.0,
      'inflows': 278000.0,
      'outflows': 431549.0,
      'closing': -53549.0,
    },
  ],
  'entries': [transferOutJson()],
};

Cashbook sampleCashbook({List<CashbookEntry>? entries}) => Cashbook(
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
    CashbookAccountSummary(
      accountId: bankAccountId,
      name: 'Bank',
      type: CashAccountType.bank,
      opening: d('100000'),
      inflows: d('278000'),
      outflows: d('431549'),
      closing: d('-53549'),
    ),
  ],
  entries: entries ?? [sampleEntry()],
);

ManualCashEntryDraft sampleEntryDraft({String accountId = bankAccountId}) =>
    ManualCashEntryDraft(
      accountId: accountId,
      entryDate: DateTime.utc(2026, 10, 7),
      direction: CashDirection.outflow,
      amount: d('118'),
      description: 'Bank charges',
    );

CashTransferDraft sampleTransferDraft({
  String from = bankAccountId,
  String to = cashAccountId,
}) => CashTransferDraft(
  fromAccountId: from,
  toAccountId: to,
  transferDate: DateTime.utc(2026, 10, 6),
  amount: d('25000'),
);
