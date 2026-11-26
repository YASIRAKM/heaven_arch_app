import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'overhead_period_total.freezed.dart';

/// Overhead spend for a period, as computed by the server
/// (`DashboardDto.OverheadExpenses`): the sum of active Overhead records whose
/// entry date falls in [from]..[to]. Voided records are excluded server side.
@freezed
abstract class OverheadPeriodTotal with _$OverheadPeriodTotal {
  const factory OverheadPeriodTotal({
    required DateTime from,
    required DateTime to,
    required Decimal amount,
  }) = _OverheadPeriodTotal;
}
