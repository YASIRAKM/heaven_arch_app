import 'package:freezed_annotation/freezed_annotation.dart';

part 'client.freezed.dart';

/// A client relationship (`ClientDto`). Clients own projects; creating,
/// editing or archiving one posts nothing to any ledger.
@freezed
abstract class Client with _$Client {
  const factory Client({
    required String id,
    required String name,
    required bool isArchived,

    /// Non-archived projects owned by this client, as counted by the server.
    required int projectCount,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? place,
    String? phone,
    String? email,
    String? notes,
  }) = _Client;
}
