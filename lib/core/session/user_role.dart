/// The signed-in member's role in the current business, as the API's
/// `UserRole` enum (`Domain/Enums/Enums.cs`). Used only to choose what to
/// show; the API enforces access.
enum UserRole {
  owner,
  administrator,
  siteSupervisor,
  viewer,

  /// A role this app version does not know. Treated as the least privileged.
  unknown,
}
