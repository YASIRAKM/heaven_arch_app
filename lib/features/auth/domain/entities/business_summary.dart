import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_summary.freezed.dart';

/// The business the current token is scoped to (`BusinessSummaryDto`).
@freezed
abstract class BusinessSummary with _$BusinessSummary {
  const factory BusinessSummary({
    required String id,
    required String name,
    required String currency,
    required String timeZoneId,
  }) = _BusinessSummary;
}
