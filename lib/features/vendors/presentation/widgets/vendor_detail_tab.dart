/// Sections of the vendor detail screen, carried in the `tab` query so a web
/// refresh or shared link opens the same one.
enum VendorDetailTab {
  statement('statement', 'Statement'),
  payments('payments', 'Payments'),
  profile('profile', 'Profile')
  ;

  const VendorDetailTab(this.queryValue, this.label);

  final String queryValue;
  final String label;

  /// The tab named by [value], or null when it is missing or unknown.
  static VendorDetailTab? fromQuery(String? value) {
    for (final tab in values) {
      if (tab.queryValue == value) return tab;
    }
    return null;
  }

  /// Statement and payments are Owner/Administrator reads in the API; other
  /// roles see the profile only.
  static List<VendorDetailTab> available({required bool canManage}) =>
      canManage ? values : const [VendorDetailTab.profile];

  /// The tab to show for a requested one, falling back to the first available.
  static VendorDetailTab resolve(
    VendorDetailTab? requested, {
    required bool canManage,
  }) {
    final tabs = available(canManage: canManage);
    return requested != null && tabs.contains(requested)
        ? requested
        : tabs.first;
  }
}
