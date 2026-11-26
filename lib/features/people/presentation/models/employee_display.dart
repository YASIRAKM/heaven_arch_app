import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Display text for employee values. Formatting lives in presentation only.
extension EmployeeDisplay on Employee {
  String get statusLabel => isActive ? 'Active' : 'Inactive';

  StatusTone get statusTone =>
      isActive ? StatusTone.success : StatusTone.neutral;

  String get wageTypeLabel => wageType.label;

  /// The pay basis the directory shows, with the unit beside the amount.
  String get wageSummary => switch (wageType) {
    WageType.daily => '${_money(dailyRate)} / day',
    WageType.monthly =>
      '${_money(monthlySalary)} / month · ${_money(effectiveDailyRate)} / day',
    WageType.unknown => '${_money(effectiveDailyRate)} / day',
  };

  /// Overtime rates with their unit beside each (UX §4.3).
  String get overtimeSummary {
    final parts = [
      if (hourlyOtRate > Decimal.zero) '${_money(hourlyOtRate)} / hour',
      if (shiftOtRate > Decimal.zero) '${_money(shiftOtRate)} / shift',
    ];
    return parts.isEmpty ? 'No overtime rate' : parts.join(' · ');
  }
}

extension WageTypeDisplay on WageType {
  String get label => switch (this) {
    WageType.daily => 'Daily wage',
    WageType.monthly => 'Monthly salary',
    WageType.unknown => 'Unknown wage type',
  };
}

String _money(Decimal amount) => formatMoney(amount, omitZeroPaise: true);
