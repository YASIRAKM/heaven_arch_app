// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_capture_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfirmCaptureRequestModel _$ConfirmCaptureRequestModelFromJson(
  Map<String, dynamic> json,
) => _ConfirmCaptureRequestModel(
  confirmedNetAmount: const NullableDecimalConverter().fromJson(
    json['confirmedNetAmount'],
  ),
  cashAccountId: json['cashAccountId'] as String?,
  paidFromCashAccount: json['paidFromCashAccount'] as bool,
);

Map<String, dynamic> _$ConfirmCaptureRequestModelToJson(
  _ConfirmCaptureRequestModel instance,
) => <String, dynamic>{
  'confirmedNetAmount': const NullableDecimalConverter().toJson(
    instance.confirmedNetAmount,
  ),
  'cashAccountId': instance.cashAccountId,
  'paidFromCashAccount': instance.paidFromCashAccount,
};
