import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';

/// Wire form of `BusinessSettingsDto`.
final class BusinessSettingsModel {
  const BusinessSettingsModel({
    required this.id,
    required this.name,
    required this.currency,
    required this.timeZoneId,
    required this.weekStartsOn,
    required this.halfDayUnits,
    required this.leaveUnits,
    required this.monthlyToDailyDivisor,
    required this.quotationNumberPrefix,
    required this.nextQuotationSequence,
    required this.settlementNumberPrefix,
    required this.nextSettlementSequence,
    this.address,
    this.phone,
    this.email,
  });

  factory BusinessSettingsModel.fromJson(Json json) => BusinessSettingsModel(
    id: json.str('id'),
    name: json.str('name'),
    currency: json.str('currency'),
    timeZoneId: json.str('timeZoneId'),
    address: json.strOrNull('address'),
    phone: json.strOrNull('phone'),
    email: json.strOrNull('email'),
    weekStartsOn: json.readEnum(
      'weekStartsOn',
      WeekDay.values,
      WeekDay.unknown,
    ),
    halfDayUnits: json.decimal('halfDayUnits'),
    leaveUnits: json.decimal('leaveUnits'),
    monthlyToDailyDivisor: json.decimal('monthlyToDailyDivisor'),
    quotationNumberPrefix: json.str('quotationNumberPrefix'),
    nextQuotationSequence: json.integer('nextQuotationSequence'),
    settlementNumberPrefix: json.str('settlementNumberPrefix'),
    nextSettlementSequence: json.integer('nextSettlementSequence'),
  );

  final String id;
  final String name;
  final String currency;
  final String timeZoneId;
  final String? address;
  final String? phone;
  final String? email;
  final WeekDay weekStartsOn;
  final Decimal halfDayUnits;
  final Decimal leaveUnits;
  final Decimal monthlyToDailyDivisor;
  final String quotationNumberPrefix;
  final int nextQuotationSequence;
  final String settlementNumberPrefix;
  final int nextSettlementSequence;

  Json toJson() => {
    'id': id,
    'name': name,
    'currency': currency,
    'timeZoneId': timeZoneId,
    'address': address,
    'phone': phone,
    'email': email,
    'weekStartsOn': enumToWire(weekStartsOn),
    'halfDayUnits': decimalToJson(halfDayUnits),
    'leaveUnits': decimalToJson(leaveUnits),
    'monthlyToDailyDivisor': decimalToJson(monthlyToDailyDivisor),
    'quotationNumberPrefix': quotationNumberPrefix,
    'nextQuotationSequence': nextQuotationSequence,
    'settlementNumberPrefix': settlementNumberPrefix,
    'nextSettlementSequence': nextSettlementSequence,
  };

  BusinessSettings toEntity() => BusinessSettings(
    id: id,
    name: name,
    currency: currency,
    timeZoneId: timeZoneId,
    address: address,
    phone: phone,
    email: email,
    weekStartsOn: weekStartsOn,
    halfDayUnits: halfDayUnits,
    leaveUnits: leaveUnits,
    monthlyToDailyDivisor: monthlyToDailyDivisor,
    quotationNumberPrefix: quotationNumberPrefix,
    nextQuotationSequence: nextQuotationSequence,
    settlementNumberPrefix: settlementNumberPrefix,
    nextSettlementSequence: nextSettlementSequence,
  );
}
