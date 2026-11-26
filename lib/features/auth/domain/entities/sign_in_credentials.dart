/// Input to `POST auth/login`. No `toString`, so the password cannot reach a
/// log by accident.
final class SignInCredentials {
  const SignInCredentials({
    required this.email,
    required this.password,
    this.businessId,
  });

  final String email;
  final String password;

  /// Sign in to this business instead of the default membership.
  final String? businessId;
}
