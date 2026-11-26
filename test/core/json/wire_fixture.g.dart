// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wire_fixture.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WireFixture _$WireFixtureFromJson(Map<String, dynamic> json) => WireFixture(
  netAmount: const DecimalConverter().fromJson(json['netAmount'] as Object),
  rate: const NullableDecimalConverter().fromJson(json['rate']),
  billDate: const DateOnlyConverter().fromJson(json['billDate'] as String),
  dueDate: const NullableDateOnlyConverter().fromJson(
    json['dueDate'] as String?,
  ),
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
  postedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['postedAtUtc'] as String?,
  ),
);

Map<String, dynamic> _$WireFixtureToJson(
  WireFixture instance,
) => <String, dynamic>{
  'netAmount': const DecimalConverter().toJson(instance.netAmount),
  'rate': const NullableDecimalConverter().toJson(instance.rate),
  'billDate': const DateOnlyConverter().toJson(instance.billDate),
  'dueDate': const NullableDateOnlyConverter().toJson(instance.dueDate),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'postedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.postedAtUtc,
  ),
};
