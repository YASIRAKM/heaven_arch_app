/// The signed-in person, as the account menu shows them.
final class AccountViewData {
  const AccountViewData({
    required this.fullName,
    required this.email,
    required this.roleLabel,
    required this.businessName,
    required this.hasOtherBusinesses,
    this.canViewAuditLog = false,
  });

  final String fullName;
  final String email;
  final String roleLabel;
  final String businessName;
  final bool hasOtherBusinesses;

  /// `GET /audit` is Owner and Administrator only (`ManageOperations`), so
  /// the entry is hidden from other roles. The API still enforces it.
  final bool canViewAuditLog;

  /// First letters of the first and last names, for the avatar.
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    final first = parts.first;
    if (first.isEmpty) return '?';
    final last = parts.length > 1 ? parts.last[0] : '';
    return '${first[0]}$last'.toUpperCase();
  }
}
