import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/router/auth_redirect.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';

import '../../helpers/auth_fakes.dart';

void main() {
  final active = SessionState.active(account: testAccount());
  const signedOut = SessionState.signedOut();

  group('restoring', () {
    test('sends a protected path to the session screen with from', () {
      expect(
        authRedirect(
          const SessionState.restoring(),
          Uri.parse('/money/bills/b-1'),
        ),
        '/session?from=%2Fmoney%2Fbills%2Fb-1',
      );
    });

    test('stays on the session screen', () {
      expect(
        authRedirect(const SessionState.restoring(), Uri.parse('/session')),
        isNull,
      );
    });

    test('restore failed also waits on the session screen', () {
      expect(
        authRedirect(
          const SessionState.restoreFailed(failure: Failure.network()),
          Uri.parse(AppRoutes.home),
        ),
        AppRoutes.session,
      );
    });
  });

  group('signed out', () {
    test('sends a protected path to sign-in with from', () {
      expect(
        authRedirect(signedOut, Uri.parse('/clients/c-1')),
        '/sign-in?from=%2Fclients%2Fc-1',
      );
    });

    test('guards the account-level areas outside the shell', () {
      for (final path in [
        AppRoutes.businessSettings,
        AppRoutes.auditLog,
        '/files/f-1',
      ]) {
        expect(
          authRedirect(signedOut, Uri.parse(path)),
          startsWith('${AppRoutes.signIn}?from='),
          reason: path,
        );
        expect(authRedirect(active, Uri.parse(path)), isNull, reason: path);
      }
    });

    test('stays on every public screen', () {
      for (final path in authPublicPaths) {
        expect(authRedirect(signedOut, Uri.parse(path)), isNull, reason: path);
      }
    });

    test('leaves the session screen for sign-in, keeping from', () {
      expect(
        authRedirect(
          const SessionState.signedOut(reason: SignOutReason.sessionExpired),
          Uri.parse('/session?from=%2Fmoney%2Fpayroll'),
        ),
        '/sign-in?from=%2Fmoney%2Fpayroll',
      );
    });

    test('sends an account screen to sign-in', () {
      expect(
        authRedirect(
          const SessionState.signedOut(reason: SignOutReason.passwordChanged),
          Uri.parse(AppRoutes.accountPassword),
        ),
        '/sign-in?from=%2Faccount%2Fpassword',
      );
    });
  });

  group('active', () {
    test('stays on a protected path', () {
      expect(authRedirect(active, Uri.parse('/money/bills')), isNull);
    });

    test('returns from sign-in to a safe from', () {
      expect(
        authRedirect(active, Uri.parse('/sign-in?from=%2Fclients%2Fc-1')),
        '/clients/c-1',
      );
    });

    test('goes home from sign-in without from', () {
      expect(authRedirect(active, Uri.parse('/sign-in')), AppRoutes.home);
    });

    test('ignores a hostile from', () {
      for (final from in [
        '//evil.example/x',
        'https://evil.example',
        r'/\evil.example',
        '/sign-in',
        AppRoutes.accountBusiness,
      ]) {
        final location = Uri(
          path: AppRoutes.signIn,
          queryParameters: {RouteQuery.from: from},
        );
        expect(authRedirect(active, location), AppRoutes.home, reason: from);
      }
    });

    test('leaves the session screen once restored', () {
      expect(
        authRedirect(active, Uri.parse('/session?from=%2Fmoney%2Fcashbook')),
        '/money/cashbook',
      );
    });
  });
}
