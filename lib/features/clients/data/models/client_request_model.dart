import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';

/// Body of `POST /clients` and `PUT /clients/{id}` (`ClientRequest`).
/// Blank optional values are sent as null, as the API stores them.
final class ClientRequestModel {
  const ClientRequestModel({
    required this.name,
    this.place,
    this.phone,
    this.email,
    this.notes,
  });

  factory ClientRequestModel.fromInput(ClientInput input) => ClientRequestModel(
    name: input.name.trim(),
    place: _blankToNull(input.place),
    phone: _blankToNull(input.phone),
    email: _blankToNull(input.email),
    notes: _blankToNull(input.notes),
  );

  final String name;
  final String? place;
  final String? phone;
  final String? email;
  final String? notes;

  Json toJson() => {
    'name': name,
    'place': place,
    'phone': phone,
    'email': email,
    'notes': notes,
  };
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
