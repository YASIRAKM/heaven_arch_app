import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';

part 'business_settings_draft.freezed.dart';

/// The editable settings (`UpdateBusinessRequest`). `PUT /business` replaces
/// all of them, so a draft always carries every field.
@freezed
abstract class BusinessSettingsDraft with _$BusinessSettingsDraft {
  const factory BusinessSettingsDraft({
    required String name,
    required String currency,
    required String timeZoneId,
    required WeekDay weekStartsOn,
    required Decimal halfDayUnits,
    required Decimal leaveUnits,
    required Decimal monthlyToDailyDivisor,
    required String quotationNumberPrefix,
    required String settlementNumberPrefix,
    String? address,
    String? phone,
    String? email,
  }) = _BusinessSettingsDraft;

  /// The current settings as a starting draft.
  factory BusinessSettingsDraft.from(BusinessSettings s) =>
      BusinessSettingsDraft(
        name: s.name,
        currency: s.currency,
        timeZoneId: s.timeZoneId,
        address: s.address,
        phone: s.phone,
        email: s.email,
        weekStartsOn: s.weekStartsOn,
        halfDayUnits: s.halfDayUnits,
        leaveUnits: s.leaveUnits,
        monthlyToDailyDivisor: s.monthlyToDailyDivisor,
        quotationNumberPrefix: s.quotationNumberPrefix,
        settlementNumberPrefix: s.settlementNumberPrefix,
      );
}
