import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';

/// Mirrors `EmployeeRequestValidator` (`EmployeeContracts.cs`) for fast
/// feedback. The server still decides; its `fields` errors use the same keys.
abstract final class EmployeeDraftValidator {
  static const maxFullName = 200;
  static const maxRole = 100;
  static const maxPhone = 50;
  static const maxEmail = 256;
  static const maxPayeeDetails = 300;
  static const maxNotes = 2000;

  static const message = 'One or more fields are invalid.';

  // Same shape check as the server's EmailAddress rule: one @ with text on
  // both sides and no spaces.
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+$');

  /// Field errors keyed by the API's camelCase field names; empty when valid.
  static Map<String, List<String>> validate(EmployeeDraft draft) {
    final errors = <String, List<String>>{};
    void add(String field, String text) =>
        (errors[field] ??= <String>[]).add(text);

    final name = draft.fullName.trim();
    if (name.isEmpty) add('fullName', 'Enter the full name.');
    if (name.length > maxFullName) {
      add('fullName', 'Use $maxFullName characters or fewer.');
    }
    if ((draft.role?.length ?? 0) > maxRole) {
      add('role', 'Use $maxRole characters or fewer.');
    }
    if ((draft.phone?.length ?? 0) > maxPhone) {
      add('phone', 'Use $maxPhone characters or fewer.');
    }
    final email = draft.email?.trim() ?? '';
    if (email.isNotEmpty) {
      if (!_email.hasMatch(email)) add('email', 'Enter a valid email address.');
      if (email.length > maxEmail) {
        add('email', 'Use $maxEmail characters or fewer.');
      }
    }
    if (draft.wageType == WageType.unknown) {
      add('wageType', 'Choose a wage type.');
    }
    if (draft.wageType == WageType.daily && draft.dailyRate <= Decimal.zero) {
      add('dailyRate', 'A daily-wage employee needs a daily rate.');
    }
    if (draft.wageType == WageType.monthly &&
        draft.monthlySalary <= Decimal.zero) {
      add('monthlySalary', 'A monthly employee needs a monthly salary.');
    }
    for (final (field, value) in [
      ('dailyRate', draft.dailyRate),
      ('monthlySalary', draft.monthlySalary),
      ('hourlyOtRate', draft.hourlyOtRate),
      ('shiftOtRate', draft.shiftOtRate),
    ]) {
      if (value < Decimal.zero) add(field, 'Enter zero or a positive amount.');
    }
    if ((draft.payeeDetails?.length ?? 0) > maxPayeeDetails) {
      add('payeeDetails', 'Use $maxPayeeDetails characters or fewer.');
    }
    if ((draft.notes?.length ?? 0) > maxNotes) {
      add('notes', 'Use $maxNotes characters or fewer.');
    }
    return errors;
  }
}
