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

  /// Returns a validation failure, or null when the draft passes.
  static Failure? checkSettings(BusinessSettingsDraft draft) {
    final errors = <String, List<String>>{};
    void add(String field, String message) =>
        (errors[field] ??= []).add(message);

    final name = draft.name.trim();
    if (name.isEmpty) add('name', 'Name is required.');
    if (name.length > 200) add('name', 'Use at most 200 characters.');
    if (draft.currency.trim().length != 3) {
      add('currency', 'Use a 3-letter currency code, such as INR.');
    }
    final zone = draft.timeZoneId.trim();
    if (zone.isEmpty) add('timeZoneId', 'Time zone is required.');
    if (zone.length > 100) add('timeZoneId', 'Use at most 100 characters.');
    if ((draft.address?.length ?? 0) > 500) {
      add('address', 'Use at most 500 characters.');
    }
    if ((draft.phone?.length ?? 0) > 50) {
      add('phone', 'Use at most 50 characters.');
    }
    final email = draft.email;
    if (email != null && email.isNotEmpty && !isEmail(email)) {
      add('email', 'Enter a valid email address.');
    }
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
    _checkPrefix(draft.quotationNumberPrefix, 'quotationNumberPrefix', add);
    _checkPrefix(draft.settlementNumberPrefix, 'settlementNumberPrefix', add);
    return _result(errors);
  }

  /// Returns a validation failure, or null when the new member passes.
  static Failure? checkNewMember(NewMember member) {
    final errors = <String, List<String>>{};
    void add(String field, String message) =>
        (errors[field] ??= []).add(message);

    final email = member.email.trim();
    if (email.isEmpty) {
      add('email', 'Email is required.');
    } else if (!isEmail(email)) {
      add('email', 'Enter a valid email address.');
    }
    final name = member.fullName.trim();
    if (name.isEmpty) add('fullName', 'Full name is required.');
    if (name.length > 200) add('fullName', 'Use at most 200 characters.');
    if (member.role == UserRole.unknown) add('role', 'Choose a role.');
    return _result(errors);
  }

  /// FluentValidation's `EmailAddress()` check: one `@` with text on both
  /// sides. Deliberately no stricter than the server.
  static bool isEmail(String value) {
    final at = value.indexOf('@');
    return at > 0 && at == value.lastIndexOf('@') && at < value.length - 1;
  }

  static void _checkPrefix(
    String value,
    String field,
    void Function(String, String) add,
  ) {
    final prefix = value.trim();
    if (prefix.isEmpty) {
      add(field, 'Prefix is required.');
    } else if (prefix.length > 10) {
      add(field, 'Use at most 10 characters.');
    } else if (!_prefix.hasMatch(prefix)) {
      add(field, 'Use letters and digits only.');
    }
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
