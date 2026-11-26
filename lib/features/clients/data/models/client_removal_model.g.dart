// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_removal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientRemovalModel _$ClientRemovalModelFromJson(Map<String, dynamic> json) =>
    _ClientRemovalModel(
      deleted: json['deleted'] as bool,
      archived: json['archived'] as bool,
    );

Map<String, dynamic> _$ClientRemovalModelToJson(_ClientRemovalModel instance) =>
    <String, dynamic>{
      'deleted': instance.deleted,
      'archived': instance.archived,
    };
