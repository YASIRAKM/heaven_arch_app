/// Input to `POST auth/reset-password`: the emailed code and a new password.
/// No `toString`.
final class PasswordReset {
  const PasswordReset({
    required this.email,
    required this.token,
    required this.newPassword,
  });

  final String email;
  final String token;
  final String newPassword;
}
