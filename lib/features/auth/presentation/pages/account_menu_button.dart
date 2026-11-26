import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/presentation/models/account_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/account_menu.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The shell's account control: the member's initials, opening the
/// account menu (change password, business settings, audit log for Owner
/// and Administrator, switch business, sign out).
class AccountMenuButton extends ConsumerWidget {
  const AccountMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(
      sessionControllerProvider.select(
        (s) => s is SessionActive ? s.account : null,
      ),
    );
    final initials = account == null ? null : accountViewData(account).initials;
    return IconButton(
      tooltip: 'Account',
      onPressed: () => showDialog<void>(
        context: context,
        builder: (_) => const _AccountMenuDialog(),
      ),
      icon: CircleAvatar(
        radius: 14,
        backgroundColor: context.colorScheme.primaryContainer,
        foregroundColor: context.colorScheme.onPrimaryContainer,
        child: initials == null
            ? const Icon(LucideIcons.user, size: 16)
            : Text(initials, style: context.textTheme.labelSmall),
      ),
    );
  }
}

/// View data for the account menu, from the session's account.
AccountViewData accountViewData(Account account) => AccountViewData(
  fullName: account.fullName,
  email: account.email,
  roleLabel: AuthLabels.role(account.role),
  businessName: account.business.name,
  hasOtherBusinesses: account.memberships.length > 1,
  canViewAuditLog:
      account.role == UserRole.owner || account.role == UserRole.administrator,
);

class _AccountMenuDialog extends ConsumerWidget {
  const _AccountMenuDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final controller = ref.read(sessionControllerProvider.notifier);
    void goTo(String name) {
      Navigator.of(context).pop();
      context.goNamed(name);
    }

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: AccountMenu(
          account: session is SessionActive
              ? accountViewData(session.account)
              : null,
          isLoading: session is SessionRestoring,
          errorMessage: session is SessionRestoreFailed
              ? failureMessage(session.failure)
              : null,
          isSigningOut: session is SessionActive && session.isSigningOut,
          onChangePassword: () => goTo(AppRoutes.accountPasswordName),
          onSwitchBusiness: () => goTo(AppRoutes.accountBusinessName),
          onBusinessSettings: () => goTo(AppRoutes.businessSettingsName),
          onAuditLog: () => goTo(AppRoutes.auditLogName),
          onRetry: controller.restore,
          onSignOut: () async {
            await controller.signOut();
            if (context.mounted) Navigator.of(context).pop();
          },
        ),
      ),
    );
  }
}
