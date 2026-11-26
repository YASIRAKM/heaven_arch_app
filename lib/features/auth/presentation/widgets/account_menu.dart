import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/auth/presentation/models/account_view_data.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Account panel, to be mounted by the shell. Sign out stays available when
/// the account fails to load, so nobody is trapped in a broken session.
class AccountMenu extends StatelessWidget {
  const AccountMenu({
    required this.onChangePassword,
    required this.onSwitchBusiness,
    required this.onSignOut,
    required this.onRetry,
    this.onBusinessSettings,
    this.onAuditLog,
    this.account,
    this.isLoading = false,
    this.errorMessage,
    this.isSigningOut = false,
    super.key,
  });

  final AccountViewData? account;
  final VoidCallback onChangePassword;
  final VoidCallback onSwitchBusiness;
  final VoidCallback onSignOut;
  final VoidCallback onRetry;

  /// Opens business settings. Every member may read them (`GET /business`);
  /// only the Owner may change them, which the settings page decides.
  final VoidCallback? onBusinessSettings;

  /// Opens the audit log; shown only when the account may read it.
  final VoidCallback? onAuditLog;
  final bool isLoading;
  final String? errorMessage;
  final bool isSigningOut;

  @override
  Widget build(BuildContext context) {
    final account = this.account;
    final error = errorMessage;
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isLoading)
            const LoadingState(message: 'Loading your account')
          else if (error != null)
            ErrorState(message: error, onRetry: onRetry)
          else if (account != null) ...[
            _Identity(account: account),
            const Divider(),
            ListTile(
              leading: const Icon(LucideIcons.keyRound, size: 18),
              title: const Text('Change password'),
              onTap: onChangePassword,
            ),
            if (onBusinessSettings case final open?)
              ListTile(
                leading: const Icon(LucideIcons.settings, size: 18),
                title: const Text('Business settings'),
                onTap: open,
              ),
            if (account.canViewAuditLog)
              if (onAuditLog case final open?)
                ListTile(
                  leading: const Icon(LucideIcons.history, size: 18),
                  title: const Text('Audit log'),
                  onTap: open,
                ),
            if (account.hasOtherBusinesses)
              ListTile(
                leading: const Icon(LucideIcons.arrowLeftRight, size: 18),
                title: const Text('Switch business'),
                onTap: onSwitchBusiness,
              ),
          ],
          ListTile(
            leading: const Icon(LucideIcons.logOut, size: 18),
            title: const Text('Sign out'),
            enabled: !isSigningOut,
            onTap: onSignOut,
          ),
        ],
      ),
    );
  }
}

class _Identity extends StatelessWidget {
  const _Identity({required this.account});

  final AccountViewData account;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final small = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ExcludeSemantics(
            child: CircleAvatar(
              radius: 18,
              backgroundColor: scheme.primaryContainer,
              foregroundColor: scheme.onPrimaryContainer,
              child: Text(
                account.initials,
                style: context.textTheme.labelLarge,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(account.fullName, style: context.textTheme.titleSmall),
                Text(account.email, style: small),
                Text(
                  '${account.roleLabel} · ${account.businessName}',
                  style: small,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
