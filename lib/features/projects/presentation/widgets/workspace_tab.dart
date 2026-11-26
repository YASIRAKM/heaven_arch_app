/// The project workspace sections (React `ProjectWorkspace` `tabs`), in
/// order. [slug] is the `:tab` path segment, so each tab deep-links.
enum WorkspaceTab {
  overview('overview', 'Overview'),
  plans('plans', 'Plans & files'),
  quotations('quotations', 'Quotations'),
  bills('bills', 'Bills'),
  ledger('ledger', 'Ledger'),
  settlements('settlements', 'Settlements')
  ;

  const WorkspaceTab(this.slug, this.label);

  final String slug;
  final String label;

  /// The tab for a `:tab` segment; a missing or unknown one opens Overview,
  /// as React does.
  static WorkspaceTab fromSlug(String? slug) => WorkspaceTab.values.firstWhere(
    (t) => t.slug == slug,
    orElse: () => WorkspaceTab.overview,
  );
}
