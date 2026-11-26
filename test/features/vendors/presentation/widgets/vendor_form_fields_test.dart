import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

import '../../fixtures/vendor_fixtures.dart';

void main() {
  group('VendorFormFields.draftOf', () {
    // A changed opening balance or date makes the server reverse the old
    // opening entry and post a new one (VendorService.UpdateAsync), so an edit
    // must re-send exactly what the vendor already has.
    test('an edit keeps the existing opening balance and date', () {
      final vendor = sampleVendor();
      final values = VendorFormFields.valuesOf(
        vendor,
      ).set(VendorFormFields.phone, '9000000000');

      final draft = VendorFormFields.draftOf(values, existing: vendor);

      expect(draft.openingBalance, vendor.openingBalance);
      expect(draft.openingBalance, Decimal.parse('5000'));
      expect(draft.openingBalanceDate, vendor.openingBalanceDate);
      expect(draft.openingBalanceDate, DateTime.utc(2026, 9, 30));
      expect(draft.phone, '9000000000');
    });

    test('a new vendor starts at zero with no date', () {
      final values = const RecordFormValues.empty().set(
        VendorFormFields.name,
        'Bright Electricals',
      );

      final draft = VendorFormFields.draftOf(values);

      expect(draft.name, 'Bright Electricals');
      expect(draft.openingBalance, Decimal.zero);
      expect(draft.openingBalanceDate, isNull);
    });

    test('valuesOf then draftOf round-trips the profile fields', () {
      final vendor = sampleVendor();

      final draft = VendorFormFields.draftOf(
        VendorFormFields.valuesOf(vendor),
        existing: vendor,
      );

      expect(draft.name, vendor.name);
      expect(draft.contactPerson, vendor.contactPerson);
      expect(draft.phone, vendor.phone);
      expect(draft.category, vendor.category);
      expect(draft.address, vendor.address);
    });

    test('a new vendor sends the entered opening balance and date', () {
      final values = VendorFormFields.initialForCreate
          .set(VendorFormFields.name, 'Bright Electricals')
          .set(VendorFormFields.openingBalance, Decimal.parse('12500.50'))
          .set(
            VendorFormFields.openingBalanceDateOnCreate,
            DateTime.utc(2026, 9, 30),
          );

      final draft = VendorFormFields.draftOf(values);

      expect(draft.openingBalance, Decimal.parse('12500.5'));
      expect(draft.openingBalanceDate, DateTime.utc(2026, 9, 30));
    });

    test('Add vendor starts the opening balance at zero', () {
      expect(
        VendorFormFields.initialForCreate.get(VendorFormFields.openingBalance),
        Decimal.zero,
      );
    });

    test('an edit sends a corrected opening balance', () {
      final vendor = sampleVendor();
      final values = VendorFormFields.valuesOf(
        vendor,
      ).set(VendorFormFields.openingBalance, Decimal.parse('6000'));

      final draft = VendorFormFields.draftOf(values, existing: vendor);

      expect(draft.openingBalance, Decimal.parse('6000'));
      expect(draft.openingBalanceDate, DateTime.utc(2026, 9, 30));
    });

    test('a cleared date on edit is sent as null so the server keeps it', () {
      final vendor = sampleVendor();
      final values = VendorFormFields.valuesOf(
        vendor,
      ).set(VendorFormFields.openingBalanceDateOnEdit, null);

      final draft = VendorFormFields.draftOf(values, existing: vendor);

      expect(draft.openingBalanceDate, isNull);
    });

    test('create and edit forms both carry the opening balance fields', () {
      final createKeys = VendorFormFields.forCreate.map((f) => f.key);
      final editKeys = VendorFormFields.forEdit.map((f) => f.key);

      expect(createKeys, containsAll(['openingBalance', 'openingBalanceDate']));
      expect(editKeys, containsAll(['openingBalance', 'openingBalanceDate']));
    });
  });
}
