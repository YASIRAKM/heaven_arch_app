import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';

part 'client_model.freezed.dart';
part 'client_model.g.dart';

/// Wire shape of `ClientDto`.
@freezed
abstract class ClientModel with _$ClientModel {
  const factory ClientModel({
    required String id,
    required String name,
    required String? place,
    required String? phone,
    required String? email,
    required String? notes,
    required bool isArchived,
    required int projectCount,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    @UtcDateTimeConverter() required DateTime updatedAtUtc,
  }) = _ClientModel;

  const ClientModel._();

  factory ClientModel.fromJson(Json json) => _$ClientModelFromJson(json);

  Client toEntity() => Client(
    id: id,
    name: name,
    place: place,
    phone: phone,
    email: email,
    notes: notes,
    isArchived: isArchived,
    projectCount: projectCount,
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
