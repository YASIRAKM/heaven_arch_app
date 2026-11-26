/// A settlement's state (API `SettlementStatus`): Draft → Finalized, or
/// Superseded when a later draft replaces it.
enum SettlementStatusView {
  draft,
  finalized,
  superseded,

  /// A status this app version does not know.
  unknown,
}
