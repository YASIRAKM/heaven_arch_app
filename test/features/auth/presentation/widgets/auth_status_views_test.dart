import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/auth/presentation/models/account_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/business_option_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/account_menu.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/session_loading_view.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/switch_business_view.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/auth_fixtures.dart';

void _noop() {}

void main() {
  group('SwitchBusinessView', () {
    Widget view({
      List<BusinessOptionViewData> businesses = businessOptions,
      ValueChanged<String>? onSelect,
      VoidCallback? onRetry,
      bool isLoading = false,
      String? loadErrorMessage,
      String? switchErrorMessage,
      String? switchingId,
    }) => Scaffold(
      body: SwitchBusinessView(
        businesses: businesses,
        onSelect: onSelect ?? (_) {},
        onRetry: onRetry ?? _noop,
        isLoading: isLoading,
        loadErrorMessage: loadErrorMessage,
        switchErrorMessage: switchErrorMessage,
        switchingId: switchingId,
      ),
    );

    testLayoutMatrix('SwitchBusinessView data', view);
    testLayoutMatrix(
      'SwitchBusinessView loading',
      () => view(businesses: const [], isLoading: true),
    );
    testLayoutMatrix(
      'SwitchBusinessView error',
      () => view(businesses: const [], loadErrorMessage: longMessage),
    );
    testLayoutMatrix(
      'SwitchBusinessView empty',
      () => view(businesses: businessOptions.sublist(0, 1)),
    );
    testLayoutMatrix(
      'SwitchBusinessView switch failed',
      () => view(switchErrorMessage: longMessage),
    );

    testWidgets('loading state', (tester) async {
      await tester.pumpApp(view(businesses: const [], isLoading: true));
      expect(find.text('Loading your businesses'), findsOneWidget);
    });

    testWidgets('error state retries', (tester) async {
      var retries = 0;
      await tester.pumpApp(
        view(
          businesses: const [],
          loadErrorMessage: 'Offline',
          onRetry: () => retries++,
        ),
      );
      await tester.tap(find.text('Try again'));
      expect(retries, 1);
    });

    testWidgets('offers a sign-out on failure', (tester) async {
      var signOuts = 0;
      await tester.pumpApp(
        SessionLoadingView(
          errorTitle: 'Could not load your account',
          errorMessage: 'No active membership',
          onRetry: _noop,
          onSignOut: () => signOuts++,
        ),
      );
      expect(find.text('Could not load your account'), findsOneWidget);
      await tester.tap(find.text('Sign out'));
      expect(signOuts, 1);
    });

    testWidgets('shows no sign-out while loading', (tester) async {
      await tester.pumpApp(const SessionLoadingView(onSignOut: _noop));
      expect(find.text('Sign out'), findsNothing);
    });

    testWidgets('one business is the empty state', (tester) async {
      await tester.pumpApp(view(businesses: businessOptions.sublist(0, 1)));
      expect(find.text('No other businesses'), findsOneWidget);
    });

    testWidgets('marks the current business in text', (tester) async {
      await tester.pumpApp(view());
      expect(find.textContaining('Current'), findsOneWidget);
    });

    testWidgets('selecting passes the business id', (tester) async {
      String? selected;
      await tester.pumpApp(view(onSelect: (id) => selected = id));
      await tester.tap(find.text('Second Site Works'));
      expect(selected, businessOptions[1].id);
    });

    testWidgets('the current business cannot be selected', (tester) async {
      String? selected;
      await tester.pumpApp(view(onSelect: (id) => selected = id));
      await tester.tap(find.text('Heaven Architecture'));
      expect(selected, isNull);
    });

    testWidgets('nothing can be selected during a switch', (tester) async {
      String? selected;
      await tester.pumpApp(
        view(
          switchingId: businessOptions[1].id,
          onSelect: (id) => selected = id,
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.text('Second Site Works'));
      expect(selected, isNull);
    });

    testWidgets('a failed switch keeps the list', (tester) async {
      await tester.pumpApp(view(switchErrorMessage: 'Not a member'));
      expect(find.text('Not a member'), findsOneWidget);
      expect(find.text('Second Site Works'), findsOneWidget);
    });
  });

  group('SessionLoadingView', () {
    testLayoutMatrix('SessionLoadingView', SessionLoadingView.new);
    testLayoutMatrix(
      'SessionLoadingView error',
      () => const SessionLoadingView(
        errorTitle: longMessage,
        errorMessage: longMessage,
        onRetry: _noop,
        onSignOut: _noop,
      ),
    );

    testWidgets('announces progress', (tester) async {
      await tester.pumpApp(const SessionLoadingView());
      expect(find.text('Signing you in'), findsOneWidget);
    });

    testWidgets('offers a retry on failure', (tester) async {
      var retries = 0;
      await tester.pumpApp(
        SessionLoadingView(errorMessage: 'Offline', onRetry: () => retries++),
      );
      await tester.tap(find.text('Try again'));
      expect(retries, 1);
    });

    testWidgets('offers a sign-out on failure', (tester) async {
      var signOuts = 0;
      await tester.pumpApp(
        SessionLoadingView(
          errorTitle: 'Could not load your account',
          errorMessage: 'No active membership',
          onRetry: _noop,
          onSignOut: () => signOuts++,
        ),
      );
      expect(find.text('Could not load your account'), findsOneWidget);
      await tester.tap(find.text('Sign out'));
      expect(signOuts, 1);
    });

    testWidgets('shows no sign-out while loading', (tester) async {
      await tester.pumpApp(const SessionLoadingView(onSignOut: _noop));
      expect(find.text('Sign out'), findsNothing);
    });
  });

  group('AccountMenu', () {
    Widget menu({
      AccountViewData? account = ownerAccount,
      bool isLoading = false,
      String? errorMessage,
      bool isSigningOut = false,
      VoidCallback? onChangePassword,
      VoidCallback? onSwitchBusiness,
      VoidCallback? onSignOut,
      VoidCallback? onRetry,
    }) => Scaffold(
      body: AccountMenu(
        account: account,
        isLoading: isLoading,
        errorMessage: errorMessage,
        isSigningOut: isSigningOut,
        onChangePassword: onChangePassword ?? _noop,
        onSwitchBusiness: onSwitchBusiness ?? _noop,
        onSignOut: onSignOut ?? _noop,
        onRetry: onRetry ?? _noop,
      ),
    );

    testLayoutMatrix('AccountMenu data', menu);
    testLayoutMatrix(
      'AccountMenu loading',
      () => menu(account: null, isLoading: true),
    );
    testLayoutMatrix(
      'AccountMenu error',
      () => menu(account: null, errorMessage: longMessage),
    );

    testWidgets('shows who is signed in', (tester) async {
      await tester.pumpApp(menu());
      expect(find.text('Heaven Architecture Owner'), findsOneWidget);
      expect(find.text('owner@heavenarchitecture.local'), findsOneWidget);
      expect(find.text('Owner · Heaven Architecture'), findsOneWidget);
    });

    testWidgets('actions fire their callbacks', (tester) async {
      final calls = <String>[];
      await tester.pumpApp(
        menu(
          onChangePassword: () => calls.add('password'),
          onSwitchBusiness: () => calls.add('switch'),
          onSignOut: () => calls.add('out'),
        ),
      );
      await tester.tap(find.text('Change password'));
      await tester.tap(find.text('Switch business'));
      await tester.tap(find.text('Sign out'));
      expect(calls, ['password', 'switch', 'out']);
    });

    testWidgets('opens business settings and the audit log', (tester) async {
      final calls = <String>[];
      await tester.pumpApp(
        Scaffold(
          body: AccountMenu(
            account: const AccountViewData(
              fullName: 'Asha Menon',
              email: 'asha@example.com',
              roleLabel: 'Owner',
              businessName: 'B',
              hasOtherBusinesses: false,
              canViewAuditLog: true,
            ),
            onChangePassword: _noop,
            onSwitchBusiness: _noop,
            onSignOut: _noop,
            onRetry: _noop,
            onBusinessSettings: () => calls.add('settings'),
            onAuditLog: () => calls.add('audit'),
          ),
        ),
      );
      await tester.tap(find.text('Business settings'));
      await tester.tap(find.text('Audit log'));
      expect(calls, ['settings', 'audit']);
    });

    testWidgets('hides the audit log from roles that cannot read it', (
      tester,
    ) async {
      await tester.pumpApp(
        const Scaffold(
          body: AccountMenu(
            account: AccountViewData(
              fullName: 'Ravi Kumar',
              email: 'ravi@example.com',
              roleLabel: 'Site Supervisor',
              businessName: 'B',
              hasOtherBusinesses: false,
            ),
            onChangePassword: _noop,
            onSwitchBusiness: _noop,
            onSignOut: _noop,
            onRetry: _noop,
            onBusinessSettings: _noop,
            onAuditLog: _noop,
          ),
        ),
      );
      expect(find.text('Business settings'), findsOneWidget);
      expect(find.text('Audit log'), findsNothing);
    });

    testWidgets('hides Switch business with one business', (tester) async {
      await tester.pumpApp(menu(account: singleBusinessAccount));
      expect(find.text('Switch business'), findsNothing);
    });

    testWidgets('sign out survives a failed load', (tester) async {
      var signOuts = 0;
      var retries = 0;
      await tester.pumpApp(
        menu(
          account: null,
          errorMessage: 'Offline',
          onSignOut: () => signOuts++,
          onRetry: () => retries++,
        ),
      );
      await tester.tap(find.text('Try again'));
      await tester.tap(find.text('Sign out'));
      expect((retries, signOuts), (1, 1));
    });

    testWidgets('sign out is disabled while signing out', (tester) async {
      var signOuts = 0;
      await tester.pumpApp(
        menu(isSigningOut: true, onSignOut: () => signOuts++),
      );
      await tester.tap(find.text('Sign out'));
      expect(signOuts, 0);
    });
  });
}
