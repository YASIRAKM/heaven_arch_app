import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_input.freezed.dart';

/// The editable fields of a client (`ClientRequest`), for create and update.
/// The server trims every value and lower-cases the email.
@freezed
abstract class ClientInput with _$ClientInput {
  const factory ClientInput({
    required String name,
    String? place,
    String? phone,
    String? email,
    String? notes,
  }) = _ClientInput;
}
