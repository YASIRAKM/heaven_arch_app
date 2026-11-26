import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_display.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_permissions.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_route_query.dart';

import '../../fixtures/people_fixtures.dart';

void main() {
  group('PeopleRouteQuery', () {
    test('reads filter, search and page from the URL', () {
      final query = PeopleRouteQuery.fromUri(
        Uri.parse('/operations/people?status=inactive&q=ravi&page=3'),
      );

      expect(query.filter, PeopleFilter.inactive);
      expect(query.search, 'ravi');
      expect(query.page, 3);
      expect(query.isFiltered, isTrue);
    });

    test('falls back to defaults for unknown values', () {
      final query = PeopleRouteQuery.fromUri(
        Uri.parse('/operations/people?status=weird&page=-2'),
      );

      expect(query, const PeopleRouteQuery());
    });

    test('maps to the API list query', () {
      const query = PeopleRouteQuery(
        filter: PeopleFilter.active,
        search: 'mason',
        page: 2,
      );

      expect(
        query.toListQuery(),
        const EmployeeListQuery(search: 'mason', isActive: true, page: 2),
      );
    });

    test('writes only non-default values back to the URL', () {
      expect(const PeopleRouteQuery().toQueryParameters(), isEmpty);
      expect(
        const PeopleRouteQuery(
          filter: PeopleFilter.active,
          search: 'x',
          page: 2,
        ).toQueryParameters(),
        {'status': 'active', 'q': 'x', 'page': '2'},
      );
    });

    test('a new filter or search starts again from page 1', () {
      const query = PeopleRouteQuery(page: 4);

      expect(query.withFilter(PeopleFilter.active).page, 1);
      expect(query.withSearch('ravi').page, 1);
    });
  });

  group('PeoplePermissions', () {
    test('only Owner and Administrator manage employees', () {
      expect(PeoplePermissions.canManage(UserRole.owner), isTrue);
      expect(PeoplePermissions.canManage(UserRole.administrator), isTrue);
      expect(PeoplePermissions.canManage(UserRole.siteSupervisor), isFalse);
      expect(PeoplePermissions.canManage(UserRole.viewer), isFalse);
      expect(PeoplePermissions.canManage(null), isFalse);
    });

    test('a Site Supervisor may open attendance but not payroll', () {
      expect(
        PeoplePermissions.canOpenAttendance(UserRole.siteSupervisor),
        isTrue,
      );
      expect(
        PeoplePermissions.canOpenPayroll(UserRole.siteSupervisor),
        isFalse,
      );
      expect(PeoplePermissions.canOpenAttendance(UserRole.viewer), isFalse);
    });
  });

  group('EmployeeDisplay', () {
    test('shows the daily wage with its unit', () {
      expect(sampleEmployee().wageSummary, '₹950 / day');
    });

    test('shows each overtime rate with its unit', () {
      final employee = sampleEmployee().copyWith(
        shiftOtRate: Decimal.fromInt(400),
      );

      expect(employee.overtimeSummary, '₹120 / hour · ₹400 / shift');
    });

    test('says when there is no overtime rate', () {
      final employee = sampleEmployee().copyWith(hourlyOtRate: Decimal.zero);

      expect(employee.overtimeSummary, 'No overtime rate');
    });
  });
}
