/// What the reset password form submits.
final class ResetPasswordFormData {
  const ResetPasswordFormData({
    required this.email,
    required this.token,
    required this.newPassword,
  });

  final String email;
  final String token;
  final String newPassword;
}
