import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/app.dart';
import 'package:heavens_architecture/app/di/feature_bindings.dart';
import 'package:heavens_architecture/app/router/app_router.dart';
import 'package:heavens_architecture/app/router/not_found_page.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/router/shell/all_features_dialog.dart';
import 'package:heavens_architecture/app/router/shell/global_search_field.dart';
import 'package:heavens_architecture/app/router/shell/module_navigation.dart';
import 'package:heavens_architecture/app/theme/theme_mode_controller.dart';
import 'package:heavens_architecture/core/auth/persistent_token_store.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/advances/presentation/pages/advances_page.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_detail_page.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_page.dart';
import 'package:heavens_architecture/features/audit/presentation/pages/audit_log_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/account_menu_button.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/change_password_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/sign_in_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/switch_business_page.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bill_detail_page.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bills_page.dart';
import 'package:heavens_architecture/features/business_settings/presentation/pages/business_settings_page.dart';
import 'package:heavens_architecture/features/cashbook/presentation/pages/cashbook_page.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/client_profile_page.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/clients_page.dart';
import 'package:heavens_architecture/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/equipment_page.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/expense_detail_page.dart';
import 'package:heavens_architecture/features/files/presentation/pages/file_viewer_page.dart';
import 'package:heavens_architecture/features/fleet/presentation/pages/fleet_page.dart';
import 'package:heavens_architecture/features/fleet/presentation/pages/vehicle_detail_page.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_detail_page.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/materials_page.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_page.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_run_detail_page.dart';
import 'package:heavens_architecture/features/people/presentation/pages/employee_detail_page.dart';
import 'package:heavens_architecture/features/people/presentation/pages/people_page.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_page.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/projects_list_page.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotation_detail_page.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotations_list_page.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/reports_page.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_detail_page.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_page.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_detail_page.dart';
import 'package:heavens_architecture/features/vendors/presentation/pages/vendor_directory_page.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/auth_fakes.dart';

const _compact = Size(400, 800);
const _medium = Size(800, 900);
const _expanded = Size(1400, 900);

Future<ProviderContainer> _pumpApp(
  WidgetTester tester, {
  Size size = _expanded,
  // Most shell tests need every module visible. Pass `role: null` for the
  // no-session case, which hides role-gated modules.
  UserRole? role = UserRole.owner,
  String? location,
  SessionState? session,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer.test(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      ...featureBindings,
      // Real module pages now load data. Shell tests must not reach a
      // network, so every request fails the way an offline device does.
      apiClientProvider.overrideWithValue(const _OfflineApiClient()),
      // No platform secure storage in widget tests.
      tokenStoreProvider.overrideWithValue(
        PersistentTokenStore(
          InMemoryKeyValueStorage(),
          persistAccessToken: true,
        ),
      ),
      // Shell tests start signed in; the guard has its own tests.
      sessionControllerProvider.overrideWith(
        () => FakeSessionController(
          session ??
              SessionState.active(
                account: testAccount(role: role ?? UserRole.unknown),
              ),
        ),
      ),
    ],
  );
  if (role != null) {
    container.read(currentUserRoleProvider.notifier).update(role);
  }
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const App()),
  );
  await tester.pumpAndSettle();
  if (location != null) {
    container.read(appRouterProvider).go(location);
    await tester.pumpAndSettle();
  }
  return container;
}

/// The shell's global search box. Module pages have their own text fields.
final Finder _searchField = find.descendant(
  of: find.byType(GlobalSearchField),
  matching: find.byType(TextField),
);

String _path(ProviderContainer container) => container
    .read(appRouterProvider)
    .routerDelegate
    .currentConfiguration
    .uri
    .path;

/// Every path the 15 module route files must serve, with sample ids, and
/// the page each one must build. No placeholder page may remain.
const _modulePaths = <String, Type>{
  '/dashboard': DashboardPage,
  '/clients': ClientsPage,
  '/clients/c-1': ClientProfilePage,
  '/projects': ProjectsListPage,
  '/projects/p-1/workspace': ProjectWorkspacePage,
  '/projects/p-1/workspace/bills': ProjectWorkspacePage,
  '/operations/people': PeoplePage,
  '/operations/people/e-1': EmployeeDetailPage,
  '/operations/attendance': AttendancePage,
  '/operations/attendance/a-1': AttendanceDetailPage,
  '/operations/materials': MaterialsPage,
  '/operations/materials/cap-1': CaptureDetailPage,
  '/operations/fleet': FleetPage,
  '/operations/fleet/v-1': VehicleDetailPage,
  '/operations/equipment': EquipmentPage,
  '/operations/equipment/x-1': ExpenseDetailPage,
  '/money/quotations': QuotationsListPage,
  '/money/quotations/q-1': QuotationDetailPage,
  '/money/bills': BillsPage,
  '/money/bills/b-1': BillDetailPage,
  '/money/advances': AdvancesPage,
  '/money/vendors': VendorDirectoryPage,
  '/money/vendors/v-1': VendorDetailPage,
  '/money/payroll': PayrollPage,
  '/money/payroll/r-1': PayrollRunDetailPage,
  '/money/cashbook': CashbookPage,
  '/money/reports': ReportsPage,
  '/money/settlement': SettlementPage,
  '/money/settlement/s-1': SettlementDetailPage,
};

/// Fails every request like a device with no connection, which is the
/// documented [ApiClient] contract for transport errors.
final class _OfflineApiClient implements ApiClient {
  const _OfflineApiClient();

  static const _offline = NetworkException('No connection in shell tests.');

  @override
  Future<T?> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => Future.error(_offline);

  @override
  Future<T?> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => Future.error(_offline);

  @override
  Future<T?> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => Future.error(_offline);

  @override
  Future<T?> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => Future.error(_offline);

  @override
  Future<T?> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => Future.error(_offline);

  @override
  Future<T?> postMultipart<T>(
    String path, {
    required MultipartBody body,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
    UploadProgressCallback? onSendProgress,
  }) => Future.error(_offline);

  @override
  Future<DownloadedFile> getBytes(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => Future.error(_offline);
}

void main() {
  group('routing', () {
    testWidgets('opens on the dashboard home', (tester) async {
      final container = await _pumpApp(tester);
      expect(_path(container), AppRoutes.dashboard);
      expect(find.byType(DashboardPage), findsOneWidget);
    });

    for (final MapEntry(key: path, value: page) in _modulePaths.entries) {
      testWidgets('serves $path with its module page', (tester) async {
        final container = await _pumpApp(tester, location: path);
        expect(_path(container), path);
        expect(find.byType(page), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    for (final MapEntry(key: path, value: page) in const <String, Type>{
      '/account/settings': BusinessSettingsPage,
      '/account/audit': AuditLogPage,
      '/account/password': ChangePasswordPage,
      '/account/business': SwitchBusinessPage,
      '/files/f-1': FileViewerPage,
    }.entries) {
      testWidgets('serves top-level route $path with its page', (tester) async {
        final container = await _pumpApp(tester, location: path);
        expect(_path(container), path);
        expect(find.byType(page), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('passes the detail id through to the page', (tester) async {
      await _pumpApp(tester, location: '/money/bills/bill-42');
      final page = tester.widget<BillDetailPage>(find.byType(BillDetailPage));
      expect(page.billId, 'bill-42');
    });

    testWidgets('resolves legacy /projects/workspace to Projects', (
      tester,
    ) async {
      final container = await _pumpApp(
        tester,
        size: _compact,
        location: '/projects/workspace',
      );
      expect(_path(container), AppRoutes.projects);
      expect(find.byType(ProjectsListPage), findsOneWidget);
      expect(find.byType(ModuleNavStrip), findsNothing);
    });

    testWidgets('resolves the /money alias to Bills', (tester) async {
      final container = await _pumpApp(tester, location: '/money');
      expect(_path(container), AppRoutes.bills);
    });

    testWidgets('shows not found with a way back for unknown paths', (
      tester,
    ) async {
      final container = await _pumpApp(tester, location: '/nowhere');
      expect(find.byType(NotFoundPage), findsOneWidget);

      await tester.tap(find.text('Go to dashboard'));
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.dashboard);
    });

    testWidgets('redirects a viewer away from payroll', (tester) async {
      final container = await _pumpApp(
        tester,
        role: UserRole.viewer,
        location: AppRoutes.payroll,
      );
      expect(_path(container), AppRoutes.quotations);
    });

    testWidgets('hides role-gated modules when no session is known', (
      tester,
    ) async {
      final container = await _pumpApp(
        tester,
        role: null,
        location: AppRoutes.payroll,
      );
      expect(_path(container), AppRoutes.quotations);
      expect(find.widgetWithText(ListTile, 'Payroll'), findsNothing);
      expect(find.widgetWithText(ListTile, 'Cashbook'), findsNothing);
      expect(find.widgetWithText(ListTile, 'Settlement'), findsNothing);
    });

    testWidgets('leaves a hidden module when the role changes', (
      tester,
    ) async {
      final container = await _pumpApp(tester, location: AppRoutes.cashbook);
      container
          .read(currentUserRoleProvider.notifier)
          .update(UserRole.siteSupervisor);
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.quotations);
    });
  });

  group('session guard', () {
    testWidgets('sends a signed-out visitor to sign in, keeping the target', (
      tester,
    ) async {
      final container = await _pumpApp(
        tester,
        session: const SessionState.signedOut(),
        location: AppRoutes.cashbook,
      );
      expect(_path(container), AppRoutes.signIn);
      expect(find.byType(SignInPage), findsOneWidget);
      final uri = container
          .read(appRouterProvider)
          .routerDelegate
          .currentConfiguration
          .uri;
      expect(uri.queryParameters[RouteQuery.from], AppRoutes.cashbook);
    });

    testWidgets('returns to the target once the session is active', (
      tester,
    ) async {
      final container = await _pumpApp(
        tester,
        session: const SessionState.signedOut(),
        location: AppRoutes.cashbook,
      );
      container.read(sessionControllerProvider.notifier).state =
          SessionState.active(account: testAccount());
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.cashbook);
    });

    testWidgets('shows the account control in the top bar', (tester) async {
      await _pumpApp(tester);
      expect(find.byType(AccountMenuButton), findsOneWidget);
      await tester.tap(find.byTooltip('Account'));
      await tester.pumpAndSettle();
      expect(find.text('Sign out'), findsOneWidget);
      expect(find.text('asha@example.com'), findsOneWidget);
    });
  });

  group('responsive shell', () {
    testWidgets(
      'uses a bottom bar, Back button on modules, and All features FAB on compact screens',
      (
        tester,
      ) async {
        final container = await _pumpApp(
          tester,
          size: _compact,
          location: '/money/bills/b-1',
        );
        expect(find.byType(NavigationBar), findsOneWidget);
        expect(find.byType(NavigationRail), findsNothing);
        expect(find.byType(ModuleNavStrip), findsOneWidget);
        expect(find.byType(ModuleNavList), findsNothing);
        expect(find.byType(FloatingActionButton), findsOneWidget);
        expect(find.byType(BackButton), findsOneWidget);

        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(_path(container), AppRoutes.bills);

        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(_path(container), AppRoutes.dashboard);
        expect(find.byType(BackButton), findsNothing);

        await tester.tap(find.byTooltip('All features'));
        await tester.pumpAndSettle();
        expect(find.byType(AllFeaturesDialog), findsOneWidget);
        await tester.enterText(
          find.descendant(
            of: find.byType(AllFeaturesDialog),
            matching: find.byType(TextField),
          ),
          'Cashbook',
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(AllFeaturesDialog),
            matching: find.widgetWithText(InkWell, 'Cashbook'),
          ),
        );
        await tester.pumpAndSettle();
        expect(_path(container), AppRoutes.cashbook);
      },
    );

    testWidgets(
      'project workspace on compact mobile shows only AppBar BackButton and returns cleanly',
      (tester) async {
        final container = await _pumpApp(
          tester,
          size: _compact,
          location: '/projects/p-1/workspace',
        );
        expect(find.byType(BackButton), findsOneWidget);
        expect(find.widgetWithText(OutlinedButton, 'Projects'), findsNothing);

        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(_path(container), AppRoutes.projects);

        container
            .read(appRouterProvider)
            .go(
              '/projects/p-1/workspace?returnTo=%2Fclients%2Fc-1&returnLabel=Client',
            );
        await tester.pumpAndSettle();
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(_path(container), '/clients/c-1');
      },
    );

    testWidgets('uses a collapsed rail and module chips on medium screens', (
      tester,
    ) async {
      await _pumpApp(tester, size: _medium, location: AppRoutes.bills);
      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isFalse);
      expect(rail.labelType, NavigationRailLabelType.all);
      expect(find.byType(ModuleNavStrip), findsOneWidget);
    });

    testWidgets(
      'uses an extended rail with all visible module groups on expanded',
      (
        tester,
      ) async {
        await _pumpApp(tester, location: AppRoutes.bills);
        final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
        expect(rail.extended, isTrue);
        expect(find.byType(ModuleNavList), findsOneWidget);
        expect(find.text('MONEY MODULES'), findsOneWidget);
        expect(find.text('OPERATIONS MODULES'), findsOneWidget);
        expect(find.text('ADMINISTRATION'), findsOneWidget);
        expect(find.byType(ModuleNavStrip), findsNothing);
      },
    );

    testWidgets('keeps unified module directory visible even on Clients', (
      tester,
    ) async {
      final container = await _pumpApp(tester, location: AppRoutes.clients);
      expect(find.byType(ModuleNavList), findsOneWidget);
      final cashbookTile = find.widgetWithText(ListTile, 'Cashbook');
      await tester.ensureVisible(cashbookTile);
      await tester.pumpAndSettle();
      await tester.tap(cashbookTile);
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.cashbook);
    });

    testWidgets('shows the breadcrumb for the current module', (tester) async {
      await _pumpApp(tester, location: AppRoutes.payroll);
      expect(
        find.text('Money / Weekly payroll', findRichText: true),
        findsOneWidget,
      );
    });

    for (final size in const [
      Size(320, 640),
      _medium,
      Size(1280, 900),
      _expanded,
    ]) {
      for (final scale in const [1.0, 2.0]) {
        testWidgets('lays out at ${size.width.toInt()} wide, scale $scale', (
          tester,
        ) async {
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          await _pumpApp(tester, size: size, location: AppRoutes.bills);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('lays out at 1280 wide in dark mode', (tester) async {
      final container = await _pumpApp(
        tester,
        size: const Size(1280, 900),
        location: AppRoutes.bills,
      );
      await tester.tap(find.byTooltip('Switch to dark theme'));
      await tester.pumpAndSettle();

      expect(container.read(themeModeControllerProvider), ThemeMode.dark);
      expect(tester.takeException(), isNull);
    });
  });

  group('navigation', () {
    testWidgets('a destination opens its first module', (tester) async {
      final container = await _pumpApp(tester, size: _compact);
      await tester.tap(find.text('Operations'));
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.people);
    });

    testWidgets('a destination skips modules the role cannot see', (
      tester,
    ) async {
      final container = await _pumpApp(
        tester,
        size: _compact,
        role: UserRole.viewer,
      );
      await tester.tap(find.text('Operations'));
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.materials);
      expect(find.text('People & crew'), findsNothing);
    });

    testWidgets('a module chip navigates within the destination', (
      tester,
    ) async {
      final container = await _pumpApp(
        tester,
        size: _compact,
        location: AppRoutes.bills,
      );
      final chip = find.widgetWithText(ChoiceChip, 'Vendors');
      await tester.ensureVisible(chip);
      await tester.pumpAndSettle();
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.vendors);
    });

    testWidgets('a module in the rail list navigates', (tester) async {
      final container = await _pumpApp(tester, location: AppRoutes.bills);
      final tile = find.widgetWithText(ListTile, 'Cashbook');
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.cashbook);
    });

    testWidgets('marks the current module selected', (tester) async {
      await _pumpApp(tester, location: '/money/vendors/v-9');
      final tile = tester.widget<ListTile>(
        find.widgetWithText(ListTile, 'Vendors'),
      );
      expect(tile.selected, isTrue);
    });
  });

  group('top bar', () {
    testWidgets('typing in search updates the shared query', (tester) async {
      final container = await _pumpApp(tester);
      await tester.enterText(_searchField, 'cement');
      expect(container.read(globalSearchControllerProvider), 'cement');

      await tester.pump();
      await tester.tap(find.byTooltip('Clear search'));
      expect(container.read(globalSearchControllerProvider), '');
    });

    testWidgets('Ctrl+K focuses search', (tester) async {
      await _pumpApp(tester);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();

      expect(
        tester.widget<TextField>(_searchField).focusNode!.hasFocus,
        isTrue,
      );
    });

    testWidgets('Meta+K focuses search', (tester) async {
      await _pumpApp(tester);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
      await tester.pumpAndSettle();

      expect(
        tester.widget<TextField>(_searchField).focusNode!.hasFocus,
        isTrue,
      );
    });

    testWidgets('compact search opens behind a button', (tester) async {
      await _pumpApp(tester, size: _compact);
      expect(_searchField, findsNothing);

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      expect(_searchField, findsOneWidget);
    });

    testWidgets('the theme toggle switches to dark and back', (tester) async {
      final container = await _pumpApp(tester);
      await tester.tap(find.byTooltip('Switch to dark theme'));
      await tester.pumpAndSettle();
      expect(container.read(themeModeControllerProvider), ThemeMode.dark);

      await tester.tap(find.byTooltip('Switch to light theme'));
      await tester.pumpAndSettle();
      expect(container.read(themeModeControllerProvider), ThemeMode.light);
    });

    testWidgets('Ctrl+J opens All features dialog and navigates', (
      tester,
    ) async {
      final container = await _pumpApp(tester);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();

      expect(find.byType(AllFeaturesDialog), findsOneWidget);
      await tester.enterText(
        find.descendant(
          of: find.byType(AllFeaturesDialog),
          matching: find.byType(TextField),
        ),
        'Vendors',
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AllFeaturesDialog),
          matching: find.widgetWithText(InkWell, 'Vendors'),
        ),
      );
      await tester.pumpAndSettle();
      expect(_path(container), AppRoutes.vendors);
    });
  });

  test('every module route path is under one of the destinations', () {
    expect(_modulePaths, hasLength(29));
    for (final path in _modulePaths.keys) {
      expect(
        ['/dashboard', '/clients', '/projects', '/operations/', '/money/'].any(
          path.startsWith,
        ),
        isTrue,
        reason: path,
      );
    }
    expect(GoRouter, isNotNull);
  });
}
