import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/router/shell_redirect.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

void main() {
  test('sends / to the dashboard home', () {
    expect(shellRedirect('/', null), AppRoutes.dashboard);
  });

  test('stays on /dashboard for any member role', () {
    expect(shellRedirect('/dashboard', UserRole.viewer), isNull);
    expect(shellRedirect('/dashboard', null), isNull);
  });

  test('sends /projects/workspace aliases to /projects', () {
    expect(shellRedirect('/projects/workspace', null), AppRoutes.projects);
    expect(
      shellRedirect('/projects/workspace/ledger', UserRole.owner),
      AppRoutes.projects,
    );
  });

  test('sends /operations to People and /money to Bills', () {
    expect(shellRedirect('/operations', null), AppRoutes.people);
    expect(shellRedirect('/money', UserRole.viewer), AppRoutes.bills);
  });

  test('stays on a module the role can see', () {
    expect(shellRedirect('/money/payroll', UserRole.owner), isNull);
    expect(shellRedirect('/money/payroll/run-1', UserRole.owner), isNull);
  });

  test('treats no known session like the least-privileged role', () {
    expect(shellRedirect('/money/payroll/run-1', null), AppRoutes.quotations);
    expect(shellRedirect('/operations/fleet', null), AppRoutes.materials);
    expect(shellRedirect('/money/bills', null), isNull);
  });

  test('moves a viewer off a hidden module to the first visible one', () {
    expect(
      shellRedirect('/money/payroll', UserRole.viewer),
      AppRoutes.quotations,
    );
    expect(
      shellRedirect('/operations/people/e-1', UserRole.viewer),
      AppRoutes.materials,
    );
  });

  test('moves a supervisor off Fleet', () {
    expect(
      shellRedirect('/operations/fleet', UserRole.siteSupervisor),
      AppRoutes.people,
    );
  });

  test('leaves unknown paths for the not-found page', () {
    expect(shellRedirect('/nowhere', UserRole.viewer), isNull);
  });
}
