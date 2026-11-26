/// Which way the settlement's net amount runs (API `SettlementDirection`).
enum SettlementDirectionView {
  /// The client owes the business.
  receivable,

  /// The business owes the client.
  payable,

  /// Nothing is owed either way.
  settled,

  /// A direction this app version does not know.
  unknown,
}
