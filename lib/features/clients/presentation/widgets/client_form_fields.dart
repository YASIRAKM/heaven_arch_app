import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// Create and edit client form (React `modules.clients.formFields`).
///
/// Keys are the `ClientRequest` field names, so server field errors land on
/// the matching input. Lengths mirror `ClientRequestValidator`; the server
/// still decides. The prototype's Status field has no API field and is not
/// offered.
abstract final class ClientFormFields {
  static const name = TextFieldSpec(
    key: 'name',
    label: 'Client name',
    required: true,
    placeholder: 'e.g. Northstar Homes',
    kind: TextFieldKind.name,
    maxLength: 200,
    fullWidth: true,
  );

  static const phone = TextFieldSpec(
    key: 'phone',
    label: 'Phone',
    placeholder: '+91',
    kind: TextFieldKind.phone,
    maxLength: 50,
  );

  static const email = TextFieldSpec(
    key: 'email',
    label: 'Email',
    placeholder: 'name@company.in',
    kind: TextFieldKind.email,
    maxLength: 256,
  );

  static const place = TextFieldSpec(
    key: 'place',
    label: 'Place / site',
    placeholder: 'City or location',
    maxLength: 200,
    fullWidth: true,
  );

  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: 2000,
  );

  static const List<RecordFieldSpec<Object?>> all = [
    name,
    phone,
    email,
    place,
    notes,
  ];

  /// Prefills the edit form with the saved client.
  static RecordFormValues initialFrom(Client client) =>
      const RecordFormValues.empty()
          .set(name, client.name)
          .set(phone, client.phone)
          .set(email, client.email)
          .set(place, client.place)
          .set(notes, client.notes);

  /// The request input from submitted values. Blank optional values are
  /// sent as null.
  static ClientInput toInput(RecordFormValues values) => ClientInput(
    name: (values.get(name) ?? '').trim(),
    phone: _optional(values.get(phone)),
    email: _optional(values.get(email)),
    place: _optional(values.get(place)),
    notes: _optional(values.get(notes)),
  );
}

String? _optional(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
