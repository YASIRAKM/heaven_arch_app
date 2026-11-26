/// What the change password form submits.
final class ChangePasswordFormData {
  const ChangePasswordFormData({
    required this.currentPassword,
    required this.newPassword,
  });

  final String currentPassword;
  final String newPassword;
}
