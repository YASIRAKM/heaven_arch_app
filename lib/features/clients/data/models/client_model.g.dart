// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientModel _$ClientModelFromJson(Map<String, dynamic> json) => _ClientModel(
  id: json['id'] as String,
  name: json['name'] as String,
  place: json['place'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  notes: json['notes'] as String?,
  isArchived: json['isArchived'] as bool,
  projectCount: (json['projectCount'] as num).toInt(),
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
  updatedAtUtc: const UtcDateTimeConverter().fromJson(
    json['updatedAtUtc'] as String,
  ),
);

Map<String, dynamic> _$ClientModelToJson(
  _ClientModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'place': instance.place,
  'phone': instance.phone,
  'email': instance.email,
  'notes': instance.notes,
  'isArchived': instance.isArchived,
  'projectCount': instance.projectCount,
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'updatedAtUtc': const UtcDateTimeConverter().toJson(instance.updatedAtUtc),
};
