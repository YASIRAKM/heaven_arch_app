/// Lifecycle state of one quotation version (API `QuotationStatus`).
///
/// Draft, then Submitted, then Approved or Rejected. A revision supersedes the
/// version it replaces. Transitions are decided by the server.
enum QuotationStatus {
  draft,
  submitted,
  approved,
  rejected,
  superseded,
  closed,

  /// A value this app version does not know.
  unknown,
}
