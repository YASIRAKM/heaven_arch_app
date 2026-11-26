import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_matrix_page.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_quick_entry_page.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_register_page.dart';

/// `/operations/attendance`: shows the sub-view the URL's `view` names
/// (UX 4.4: daily register/quick entry, weekly matrix/totals).
class AttendancePage extends StatelessWidget {
  const AttendancePage({
    required this.query,
    required this.location,
    super.key,
  });

  final AttendanceRouteQuery query;

  /// The current URI, for the way back from records opened here.
  final Uri location;

  @override
  Widget build(BuildContext context) => switch (query.view) {
    AttendanceView.day || AttendanceView.week => AttendanceRegisterPage(
      query: query,
      location: location,
    ),
    AttendanceView.matrix => AttendanceMatrixPage(
      query: query,
      location: location,
    ),
    AttendanceView.entry => AttendanceQuickEntryPage(
      query: query,
      location: location,
    ),
  };
}
