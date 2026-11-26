/// Client-side checks that mirror `AuthContracts.cs`. They save a round trip;
/// the server still decides.
abstract final class AuthValidators {
  static const _maxName = 200;
  static const _maxEmail = 256;
  static const _maxPhone = 50;
  static const _minPassword = 8;
  static const _maxPassword = 128;

  static final _emailShape = RegExp(r'^[^@\s]+@[^@\s]+$');

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Enter your email address.';
    if (text.length > _maxEmail) {
      return 'Use an email address of $_maxEmail characters or fewer.';
    }
    if (!_emailShape.hasMatch(text)) {
      return 'Enter a valid email address, like name@example.com.';
    }
    return null;
  }

  /// For an existing password, which may predate the current length rule.
  static String? existingPassword(String? value) =>
      (value?.trim() ?? '').isEmpty ? 'Enter your password.' : null;

  static String? newPassword(String? value) {
    final text = value ?? '';
    if (text.trim().isEmpty) return 'Enter a password.';
    if (text.length < _minPassword) {
      return 'Use at least $_minPassword characters.';
    }
    if (text.length > _maxPassword) {
      return 'Use $_maxPassword characters or fewer.';
    }
    return null;
  }

  static String? businessName(String? value) =>
      _name(value, 'Enter your business name.');

  static String? fullName(String? value) =>
      _name(value, 'Enter your full name.');

  static String? phone(String? value) =>
      (value?.trim() ?? '').length > _maxPhone
      ? 'Use $_maxPhone characters or fewer.'
      : null;

  static String? resetCode(String? value) =>
      (value?.trim() ?? '').isEmpty ? 'Enter the code from your email.' : null;

  static String? _name(String? value, String emptyMessage) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return emptyMessage;
    if (text.length > _maxName) return 'Use $_maxName characters or fewer.';
    return null;
  }
}
