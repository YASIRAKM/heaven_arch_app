import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_labels.dart';
import 'package:heavens_architecture/features/business_settings/presentation/pages/business_settings_dialogs.dart';
import 'package:heavens_architecture/features/business_settings/presentation/providers/business_settings_controllers.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/business_settings_view.dart';

/// The business settings route. Any member can read the settings; the
/// member list is loaded only for the Owner and Administrators, and only the
/// Owner sees edit actions (the API enforces all of it).
class BusinessSettingsPage extends ConsumerWidget {
  const BusinessSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentUserRoleProvider);
    final canEdit = BusinessSettingsAccess.canEdit(role);
    final members = BusinessSettingsAccess.canReadMembers(role)
        ? ref.watch(businessMembersControllerProvider)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Business settings'),
        leading: BackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(AppRoutes.home),
        ),
      ),
      body: SafeArea(
        child: BusinessSettingsView(
          settings: ref.watch(businessSettingsControllerProvider),
          members: members,
          canEdit: canEdit,
          onEditSettings: (settings) =>
              showBusinessSettingsDialog(context, settings),
          onAddMember: () => showAddMemberDialog(context),
          onEditMember: (member) => showEditMemberDialog(context, member),
          onRetrySettings: () =>
              ref.invalidate(businessSettingsControllerProvider),
          onRetryMembers: () =>
              ref.invalidate(businessMembersControllerProvider),
        ),
      ),
    );
  }
}
