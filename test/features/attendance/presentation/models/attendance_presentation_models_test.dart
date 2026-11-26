import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../fixtures/attendance_fixtures.dart';

void main() {
  final today = DateTime.utc(2026, 10, 29);

  group('AttendanceRouteQuery', () {
    test('reads date, view, status, scope and page from the URL', () {
      final query = AttendanceRouteQuery.fromUri(
        Uri.parse(
          '/operations/attendance?date=2026-10-27&view=week&status=halfDay'
          '&employeeId=e1&projectId=p1&page=2',
        ),
        today: today,
      );

      expect(query.date, DateTime.utc(2026, 10, 27));
      expect(query.view, AttendanceView.week);
      expect(query.status, AttendanceStatus.halfDay);
      expect(query.employeeId, 'e1');
      expect(query.projectId, 'p1');
      expect(query.page, 2);
      expect(query.isFiltered, isTrue);
    });

    test('a missing or malformed date means today', () {
      final query = AttendanceRouteQuery.fromUri(
        Uri.parse('/operations/attendance?date=yesterday&status=unknown'),
        today: today,
      );

      expect(query, AttendanceRouteQuery(date: today));
    });

    test('round-trips through the URL', () {
      final query = AttendanceRouteQuery(
        date: today,
        view: AttendanceView.week,
        status: AttendanceStatus.leave,
        employeeId: 'e1',
        page: 3,
      );

      final back = AttendanceRouteQuery.fromUri(
        Uri(
          path: '/operations/attendance',
          queryParameters: query.toQueryParameters(),
        ),
        today: DateTime.utc(2000),
      );

      expect(back, query);
    });

    test('maps the period to an inclusive API range', () {
      final query = AttendanceRouteQuery(date: today, employeeId: 'e1');
      final period = AttendancePeriod.day(today);

      final list = query.toListQuery(period);

      expect(list.from, today);
      expect(list.to, today);
      expect(list.employeeId, 'e1');
    });

    test('changing the status or date starts again from page 1', () {
      final query = AttendanceRouteQuery(date: today, page: 5);

      expect(query.withStatus(AttendanceStatus.absent).page, 1);
      expect(query.withDate(DateTime.utc(2026, 10, 30)).page, 1);
    });

    test('scope drops status and page so counts are not refetched', () {
      final query = AttendanceRouteQuery(
        date: today,
        status: AttendanceStatus.absent,
        page: 2,
      );

      expect(query.scope, AttendanceRouteQuery(date: today));
    });
  });

  group('AttendancePermissions', () {
    test('Owner, Administrator and Site Supervisor may record', () {
      expect(AttendancePermissions.canRecord(UserRole.owner), isTrue);
      expect(AttendancePermissions.canRecord(UserRole.administrator), isTrue);
      expect(AttendancePermissions.canRecord(UserRole.siteSupervisor), isTrue);
      expect(AttendancePermissions.canRecord(UserRole.viewer), isFalse);
      expect(AttendancePermissions.canRecord(null), isFalse);
    });

    test('only a Site Supervisor must allocate a project', () {
      expect(
        AttendancePermissions.mustAllocateProject(UserRole.siteSupervisor),
        isTrue,
      );
      expect(
        AttendancePermissions.mustAllocateProject(UserRole.owner),
        isFalse,
      );
    });

    test('payroll handoff is for Owner and Administrator', () {
      expect(
        AttendancePermissions.canOpenPayroll(UserRole.administrator),
        isTrue,
      );
      expect(
        AttendancePermissions.canOpenPayroll(UserRole.siteSupervisor),
        isFalse,
      );
    });
  });

  group('AttendanceDisplay', () {
    test('every status has text and a tone', () {
      expect(AttendanceStatus.halfDay.label, 'Half day');
      expect(AttendanceStatus.absent.tone, StatusTone.danger);
      expect(AttendanceStatus.unknown.label, 'Unknown status');
    });

    test('overtime shows its explicit unit', () {
      expect(sampleRecord().overtimeSummary, '1.5 hours');
      expect(
        sampleRecord()
            .copyWith(overtimeHours: Decimal.zero, overtimeShifts: Decimal.one)
            .overtimeSummary,
        '1 shift',
      );
      expect(
        sampleRecord().copyWith(overtimeHours: Decimal.zero).overtimeSummary,
        '—',
      );
    });

    test('a row with no project reads Unassigned', () {
      expect(
        sampleRecord(projectId: null, projectName: null).allocationLabel,
        'Unassigned',
      );
    });
  });
}
