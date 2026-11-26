/// What the sign-in form submits. No `toString`, so the password cannot reach
/// a log by accident.
final class SignInFormData {
  const SignInFormData({required this.email, required this.password});

  final String email;
  final String password;
}
