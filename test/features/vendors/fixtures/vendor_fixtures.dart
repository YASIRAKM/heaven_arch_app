import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_entry.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';

// Payloads copied from ../HeavenArchitecture/docs/api/api-examples.json.

const vendorId = '4f9f3f2c-7e96-43cc-87cb-76f264d2cabb';

Map<String, dynamic> vendorJson({
  Object openingBalance = 5000.0,
  Object remainingPayable = 5000.0,
  bool isArchived = false,
}) => {
  'id': vendorId,
  'name': 'Bright Electricals 1793039272',
  'contactPerson': 'Anil Kumar',
  'phone': '9886012345',
  'email': null,
  'category': 'Electrical',
  'address': 'KR Puram, Bengaluru',
  'gstin': null,
  'openingBalance': openingBalance,
  'openingBalanceDate': '2026-09-30',
  'notes': null,
  'isArchived': isArchived,
  'remainingPayable': remainingPayable,
  'createdAtUtc': '2026-10-26T18:27:51.296613Z',
  'updatedAtUtc': '2026-10-26T18:27:51.5750527Z',
};

Map<String, dynamic> pagedVendorsJson() => {
  'data': [vendorJson(remainingPayable: 5298.3)],
  'meta': {'page': 1, 'pageSize': 25, 'totalCount': 1, 'totalPages': 1},
};

Map<String, dynamic> ledgerJson({List<Map<String, dynamic>>? entries}) => {
  'vendorId': vendorId,
  'vendorName': 'Bright Electricals 1793039272',
  'from': '2026-09-01',
  'to': '2026-12-31',
  'openingPayable': 0,
  'credits': 10398.0,
  'debits': 4099.7,
  'closingPayable': 6298.3,
  'signConvention':
      'Payable convention: Credit increases the amount owed (opening '
      'balance, posted bill); Debit decreases it (payment, return). Remaining '
      'payable = credits − debits.',
  'entries':
      entries ??
      [
        {
          'id': '16699ca3-4290-48c4-bc03-f3dd1f1cda62',
          'entryDate': '2026-09-30',
          'direction': 'Credit',
          'kind': 'OpeningBalance',
          'amount': 5000.0,
          'description': 'Opening balance',
          'sourceType': 'VendorOpeningBalance',
          'sourceId': vendorId,
          'projectId': null,
          'reversesEntryId': null,
          'isReversed': false,
          'runningPayable': 5000.0,
        },
        {
          'id': 'c3f8ea63-4368-4da9-8fa5-2f09caffc513',
          'entryDate': '2026-10-12',
          'direction': 'Credit',
          'kind': 'BillPosted',
          'amount': 5398.0,
          'description': 'Bill W-1793039272 — Bright Electricals 1793039272',
          'sourceType': 'MaterialBill',
          'sourceId': 'feb5fff9-289d-443a-b2f0-7a0a14a0dddd',
          'projectId': '70b27364-8028-4379-9020-30ca5a48c4ce',
          'reversesEntryId': null,
          'isReversed': false,
          'runningPayable': 10398.0,
        },
      ],
};

Map<String, dynamic> paymentJson({String mode = 'Upi'}) => {
  'id': '98361a83-ab43-43cc-af8b-45d9ae0549f2',
  'vendorId': vendorId,
  'paymentDate': '2026-10-15',
  'amount': 4000,
  'mode': mode,
  'cashAccountId': '44444444-4444-4444-8444-444444444442',
  'projectId': '70b27364-8028-4379-9020-30ca5a48c4ce',
  'reference': 'UPI-1793039273',
  'notes': null,
  'status': 'Active',
  'createdAtUtc': '2026-10-26T18:27:52.816857Z',
};

Vendor sampleVendor({bool isArchived = false, String id = vendorId}) => Vendor(
  id: id,
  name: 'Bright Electricals',
  contactPerson: 'Anil',
  phone: '9886012345',
  category: 'Electrical',
  address: 'KR Puram, Bengaluru',
  openingBalance: Decimal.parse('5000'),
  openingBalanceDate: DateTime.utc(2026, 9, 30),
  isArchived: isArchived,
  remainingPayable: Decimal.parse('6298.3'),
  createdAtUtc: DateTime.utc(2026, 10, 26, 18, 27),
  updatedAtUtc: DateTime.utc(2026, 10, 26, 18, 28),
);

Paged<Vendor> pagedVendors([List<Vendor>? items]) {
  final list = items ?? [sampleVendor()];
  return Paged(
    items: list,
    page: 1,
    pageSize: 25,
    totalCount: list.length,
    totalPages: list.isEmpty ? 0 : 1,
  );
}

VendorLedger sampleLedger({List<VendorLedgerEntry>? entries}) => VendorLedger(
  vendorId: vendorId,
  vendorName: 'Bright Electricals',
  openingPayable: Decimal.zero,
  credits: Decimal.parse('10398'),
  debits: Decimal.parse('4099.7'),
  closingPayable: Decimal.parse('6298.3'),
  signConvention: 'Credit increases the amount owed.',
  entries:
      entries ??
      [
        VendorLedgerEntry(
          id: 'e1',
          entryDate: DateTime.utc(2026, 10, 12),
          direction: LedgerDirection.credit,
          kind: VendorLedgerKind.billPosted,
          amount: Decimal.parse('5398'),
          description: 'Bill W-17',
          sourceType: VendorLedgerEntry.materialBillSource,
          sourceId: 'bill-1',
          projectId: 'project-1',
          isReversed: false,
          runningPayable: Decimal.parse('10398'),
        ),
        VendorLedgerEntry(
          id: 'e2',
          entryDate: DateTime.utc(2026, 10, 15),
          direction: LedgerDirection.debit,
          kind: VendorLedgerKind.payment,
          amount: Decimal.parse('4000'),
          description: 'Payment to Bright Electricals',
          sourceType: 'VendorPayment',
          sourceId: 'pay-1',
          isReversed: false,
          runningPayable: Decimal.parse('6398'),
        ),
      ],
  from: DateTime.utc(2026, 9),
  to: DateTime.utc(2026, 12, 31),
);

/// An opening-balance entry. The original uses the vendor id as source id;
/// a correction uses a fresh one (`VendorService.UpdateAsync`).
VendorLedgerEntry openingEntry({
  String sourceId = vendorId,
  bool isReversed = false,
  String description = 'Opening balance',
}) => VendorLedgerEntry(
  id: 'open-$sourceId',
  entryDate: DateTime.utc(2026, 9, 30),
  direction: LedgerDirection.credit,
  kind: VendorLedgerKind.openingBalance,
  amount: Decimal.parse('5000'),
  description: description,
  sourceType: VendorLedgerEntry.vendorOpeningSource,
  sourceId: sourceId,
  isReversed: isReversed,
  runningPayable: Decimal.parse('5000'),
);

/// The statement after one correction: the original reversed, the
/// corrected entry live under a fresh source id.
List<VendorLedgerEntry> correctedOpeningEntries() => [
  openingEntry(isReversed: true),
  openingEntry(
    sourceId: '0b5d6c1e-1111-4222-8333-944444444444',
    description: 'Opening balance (corrected)',
  ),
];

VendorPayment samplePayment() => VendorPayment(
  id: 'pay-1',
  vendorId: vendorId,
  paymentDate: DateTime.utc(2026, 10, 15),
  amount: Decimal.parse('4000'),
  mode: PaymentMode.upi,
  cashAccountId: 'acc-1',
  projectId: 'project-1',
  reference: 'UPI-1793039273',
  status: RecordStatus.active,
  createdAtUtc: DateTime.utc(2026, 10, 26),
);

/// `CashAccountDto` copied from api-examples.json `GET /api/v1/cash-accounts`.
Map<String, dynamic> cashAccountJson({
  String id = '44444444-4444-4444-8444-444444444442',
  String name = 'Bank',
  String type = 'Bank',
  bool isDefault = false,
  bool isActive = true,
}) => {
  'id': id,
  'name': name,
  'type': type,
  'openingBalance': 0.0,
  'openingDate': '2026-09-01',
  'isDefault': isDefault,
  'isActive': isActive,
  'currentBalance': -28431.0,
};

VendorCashAccount sampleCashAccount({
  String id = 'acc-1',
  String name = 'HDFC Current',
  bool isDefault = true,
  bool isActive = true,
}) => VendorCashAccount(
  id: id,
  name: name,
  type: CashAccountType.bank,
  isDefault: isDefault,
  isActive: isActive,
);

VendorPaymentDraft samplePaymentDraft({
  Decimal? amount,
  PaymentMode mode = PaymentMode.upi,
  String? reference = 'UPI-1793039273',
  String? notes,
  String? cashAccountId,
}) => VendorPaymentDraft(
  paymentDate: DateTime.utc(2026, 10, 15),
  amount: amount ?? Decimal.parse('4000'),
  mode: mode,
  cashAccountId: cashAccountId,
  reference: reference,
  notes: notes,
);
