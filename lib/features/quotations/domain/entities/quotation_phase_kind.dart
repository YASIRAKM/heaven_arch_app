/// Whether a phase is construction work or design and permission fees
/// (API `QuotationPhaseKind`). Fees stay distinguishable in totals.
enum QuotationPhaseKind {
  construction,
  designPermission,

  /// A value this app version does not know.
  unknown,
}
