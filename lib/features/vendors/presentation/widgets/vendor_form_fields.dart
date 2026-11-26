import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// Add and edit vendor fields. Keys are the API field names so server
/// validation errors land on the right input. Lengths mirror
/// `VendorRequestValidator`; the server still decides.
abstract final class VendorFormFields {
  static const name = TextFieldSpec(
    key: 'name',
    label: 'Vendor name',
    required: true,
    kind: TextFieldKind.name,
    maxLength: 200,
  );
  static const contactPerson = TextFieldSpec(
    key: 'contactPerson',
    label: 'Contact person',
    kind: TextFieldKind.name,
    maxLength: 200,
  );
  static const phone = TextFieldSpec(
    key: 'phone',
    label: 'Phone',
    kind: TextFieldKind.phone,
    maxLength: 50,
  );
  static const email = TextFieldSpec(
    key: 'email',
    label: 'Email',
    kind: TextFieldKind.email,
    maxLength: 256,
  );
  static const category = TextFieldSpec(
    key: 'category',
    label: 'Category',
    placeholder: 'Cement / steel, Electrical, Timber',
    maxLength: 100,
  );
  static const gstin = TextFieldSpec(
    key: 'gstin',
    label: 'GSTIN',
    maxLength: 20,
  );
  static const address = TextAreaFieldSpec(
    key: 'address',
    label: 'Address',
    maxLength: 500,
  );
  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: 2000,
  );

  /// `VendorRequest.OpeningBalance`: 0 to 1,000,000,000 (checked by the use
  /// case and the server). Required so an edit never sends a blank as zero.
  static const openingBalance = NumberFieldSpec(
    key: 'openingBalance',
    label: 'Opening balance',
    unit: '₹',
    required: true,
    helperText: 'What you owed this vendor before WorkLedger. 0 if nothing.',
  );

  /// Blank on create: the server dates the entry with the business's today.
  static final openingBalanceDateOnCreate = DateFieldSpec(
    key: 'openingBalanceDate',
    label: 'Opening balance as of',
    helperText: "Leave blank to use today's date.",
  );

  /// Blank on edit: the server keeps the current date.
  static final openingBalanceDateOnEdit = DateFieldSpec(
    key: 'openingBalanceDate',
    label: 'Opening balance as of',
    helperText: 'Leave blank to keep the current date.',
  );

  static const List<RecordFieldSpec<Object?>> _profile = [
    name,
    contactPerson,
    phone,
    email,
    category,
    gstin,
    address,
    notes,
  ];

  /// Add vendor: the profile, then the opening balance and its date.
  static List<RecordFieldSpec<Object?>> get forCreate => [
    ..._profile,
    openingBalance,
    openingBalanceDateOnCreate,
  ];

  /// Edit vendor: the same fields, prefilled by [valuesOf].
  static List<RecordFieldSpec<Object?>> get forEdit => [
    ..._profile,
    openingBalance,
    openingBalanceDateOnEdit,
  ];

  /// Add vendor starts at a zero opening balance (nothing is posted).
  static RecordFormValues get initialForCreate =>
      const RecordFormValues.empty().set(openingBalance, Decimal.zero);

  /// The form prefilled from [vendor] for editing, including its current
  /// opening balance and date so an untouched form re-sends them unchanged.
  static RecordFormValues valuesOf(Vendor vendor) =>
      const RecordFormValues.empty()
          .set(name, vendor.name)
          .set(contactPerson, vendor.contactPerson)
          .set(phone, vendor.phone)
          .set(email, vendor.email)
          .set(category, vendor.category)
          .set(gstin, vendor.gstin)
          .set(address, vendor.address)
          .set(notes, vendor.notes)
          .set(openingBalance, vendor.openingBalance)
          .set(openingBalanceDateOnEdit, vendor.openingBalanceDate);

  /// The request for the submitted [values].
  ///
  /// The opening balance and date are sent as entered. The server posts a
  /// non-zero balance on create, and on edit posts a corrected one only when
  /// either value changed (`VendorService.UpdateAsync`), reversing only the
  /// original opening entry (02-logic.md §4.1 Q1). A missing balance (never the case once
  /// the form validates) falls back to the vendor's current one, or zero.
  static VendorDraft draftOf(RecordFormValues values, {Vendor? existing}) =>
      VendorDraft(
        name: values.get(name) ?? '',
        contactPerson: values.get(contactPerson),
        phone: values.get(phone),
        email: values.get(email),
        category: values.get(category),
        gstin: values.get(gstin),
        address: values.get(address),
        notes: values.get(notes),
        openingBalance:
            values.get(openingBalance) ??
            existing?.openingBalance ??
            Decimal.zero,
        openingBalanceDate: values.get(openingBalanceDateOnCreate),
      );
}
