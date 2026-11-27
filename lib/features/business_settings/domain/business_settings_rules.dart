import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';

/// Field checks mirrored from `UpdateBusinessRequestValidator` and
/// `AddMemberRequestValidator` (`BusinessService.cs`), for fast feedback
/// only. The server's answer still decides. Field keys are the camelCase
/// request names, so server and client errors land on the same inputs.
abstract final class BusinessSettingsRules {
  static final _prefix = RegExp(r'^[A-Za-z0-9]+$');

  static String? validateName(String? value) {
    final name = (value ?? '').trim();
    if (name.isEmpty) return 'Name is required.';
    if (name.length > 200) return 'Use at most 200 characters.';
    return null;
  }

  static String? validateCurrency(String? value) =>
      (value ?? '').trim().length == 3
      ? null
      : 'Use a 3-letter currency code, such as INR.';

  static String? validateTimeZoneId(String? value) {
    final zone = (value ?? '').trim();
    if (zone.isEmpty) return 'Time zone is required.';
    if (zone.length > 100) return 'Use at most 100 characters.';
    return null;
  }

  static String? validateAddress(String? value) =>
      (value?.length ?? 0) > 500 ? 'Use at most 500 characters.' : null;

  static String? validatePhone(String? value) =>
      (value?.length ?? 0) > 50 ? 'Use at most 50 characters.' : null;

  static String? validateOptionalEmail(String? value) =>
      value != null && value.isNotEmpty && !isEmail(value)
      ? 'Enter a valid email address.'
      : null;

  static String? validateRequiredEmail(String? value) {
    final email = (value ?? '').trim();
    if (email.isEmpty) return 'Email is required.';
    if (!isEmail(email)) return 'Enter a valid email address.';
    return null;
  }

  static String? validateFullName(String? value) {
    final name = (value ?? '').trim();
    if (name.isEmpty) return 'Full name is required.';
    if (name.length > 200) return 'Use at most 200 characters.';
    return null;
  }

  static String? validateUnitFraction(String? value) {
    final parsed = Decimal.tryParse((value ?? '').trim());
    if (parsed == null) return 'Enter a number.';
    if (!_between(parsed, Decimal.zero, Decimal.one)) {
      return 'Use a value from 0 to 1.';
    }
    return null;
  }

  static String? validateMonthlyDivisor(String? value) {
    final parsed = Decimal.tryParse((value ?? '').trim());
    if (parsed == null) return 'Enter a number.';
    if (!_between(parsed, Decimal.one, Decimal.fromInt(31))) {
      return 'Use a value from 1 to 31.';
    }
    return null;
  }

  static String? validateNumberPrefix(String? value) {
    final prefix = (value ?? '').trim();
    if (prefix.isEmpty) return 'Prefix is required.';
    if (prefix.length > 10) return 'Use at most 10 characters.';
    if (!_prefix.hasMatch(prefix)) return 'Use letters and digits only.';
    return null;
  }

  /// Returns a validation failure, or null when the draft passes.
  static Failure? checkSettings(BusinessSettingsDraft draft) {
    final errors = <String, List<String>>{};
    void add(String field, String? message) {
      if (message != null) (errors[field] ??= []).add(message);
    }

    add('name', validateName(draft.name));
    add('currency', validateCurrency(draft.currency));
    add('timeZoneId', validateTimeZoneId(draft.timeZoneId));
    add('address', validateAddress(draft.address));
    add('phone', validatePhone(draft.phone));
    add('email', validateOptionalEmail(draft.email));
    if (draft.weekStartsOn == WeekDay.unknown) {
      add('weekStartsOn', 'Choose the first day of the week.');
    }
    if (!_between(draft.halfDayUnits, Decimal.zero, Decimal.one)) {
      add('halfDayUnits', 'Use a value from 0 to 1.');
    }
    if (!_between(draft.leaveUnits, Decimal.zero, Decimal.one)) {
      add('leaveUnits', 'Use a value from 0 to 1.');
    }
    if (!_between(
      draft.monthlyToDailyDivisor,
      Decimal.one,
      Decimal.fromInt(31),
    )) {
      add('monthlyToDailyDivisor', 'Use a value from 1 to 31.');
    }
    add(
      'quotationNumberPrefix',
      validateNumberPrefix(draft.quotationNumberPrefix),
    );
    add(
      'settlementNumberPrefix',
      validateNumberPrefix(draft.settlementNumberPrefix),
    );
    return _result(errors);
  }

  /// Returns a validation failure, or null when the new member passes.
  static Failure? checkNewMember(NewMember member) {
    final errors = <String, List<String>>{};
    void add(String field, String? message) {
      if (message != null) (errors[field] ??= []).add(message);
    }

    add('email', validateRequiredEmail(member.email));
    add('fullName', validateFullName(member.fullName));
    if (member.role == UserRole.unknown) add('role', 'Choose a role.');
    return _result(errors);
  }

  /// FluentValidation's `EmailAddress()` check: one `@` with text on both
  /// sides. Deliberately no stricter than the server.
  static bool isEmail(String value) {
    final at = value.indexOf('@');
    return at > 0 && at == value.lastIndexOf('@') && at < value.length - 1;
  }

  static bool _between(Decimal value, Decimal min, Decimal max) =>
      value >= min && value <= max;

  static Failure? _result(Map<String, List<String>> errors) => errors.isEmpty
      ? null
      : Failure.validation(
          message: 'Check the highlighted fields.',
          fields: errors,
        );
}
