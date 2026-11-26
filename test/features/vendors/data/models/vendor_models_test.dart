import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_ledger_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_request_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_wire_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';

import '../../fixtures/vendor_fixtures.dart';

void main() {
  group('VendorModel', () {
    test('parses the API payload into an entity', () {
      final vendor = VendorModel.fromJson(vendorJson()).toEntity();

      expect(vendor.id, vendorId);
      expect(vendor.email, isNull);
      expect(vendor.openingBalance, Decimal.parse('5000'));
      expect(vendor.openingBalanceDate, DateTime.utc(2026, 9, 30));
      expect(vendor.createdAtUtc.isUtc, isTrue);
      expect(vendor.isArchived, isFalse);
    });

    test('reads integer and fractional numbers exactly', () {
      final whole = VendorModel.fromJson(
        vendorJson(openingBalance: 118, remainingPayable: 200000.0),
      );
      final fractional = VendorModel.fromJson(
        vendorJson(remainingPayable: 5298.3),
      );

      expect(whole.openingBalance, Decimal.parse('118'));
      expect(whole.remainingPayable, Decimal.parse('200000'));
      expect(fractional.remainingPayable, Decimal.parse('5298.3'));
    });

    test('round-trips through toJson', () {
      final model = VendorModel.fromJson(vendorJson());

      expect(VendorModel.fromJson(model.toJson()), model);
    });
  });

  group('VendorLedgerModel', () {
    test('parses entries with enums and running payable', () {
      final ledger = VendorLedgerModel.fromJson(ledgerJson()).toEntity();

      expect(ledger.closingPayable, Decimal.parse('6298.3'));
      expect(ledger.from, DateTime.utc(2026, 9));
      expect(ledger.entries, hasLength(2));
      final bill = ledger.entries[1];
      expect(bill.direction, LedgerDirection.credit);
      expect(bill.kind, VendorLedgerKind.billPosted);
      expect(bill.isBillSource, isTrue);
      expect(bill.runningPayable, Decimal.parse('10398'));
    });

    test('maps an unknown enum value to unknown instead of failing', () {
      final json = ledgerJson(
        entries: [
          {
            ...(ledgerJson()['entries'] as List).first as Map<String, dynamic>,
            'direction': 'Sideways',
            'kind': 'Futuristic',
          },
        ],
      );

      final entry = VendorLedgerModel.fromJson(json).toEntity().entries.single;

      expect(entry.direction, LedgerDirection.unknown);
      expect(entry.kind, VendorLedgerKind.unknown);
    });
  });

  group('VendorPaymentModel', () {
    test('parses the API payload', () {
      final payment = VendorPaymentModel.fromJson(paymentJson()).toEntity();

      expect(payment.amount, Decimal.parse('4000'));
      expect(payment.mode, PaymentMode.upi);
      expect(payment.status, RecordStatus.active);
      expect(payment.paymentDate, DateTime.utc(2026, 10, 15));
    });

    test('maps an unknown mode to unknown', () {
      final payment = VendorPaymentModel.fromJson(
        paymentJson(mode: 'Crypto'),
      ).toEntity();

      expect(payment.mode, PaymentMode.unknown);
    });
  });

  group('VendorRequestModel', () {
    test('serialises camelCase, date-only, numbers and nulls', () {
      final json = VendorRequestModel.fromDraft(
        VendorDraft(
          name: 'Bright Electricals',
          contactPerson: 'Anil',
          openingBalance: Decimal.parse('5000'),
          openingBalanceDate: DateTime.utc(2026, 9, 30),
        ),
      ).toJson();

      expect(json, {
        'name': 'Bright Electricals',
        'contactPerson': 'Anil',
        'phone': null,
        'email': null,
        'category': null,
        'address': null,
        'gstin': null,
        'openingBalance': 5000,
        'openingBalanceDate': '2026-09-30',
        'notes': null,
      });
    });
  });

  group('wire enums', () {
    test('map the C# Return kind to goodsReturn', () {
      expect(vendorLedgerKindFromWire('Return'), VendorLedgerKind.goodsReturn);
    });

    test('map Voided status', () {
      expect(recordStatusFromWire('Voided'), RecordStatus.voided);
    });
  });
}
