import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/features/auth/presentation/models/business_option_view_data.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Shown inside the app shell, so it has no scaffold of its own.
class SwitchBusinessView extends StatelessWidget {
  const SwitchBusinessView({
    required this.businesses,
    required this.onSelect,
    required this.onRetry,
    this.isLoading = false,
    this.loadErrorMessage,
    this.switchErrorMessage,
    this.switchingId,
    super.key,
  });

  final List<BusinessOptionViewData> businesses;
  final ValueChanged<String> onSelect;
  final VoidCallback onRetry;
  final bool isLoading;
  final String? loadErrorMessage;

  /// A failed switch. The list stays on screen so the person can try again.
  final String? switchErrorMessage;

  /// The business being switched to, while the request is in flight.
  final String? switchingId;

  @override
  Widget build(BuildContext context) {
    final loadError = loadErrorMessage;
    final switchError = switchErrorMessage;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(AppLayout.gutterCompact),
          sliver: SliverList.list(
            children: [
              const PageHeader(
                title: 'Switch business',
                subtitle: 'Choose which business to work in.',
              ),
              if (switchError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Callout(
                    message: switchError,
                    tone: CalloutTone.danger,
                  ),
                ),
            ],
          ),
        ),
        if (isLoading)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: LoadingState(message: 'Loading your businesses'),
          )
        else if (loadError != null)
          SliverFillRemaining(
            hasScrollBody: false,
            child: ErrorState(message: loadError, onRetry: onRetry),
          )
        else if (businesses.length <= 1)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              title: 'No other businesses',
              message:
                  'You belong to one business. Ask an owner to add you to '
                  'another.',
              icon: LucideIcons.building2,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppLayout.gutterCompact,
            ),
            sliver: SliverList.separated(
              itemCount: businesses.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final business = businesses[index];
                return _BusinessTile(
                  key: ValueKey(business.id),
                  business: business,
                  isSwitching: switchingId == business.id,
                  enabled: switchingId == null && !business.isCurrent,
                  onTap: () => onSelect(business.id),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _BusinessTile extends StatelessWidget {
  const _BusinessTile({
    required this.business,
    required this.isSwitching,
    required this.enabled,
    required this.onTap,
    super.key,
  });

  final BusinessOptionViewData business;
  final bool isSwitching;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        title: Text(business.name),
        subtitle: Text(business.roleLabel),
        enabled: enabled || business.isCurrent,
        onTap: enabled ? onTap : null,
        trailing: isSwitching
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : business.isCurrent
            ? const StatusBadge(label: 'Current', tone: StatusTone.neutral)
            : null,
      ),
    );
  }
}
