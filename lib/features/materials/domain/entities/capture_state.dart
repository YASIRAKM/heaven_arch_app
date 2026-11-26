/// `CaptureState` from the API:
/// Processing → NeedsReview → Confirmed | Rejected | Failed.
enum CaptureState {
  processing,
  needsReview,
  confirmed,
  rejected,
  failed,
  unknown,
}
