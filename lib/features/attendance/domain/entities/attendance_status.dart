/// One day's attendance (API `AttendanceStatus`: `FullDay`, `HalfDay`,
/// `Absent`, `Leave`). Payable units per status are business settings and
/// are calculated by the server, never here.
enum AttendanceStatus {
  fullDay,
  halfDay,
  absent,
  leave,

  /// A value this app version does not know. Never sent to the API.
  unknown
  ;

  /// The four statuses a user can record, in the UX spec's order.
  static const List<AttendanceStatus> recordable = [
    fullDay,
    halfDay,
    absent,
    leave,
  ];
}
