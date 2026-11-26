/// Input to `POST auth/register`: a new business and its owner. Currency and
/// time zone are left to the server's defaults (INR, Asia/Kolkata). No
/// `toString`, so the password cannot reach a log.
final class Registration {
  const Registration({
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
