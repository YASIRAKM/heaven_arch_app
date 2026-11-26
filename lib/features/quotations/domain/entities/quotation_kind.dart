/// Whether a quotation is the project's first contract figure or a variation
/// on top of it (API `QuotationKind`).
enum QuotationKind {
  initial,

  /// A variation (API `Additional`).
  additional,

  /// A value this app version does not know.
  unknown,
}
