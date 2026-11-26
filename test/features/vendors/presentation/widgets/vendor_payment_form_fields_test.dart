import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_payment_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';

import '../../fixtures/vendor_fixtures.dart';

void main() {
  group('VendorPaymentFormFields', () {
    test('starts with today as the payment date', () {
      final values = VendorPaymentFormFields.initial(
        today: DateTime(2026, 11, 21, 18, 30),
      );

      expect(
        values.get(VendorPaymentFormFields.paymentDate),
        DateTime.utc(2026, 11, 21),
      );
    });

    test('draftOf maps every field of the request', () {
      final values =
          VendorPaymentFormFields.initial(today: DateTime(2026, 10, 15))
              .set(VendorPaymentFormFields.amount, Decimal.parse('4000'))
              .set(VendorPaymentFormFields.mode, PaymentMode.upi)
              .set(VendorPaymentFormFields.account(const []), 'acc-1')
              .set(VendorPaymentFormFields.reference, 'UPI-1')
              .set(VendorPaymentFormFields.notes, 'Part payment');

      final draft = VendorPaymentFormFields.draftOf(
        values,
        today: DateTime(2026, 11, 21),
      );

      expect(draft.paymentDate, DateTime.utc(2026, 10, 15));
      expect(draft.amount, Decimal.parse('4000'));
      expect(draft.mode, PaymentMode.upi);
      expect(draft.cashAccountId, 'acc-1');
      expect(draft.reference, 'UPI-1');
      expect(draft.notes, 'Part payment');
      expect(draft.projectId, isNull);
    });

    test('a blank account is sent as null (server default account)', () {
      final values =
          VendorPaymentFormFields.initial(today: DateTime(2026, 10, 15))
              .set(VendorPaymentFormFields.amount, Decimal.parse('1'))
              .set(VendorPaymentFormFields.mode, PaymentMode.cash);

      final draft = VendorPaymentFormFields.draftOf(
        values,
        today: DateTime(2026, 10, 15),
      );

      expect(draft.cashAccountId, isNull);
    });

    test('lists each active account with its type and default marker', () {
      final spec = VendorPaymentFormFields.account([
        sampleCashAccount(),
        sampleCashAccount(id: 'b', name: 'Petty cash', isDefault: false),
      ]);

      expect(spec.options.map((o) => o.label), [
        'HDFC Current · Bank (default)',
        'Petty cash · Bank',
      ]);
      expect(spec.required, isFalse);
    });

    test(
      'mirrors the validator limits and requires date, amount and method',
      () {
        expect(VendorPaymentFormFields.reference.maxLength, 200);
        expect(VendorPaymentFormFields.notes.maxLength, 1000);
        expect(VendorPaymentFormFields.amount.rule, NumberRule.positive);
        expect(VendorPaymentFormFields.paymentDate.required, isTrue);
        expect(VendorPaymentFormFields.mode.required, isTrue);
        expect(
          VendorPaymentFormFields.mode.options.map((o) => o.value),
          isNot(contains(PaymentMode.unknown)),
        );
      },
    );
  });
}
