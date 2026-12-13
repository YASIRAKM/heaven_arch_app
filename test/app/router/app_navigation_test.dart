import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

List<String> _labels(PrimaryDestination d, UserRole? role) => [
  for (final item in AppNavigation.itemsFor(d, role)) item.label,
];

void main() {
  group('PrimaryDestination', () {
    test('has Home plus the four destinations in order', () {
      expect(
        PrimaryDestination.values.map((d) => d.label),
        ['Home', 'Clients', 'Projects', 'Operations', 'Money'],
      );
    });

    test(
      'opens Home on Dashboard, Operations on People and Money on Bills',
      () {
        expect(PrimaryDestination.home.path, AppRoutes.dashboard);
        expect(PrimaryDestination.operations.path, AppRoutes.people);
        expect(PrimaryDestination.money.path, AppRoutes.bills);
      },
    );
  });

  group('AppNavigation.itemsFor', () {
    test('shows only any-member modules when no session role is known', () {
      expect(_labels(PrimaryDestination.operations, null), [
        'Materials & bills',
        'Equipment & overheads',
      ]);
      expect(_labels(PrimaryDestination.money, null), hasLength(5));
      expect(_labels(PrimaryDestination.projects, null), [
        'Projects',
        'Workspace',
      ]);
    });

    test('shows owners and administrators every module', () {
      for (final role in [UserRole.owner, UserRole.administrator]) {
        final count = PrimaryDestination.values
            .map((d) => AppNavigation.itemsFor(d, role).length)
            .reduce((a, b) => a + b);
        expect(count, AppNavigation.items.length, reason: role.name);
      }
    });

    test('hides Owner and Admin modules from site supervisors', () {
      expect(_labels(PrimaryDestination.operations, UserRole.siteSupervisor), [
        'People & crew',
        'Attendance',
        'Materials & bills',
        'Equipment & overheads',
      ]);
      expect(_labels(PrimaryDestination.money, UserRole.siteSupervisor), [
        'Quotations',
        'Bills review',
        'Advances',
        'Vendors',
        'Reports',
      ]);
    });

    test('shows viewers only modules any member can read', () {
      expect(_labels(PrimaryDestination.operations, UserRole.viewer), [
        'Materials & bills',
        'Equipment & overheads',
      ]);
      expect(
        _labels(PrimaryDestination.money, UserRole.unknown),
        _labels(PrimaryDestination.money, UserRole.viewer),
      );
    });

    test('hides role-gated modules when no session is known', () {
      expect(
        _labels(PrimaryDestination.money, null),
        _labels(PrimaryDestination.money, UserRole.viewer),
      );
      expect(AppModule.payroll.isVisibleTo(null), isFalse);
    });

    test('keeps at least one module in every destination for every role', () {
      for (final role in [...UserRole.values, null]) {
        for (final d in PrimaryDestination.values) {
          expect(AppNavigation.itemsFor(d, role), isNotEmpty);
        }
      }
    });
  });

  group('AppNavigation.defaultLocation', () {
    test('is the first module the role can see', () {
      expect(
        AppNavigation.defaultLocation(
          PrimaryDestination.operations,
          UserRole.viewer,
        ),
        AppRoutes.materials,
      );
      expect(
        AppNavigation.defaultLocation(
          PrimaryDestination.operations,
          UserRole.owner,
        ),
        AppRoutes.people,
      );
    });
  });

  group('AppNavigation.titleFor', () {
    test('matches the prototype titles', () {
      expect(AppNavigation.titleFor('/dashboard'), 'Dashboard');
      expect(AppNavigation.titleFor('/clients'), 'Clients');
      expect(AppNavigation.titleFor('/clients/c-1'), 'Client profile');
      expect(AppNavigation.titleFor('/projects'), 'Projects');
      expect(
        AppNavigation.titleFor('/projects/workspace/ledger'),
        'Project workspace',
      );
      expect(
        AppNavigation.titleFor('/projects/p-1/workspace'),
        'Project workspace',
      );
      expect(AppNavigation.titleFor('/money/payroll'), 'Weekly payroll');
      expect(AppNavigation.titleFor('/money/bills/b-1'), 'Bills review');
      expect(AppNavigation.titleFor('/nowhere'), 'WorkLedger');
    });
  });

  group('ModuleNavItem.isActiveAt', () {
    final projects = AppNavigation.items.firstWhere(
      (i) => i.label == 'Projects',
    );
    final workspace = AppNavigation.items.firstWhere(
      (i) => i.label == 'Workspace',
    );
    final bills = AppNavigation.items.firstWhere(
      (i) => i.label == 'Bills review',
    );

    test('keeps the Projects list inactive inside a workspace', () {
      expect(projects.isActiveAt('/projects'), isTrue);
      expect(projects.isActiveAt('/projects/workspace'), isFalse);
    });

    test('marks Workspace active for any project workspace', () {
      expect(workspace.isActiveAt('/projects/workspace/plans'), isTrue);
      expect(workspace.isActiveAt('/projects/p-1/workspace/ledger'), isTrue);
      expect(workspace.isActiveAt('/projects'), isFalse);
    });

    test('marks a module active on its detail path', () {
      expect(bills.isActiveAt('/money/bills/b-1'), isTrue);
      expect(bills.isActiveAt('/money/billsx'), isFalse);
    });
  });

  group('AppModule.forPath', () {
    test('finds the owning module or none', () {
      expect(AppModule.forPath('/dashboard'), AppModule.dashboard);
      expect(AppModule.forPath('/operations/fleet/v-1'), AppModule.fleet);
      expect(AppModule.forPath('/projects/p-1/workspace'), AppModule.projects);
      expect(AppModule.forPath('/operations'), isNull);
    });
  });

  group('AppNavigation.allSectionsFor', () {
    test('includes Administration for Owner and hides it for Viewer', () {
      final ownerSections = AppNavigation.allSectionsFor(UserRole.owner);
      expect(
        ownerSections.map((s) => s.heading),
        contains('ADMINISTRATION'),
      );
      final viewerSections = AppNavigation.allSectionsFor(UserRole.viewer);
      expect(
        viewerSections.map((s) => s.heading),
        isNot(contains('ADMINISTRATION')),
      );
    });
  });
}
