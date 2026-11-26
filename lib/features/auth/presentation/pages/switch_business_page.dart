import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/presentation/models/auth_labels.dart';
import 'package:heavens_architecture/features/auth/presentation/models/business_option_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/account_page_frame.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/switch_business_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/switch_business_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// `/account/business`. The memberships come from the session's account
/// (`GET auth/me`). A successful switch reloads the session, which takes the
/// person home through the session screen.
class SwitchBusinessPage extends ConsumerWidget {
  const SwitchBusinessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final state = ref.watch(switchBusinessControllerProvider);
    final account = session is SessionActive ? session.account : null;
    final switchFailure = state.failure;
    return AccountPageFrame(
      title: 'Account',
      child: SwitchBusinessView(
        businesses: account == null ? const [] : _options(account),
        isLoading: session is SessionRestoring,
        loadErrorMessage: session is SessionRestoreFailed
            ? failureMessage(session.failure)
            : null,
        switchErrorMessage: switchFailure == null
            ? null
            : failureMessage(switchFailure),
        switchingId: state.switchingId,
        onSelect: (id) {
          if (id == account?.business.id) return;
          unawaited(
            ref.read(switchBusinessControllerProvider.notifier).select(id),
          );
        },
        onRetry: ref.read(sessionControllerProvider.notifier).restore,
      ),
    );
  }

  static List<BusinessOptionViewData> _options(Account account) => [
    for (final m in account.memberships)
      BusinessOptionViewData(
        id: m.businessId,
        name: m.businessName,
        roleLabel: AuthLabels.role(m.role),
        isCurrent: m.businessId == account.business.id,
      ),
  ];
}
