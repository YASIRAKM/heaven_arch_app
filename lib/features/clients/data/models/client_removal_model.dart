import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';

part 'client_removal_model.freezed.dart';
part 'client_removal_model.g.dart';

/// Wire shape of the `DELETE /clients/{id}` result: `{ deleted, archived }`.
@freezed
abstract class ClientRemovalModel with _$ClientRemovalModel {
  const factory ClientRemovalModel({
    required bool deleted,
    required bool archived,
  }) = _ClientRemovalModel;

  const ClientRemovalModel._();

  factory ClientRemovalModel.fromJson(Json json) =>
      _$ClientRemovalModelFromJson(json);

  /// Exactly one flag is true on a well-formed response.
  ClientRemoval toEntity() => switch ((deleted, archived)) {
    (true, false) => ClientRemoval.deleted,
    (false, true) => ClientRemoval.archived,
    _ => throw const ServerException('Unexpected response from the server.'),
  };
}
