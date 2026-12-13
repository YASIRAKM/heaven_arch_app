import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/router/shell/all_features_dialog.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/dashboard/presentation/providers/dashboard_controller.dart';
import 'package:heavens_architecture/features/dashboard/presentation/widgets/dashboard_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// `/dashboard` — Home dashboard for mobile & web, combining live role-aware
/// KPIs with one-tap access to every permitted WorkLedger feature.
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  String _roleLabel(UserRole? role) => switch (role) {
    UserRole.owner => 'Owner',
    UserRole.administrator => 'Administrator',
    UserRole.siteSupervisor => 'Site supervisor',
    UserRole.viewer => 'Viewer',
    UserRole.unknown || null => 'Member',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentUserRoleProvider);
    final state = ref.watch(dashboardControllerProvider);
    final sections = AppNavigation.allSectionsFor(
      role,
      includeHome: false,
    );

    final quickGroups = [
      for (final section in sections)
        DashboardQuickGroup(
          title: section.heading,
          items: [
            for (final item in section.items)
              DashboardQuickItem(
                label: item.label,
                subtitle: item.description,
                path: item.path,
                icon: item.icon,
              ),
          ],
        ),
    ];

    String? visiblePath(AppModule module) =>
        module.isVisibleTo(role) ? module.basePath : null;

    return DashboardView(
      roleLabel: _roleLabel(role),
      snapshot: state.asData?.value,
      isLoading: state.isLoading,
      errorMessage: switch (state.error) {
        final Failure f => failureMessage(f),
        final e? => e.toString(),
        null => null,
      },
      quickGroups: quickGroups,
      onRefresh: () => ref.read(dashboardControllerProvider.notifier).refresh(),
      onNavigate: context.go,
      onOpenWorkspace: () => context.go(AppRoutes.projectsWorkspace),
      onOpenAllFeatures: () => showAllFeaturesDialog(context),
      onOpenProjectWorkspace: (id) => context.goNamed(
        AppRoutes.projectWorkspaceName,
        pathParameters: {RouteParams.projectId: id},
      ),
      materialsPath: visiblePath(AppModule.materials),
      billsPath: visiblePath(AppModule.bills),
      payrollPath: visiblePath(AppModule.payroll),
      reportsPath: visiblePath(AppModule.reports),
    );
  }
}
