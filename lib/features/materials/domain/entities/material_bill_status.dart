/// `MaterialBillStatus` from the API (`Domain/Enums/Enums.cs`):
/// Draft → Reviewed → Posted, or Voided.
enum MaterialBillStatus {
  draft,
  reviewed,
  posted,
  voided,

  /// A value this app version does not know. Treated as read-only.
  unknown,
}
