import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';

part 'business_settings.freezed.dart';

/// The business profile, payroll rules and document numbering
/// (`BusinessSettingsDto` in `Features/BusinessSettings/BusinessService.cs`).
///
/// [halfDayUnits], [leaveUnits] and [monthlyToDailyDivisor] feed the
/// server's payroll calculation (`PayrollCalculator.cs`); the app only shows
/// and edits them. The `next*Sequence` values are read-only: the server
/// issues document numbers.
@freezed
abstract class BusinessSettings with _$BusinessSettings {
  const factory BusinessSettings({
    required String id,
    required String name,
    required String currency,
    required String timeZoneId,
    required WeekDay weekStartsOn,
    required Decimal halfDayUnits,
    required Decimal leaveUnits,
    required Decimal monthlyToDailyDivisor,
    required String quotationNumberPrefix,
    required int nextQuotationSequence,
    required String settlementNumberPrefix,
    required int nextSettlementSequence,
    String? address,
    String? phone,
    String? email,
  }) = _BusinessSettings;
}
