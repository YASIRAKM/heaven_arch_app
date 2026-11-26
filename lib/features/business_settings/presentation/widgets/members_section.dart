import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Members and their roles. Edit actions appear only when [canEdit].
class MembersSection extends StatelessWidget {
  const MembersSection({
    required this.members,
    required this.canEdit,
    required this.onAdd,
    required this.onEdit,
    required this.onRetry,
    super.key,
  });

  final AsyncValue<List<BusinessMember>> members;
  final bool canEdit;
  final VoidCallback onAdd;
  final ValueChanged<BusinessMember> onEdit;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final value = members;
    final Widget body;
    if (value.hasValue) {
      final list = value.requireValue;
      body = list.isEmpty
          ? const Text('No members yet.')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (value.isLoading) const LinearProgressIndicator(),
                for (final member in list)
                  _MemberTile(
                    key: ValueKey(member.userId),
                    member: member,
                    onEdit: canEdit ? () => onEdit(member) : null,
                  ),
              ],
            );
    } else if (value.hasError) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Callout(
            tone: CalloutTone.danger,
            message: asyncErrorMessage(value.error),
          ),
          if (isRetryable(value.error))
            OutlinedButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      );
    } else {
      body = const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'Members and roles',
                    style: context.textTheme.titleMedium,
                  ),
                ),
                if (canEdit)
                  FilledButton.icon(
                    onPressed: onAdd,
                    icon: const Icon(Icons.person_add_alt_1_outlined, size: 18),
                    label: const Text('Add member'),
                  ),
              ],
            ),
            body,
          ],
        ),
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member, required this.onEdit, super.key});

  final BusinessMember member;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final (statusLabel, tone) = memberStatus(isActive: member.isActive);
    final lastLogin = member.lastLoginAtUtc;
    final onEdit = this.onEdit;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        member.fullName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        [
          member.email,
          member.role.label,
          if (lastLogin == null)
            'Never signed in'
          else
            'Last sign-in ${formatDateTime(lastLogin)}',
        ].join(' · '),
      ),
      trailing: Wrap(
        spacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusBadge(label: statusLabel, tone: tone),
          if (onEdit != null)
            IconButton(
              onPressed: onEdit,
              tooltip: 'Edit ${member.fullName}',
              icon: const Icon(Icons.edit_outlined),
            ),
        ],
      ),
    );
  }
}
