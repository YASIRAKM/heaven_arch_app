import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_labels.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/members_section.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/settings_section.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';

/// Business profile, payroll rules, document numbering and, for the Owner
/// and Administrators, the member list. Takes data and callbacks only.
class BusinessSettingsView extends StatelessWidget {
  const BusinessSettingsView({
    required this.settings,
    required this.members,
    required this.canEdit,
    required this.onEditSettings,
    required this.onAddMember,
    required this.onEditMember,
    required this.onRetrySettings,
    required this.onRetryMembers,
    super.key,
  });

  final AsyncValue<BusinessSettings> settings;

  /// Null when the role cannot read members, so the section is not shown.
  final AsyncValue<List<BusinessMember>>? members;
  final bool canEdit;
  final ValueChanged<BusinessSettings> onEditSettings;
  final VoidCallback onAddMember;
  final ValueChanged<BusinessMember> onEditMember;
  final VoidCallback onRetrySettings;
  final VoidCallback onRetryMembers;

  @override
  Widget build(BuildContext context) {
    final members = this.members;
    return AsyncValueView<BusinessSettings>(
      value: settings,
      onRetry: onRetrySettings,
      loadingMessage: 'Loading business settings',
      errorTitle: 'Could not load business settings',
      data: (context, s, status) {
        final children = <Widget>[
          PageHeader(
            eyebrow: 'Business',
            title: s.name,
            subtitle: canEdit
                ? 'Profile, payroll rules and document numbering.'
                : 'Profile, payroll rules and document numbering. Only the '
                      'Owner can change them.',
            actions: [
              if (canEdit)
                FilledButton.icon(
                  onPressed: () => onEditSettings(s),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit settings'),
                ),
            ],
          ),
          if (status.isRefreshing) const LinearProgressIndicator(),
          if (status.error != null)
            Callout(
              tone: CalloutTone.danger,
              message: asyncErrorMessage(status.error),
            ),
          SettingsSection(
            title: 'Profile',
            rows: [
              ('Address', s.address ?? 'Not set'),
              ('Phone', s.phone ?? 'Not set'),
              ('Email', s.email ?? 'Not set'),
              ('Currency', s.currency),
              ('Time zone', s.timeZoneId),
            ],
          ),
          SettingsSection(
            title: 'Payroll rules',
            rows: [
              ('Week starts on', s.weekStartsOn.label),
              ('Half day counts as', '${decimalText(s.halfDayUnits)} day'),
              ('Leave counts as', '${decimalText(s.leaveUnits)} day'),
              (
                'Days per month for daily wage',
                decimalText(s.monthlyToDailyDivisor),
              ),
            ],
            note: 'The server applies these when it generates payroll.',
          ),
          SettingsSection(
            title: 'Document numbering',
            rows: [
              (
                'Next quotation',
                '${s.quotationNumberPrefix} · sequence '
                    '${s.nextQuotationSequence}',
              ),
              (
                'Next settlement',
                '${s.settlementNumberPrefix} · sequence '
                    '${s.nextSettlementSequence}',
              ),
            ],
            note: 'Numbers are issued by the server and cannot be edited.',
          ),
          if (members != null)
            MembersSection(
              members: members,
              canEdit: canEdit,
              onAdd: onAddMember,
              onEdit: onEditMember,
              onRetry: onRetryMembers,
            ),
        ];
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 840),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: children.length,
              itemBuilder: (context, index) => children[index],
              separatorBuilder: (_, _) => const SizedBox(height: 16),
            ),
          ),
        );
      },
    );
  }
}
