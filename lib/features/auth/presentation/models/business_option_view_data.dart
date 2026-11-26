/// A business the person belongs to, in the switch business list.
final class BusinessOptionViewData {
  const BusinessOptionViewData({
    required this.id,
    required this.name,
    required this.roleLabel,
    required this.isCurrent,
  });

  final String id;
  final String name;
  final String roleLabel;
  final bool isCurrent;
}
