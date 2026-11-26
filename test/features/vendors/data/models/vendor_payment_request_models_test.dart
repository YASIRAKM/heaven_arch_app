import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_cash_account_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_request_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_request_model.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';

import '../../fixtures/vendor_fixtures.dart';

void main() {
  group('VendorPaymentRequestModel', () {
    test('serialises like the api-examples.json request', () {
      // POST /api/v1/vendors/{vendorId}/payments request in api-examples.json.
      final draft = VendorPaymentDraft(
        paymentDate: DateTime.utc(2026, 10, 15),
        amount: Decimal.parse('4000'),
        mode: PaymentMode.upi,
        cashAccountId: '44444444-4444-4444-8444-444444444442',
        projectId: '70b27364-8028-4379-9020-30ca5a48c4ce',
        reference: 'UPI-1793039273',
      );

      final json = VendorPaymentRequestModel.fromDraft(draft).toJson();

      expect(json, {
        'paymentDate': '2026-10-15',
        'amount': 4000,
        'mode': 'Upi',
        'cashAccountId': '44444444-4444-4444-8444-444444444442',
        'projectId': '70b27364-8028-4379-9020-30ca5a48c4ce',
        'reference': 'UPI-1793039273',
        'notes': null,
      });
    });

    test('sends each mode by its API name', () {
      String wire(PaymentMode mode) =>
          VendorPaymentRequestModel.fromDraft(
                samplePaymentDraft(mode: mode),
              ).toJson()['mode']
              as String;

      expect(wire(PaymentMode.cash), 'Cash');
      expect(wire(PaymentMode.bank), 'Bank');
      expect(wire(PaymentMode.upi), 'Upi');
      expect(wire(PaymentMode.cheque), 'Cheque');
    });

    test('keeps a null account so the server picks the default', () {
      final json = VendorPaymentRequestModel.fromDraft(
        samplePaymentDraft(),
      ).toJson();

      expect(json.containsKey('cashAccountId'), isTrue);
      expect(json['cashAccountId'], isNull);
      expect(json['projectId'], isNull);
    });

    test('round-trips through fromJson', () {
      final model = VendorPaymentRequestModel.fromDraft(
        samplePaymentDraft(amount: Decimal.parse('5298.3')),
      );

      expect(VendorPaymentRequestModel.fromJson(model.toJson()), model);
    });
  });

  group('VendorCashAccountModel', () {
    test('reads CashAccountDto and ignores balances', () {
      final account = VendorCashAccountModel.fromJson(
        cashAccountJson(),
      ).toEntity();

      expect(account.id, '44444444-4444-4444-8444-444444444442');
      expect(account.name, 'Bank');
      expect(account.type, CashAccountType.bank);
      expect(account.isDefault, isFalse);
      expect(account.isActive, isTrue);
    });

    test('maps an unknown account type to unknown', () {
      final account = VendorCashAccountModel.fromJson(
        cashAccountJson(type: 'Wallet'),
      ).toEntity();

      expect(account.type, CashAccountType.unknown);
    });
  });

  group('VendorRequestModel opening balance', () {
    test('sends a non-zero opening balance and its date', () {
      final json = VendorRequestModel.fromDraft(
        VendorDraft(
          name: 'Bright',
          openingBalance: Decimal.parse('12500.5'),
          openingBalanceDate: DateTime.utc(2026, 9, 30),
        ),
      ).toJson();

      expect(json['openingBalance'], 12500.5);
      expect(json['openingBalanceDate'], '2026-09-30');
    });
  });
}
