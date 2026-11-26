import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

/// Attendance views (UX 4.4: daily register/quick entry, weekly
/// matrix/totals). [day] and [week] are the register; [matrix] lays the week
/// out by employee and day; [entry] records a day for many employees at once
/// (`POST /attendance/bulk`).
enum AttendanceView {
  day,
  week,
  matrix,
  entry
  ;

  /// Whether the view covers the business week containing the date.
  bool get coversWeek => this == week || this == matrix;
}

/// The register's view state as it lives in the URL query, so the date,
/// view and filters survive a web refresh and can be shared (`wiring.md`).
/// An `employeeId` arrives from the People handoff.
@immutable
final class AttendanceRouteQuery {
  const AttendanceRouteQuery({
    required this.date,
    this.view = AttendanceView.day,
    this.status,
    this.employeeId,
    this.projectId,
    this.page = 1,
  });

  /// Reads the query. A missing or malformed date means [today].
  factory AttendanceRouteQuery.fromUri(Uri uri, {required DateTime today}) {
    final params = uri.queryParameters;
    DateTime date;
    try {
      date = DateOnly.parse(params[AttendanceQueryKeys.date] ?? '');
    } on FormatException {
      date = DateOnly.from(today);
    }
    final page = int.tryParse(params[AttendanceQueryKeys.page] ?? '') ?? 1;
    return AttendanceRouteQuery(
      date: date,
      view: switch (params[AttendanceQueryKeys.view]) {
        AttendanceQueryKeys.weekValue => AttendanceView.week,
        AttendanceQueryKeys.matrixValue => AttendanceView.matrix,
        AttendanceQueryKeys.entryValue => AttendanceView.entry,
        _ => AttendanceView.day,
      },
      status: AttendanceStatus.recordable
          .where((status) => status.name == params[AttendanceQueryKeys.status])
          .firstOrNull,
      employeeId: _nonBlank(params[RouteParams.employeeId]),
      projectId: _nonBlank(params[RouteParams.projectId]),
      page: page < 1 ? 1 : page,
    );
  }

  /// The anchor date: the day shown, or a day inside the week shown.
  final DateTime date;
  final AttendanceView view;
  final AttendanceStatus? status;
  final String? employeeId;
  final String? projectId;
  final int page;

  bool get isFiltered =>
      status != null || employeeId != null || projectId != null;

  Map<String, String> toQueryParameters() => {
    AttendanceQueryKeys.date: DateOnly.format(date),
    AttendanceQueryKeys.view: ?_viewValue(view),
    if (status case final s?) AttendanceQueryKeys.status: s.name,
    RouteParams.employeeId: ?employeeId,
    RouteParams.projectId: ?projectId,
    if (page > 1) AttendanceQueryKeys.page: '$page',
  };

  AttendanceListQuery toListQuery(AttendancePeriod period) =>
      AttendanceListQuery(
        from: period.from,
        to: period.to,
        employeeId: employeeId,
        projectId: projectId,
        status: status,
        page: page,
      );

  /// Period and scope without status and page: the key for status counts.
  AttendanceRouteQuery get scope => AttendanceRouteQuery(
    date: date,
    view: view,
    employeeId: employeeId,
    projectId: projectId,
  );

  AttendanceRouteQuery withView(AttendanceView value) => AttendanceRouteQuery(
    date: date,
    view: value,
    status: status,
    employeeId: employeeId,
    projectId: projectId,
  );

  AttendanceRouteQuery withDate(DateTime value) => AttendanceRouteQuery(
    date: DateOnly.from(value),
    view: view,
    status: status,
    employeeId: employeeId,
    projectId: projectId,
  );

  AttendanceRouteQuery withStatus(AttendanceStatus? value) =>
      AttendanceRouteQuery(
        date: date,
        view: view,
        status: value,
        employeeId: employeeId,
        projectId: projectId,
      );

  AttendanceRouteQuery withPage(int value) => AttendanceRouteQuery(
    date: date,
    view: view,
    status: status,
    employeeId: employeeId,
    projectId: projectId,
    page: value,
  );

  /// Drops every filter, keeping the date and view.
  AttendanceRouteQuery get cleared =>
      AttendanceRouteQuery(date: date, view: view);

  @override
  bool operator ==(Object other) =>
      other is AttendanceRouteQuery &&
      other.date == date &&
      other.view == view &&
      other.status == status &&
      other.employeeId == employeeId &&
      other.projectId == projectId &&
      other.page == page;

  @override
  int get hashCode =>
      Object.hash(date, view, status, employeeId, projectId, page);
}

String? _viewValue(AttendanceView view) => switch (view) {
  AttendanceView.day => null,
  AttendanceView.week => AttendanceQueryKeys.weekValue,
  AttendanceView.matrix => AttendanceQueryKeys.matrixValue,
  AttendanceView.entry => AttendanceQueryKeys.entryValue,
};

String? _nonBlank(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
