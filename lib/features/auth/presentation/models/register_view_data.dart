/// What the Create business form submits. Currency and time zone are left to
/// the server's defaults.
final class RegisterFormData {
  const RegisterFormData({
    required this.businessName,
    required this.fullName,
    required this.email,
    required this.password,
    this.phone,
  });

  final String businessName;
  final String fullName;
  final String email;
  final String password;
  final String? phone;
}
