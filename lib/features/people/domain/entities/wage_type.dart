/// How an employee is paid (API `WageType`: `Daily`, `Monthly`).
enum WageType {
  daily,
  monthly,

  /// A value this app version does not know. Never sent back to the API.
  unknown,
}
