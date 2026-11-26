/// A project's state (API `ProjectStatus`). A finalized settlement closes
/// the project.
enum SettlementProjectStatusView {
  planned,
  active,
  onHold,
  closed,

  /// A status this app version does not know.
  unknown,
}
