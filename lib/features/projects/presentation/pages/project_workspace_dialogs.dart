import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_mutations.dart';
import 'package:heavens_architecture/shared/projects/project_form.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

// The workspace's write dialogs. Each binds one write controller: the
// dialog shows its busy and failure state and closes only once the server
// confirms (`wiring.md`).

const _reasonField = TextAreaFieldSpec(
  key: 'reason',
  label: 'Reason',
  required: true,
  maxLength: 500,
  helperText: 'Recorded in the audit trail.',
);

const _memberFieldKey = 'userId';

/// Edit project. Returns the saved project, or null when cancelled.
Future<Project?> showEditProjectDialog(
  BuildContext context,
  WidgetRef ref,
  Project project,
) {
  ref.read(projectFormControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  return showRecordFormDialog<Project>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(projectFormControllerProvider, (previous, next) {
          final saved = confirmedValue(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(projectFormControllerProvider);
        return RecordFormDialog(
          title: 'Edit project',
          subtitle: '${project.name} · ${project.clientName}',
          fields: ProjectFormFields.forEdit(),
          initialValues: ProjectFormFields.initialForEdit(project),
          submitLabel: 'Save changes',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          onSubmit: (submission) => unawaited(
            ref
                .read(projectFormControllerProvider.notifier)
                .update(
                  projectId: project.id,
                  draft: ProjectFormFields.draftOf(submission.values),
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Reopen a closed project (Owner). Returns the reopened project.
Future<Project?> showReopenProjectDialog(
  BuildContext context,
  WidgetRef ref,
  Project project,
) {
  ref.read(reopenProjectControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  return showRecordFormDialog<Project>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(reopenProjectControllerProvider, (previous, next) {
          final saved = confirmedValue(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(reopenProjectControllerProvider);
        return RecordFormDialog(
          title: 'Reopen ${project.name}?',
          note:
              'Reopening lets the project take new postings again. The '
              'finalized settlement stays in its history.',
          fields: const [_reasonField],
          submitLabel: 'Reopen project',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          onSubmit: (submission) => unawaited(
            ref
                .read(reopenProjectControllerProvider.notifier)
                .reopen(
                  projectId: project.id,
                  reason: submission.values.get(_reasonField) ?? '',
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Assign a Site Supervisor or Viewer. [members] are the business members
/// not yet assigned. Returns the new assignment.
Future<ProjectAssignment?> showAssignMemberDialog(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required List<BusinessMember> members,
}) {
  ref.read(assignMemberControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final memberField = SelectFieldSpec<String>(
    key: _memberFieldKey,
    label: 'Member',
    required: true,
    fullWidth: true,
    helperText: 'Owners and administrators already see every project.',
    options: [
      for (final m in members)
        ModuleOption(value: m.userId, label: '${m.fullName} · ${m.role.label}'),
    ],
  );
  return showRecordFormDialog<ProjectAssignment>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(assignMemberControllerProvider, (previous, next) {
          final saved = confirmedValue(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(assignMemberControllerProvider);
        return RecordFormDialog(
          title: 'Assign member',
          subtitle: 'Give a site supervisor or viewer access to this project.',
          fields: [memberField],
          submitLabel: 'Assign',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          onSubmit: (submission) {
            final userId = submission.values.get(memberField);
            if (userId == null) return;
            unawaited(
              ref
                  .read(assignMemberControllerProvider.notifier)
                  .assign(projectId: projectId, userId: userId),
            );
          },
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Members who can be assigned: active Site Supervisors and Viewers who are
/// not assigned yet (the API answers `DUPLICATE_RECORD` for a repeat).
List<BusinessMember> assignableMembers(
  List<BusinessMember> members,
  Iterable<String> assignedIds,
) {
  final assigned = assignedIds.toSet();
  return [
    for (final m in members)
      if (m.isActive &&
          !assigned.contains(m.userId) &&
          (m.role == MemberRole.siteSupervisor || m.role == MemberRole.viewer))
        m,
  ];
}

/// Confirm and remove an assignment. Returns true once removed.
Future<bool?> showUnassignDialog(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required ProjectAssignment assignment,
}) {
  ref.read(unassignMemberControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  return showRecordFormDialog<bool>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(unassignMemberControllerProvider, (previous, next) {
          if (confirmedValue(previous, next) != null) {
            Navigator.of(dialogContext).pop(true);
          }
        });
        final state = ref.watch(unassignMemberControllerProvider);
        return ConfirmActionDialog(
          title: 'Remove ${assignment.fullName}?',
          message:
              'They will no longer see this project or its records. No '
              'history is changed.',
          summary: '${assignment.fullName} · ${assignment.role.label}',
          confirmLabel: 'Remove access',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          // The endpoint is not idempotent; the dialog's key is unused.
          onConfirm: (_) => unawaited(
            ref
                .read(unassignMemberControllerProvider.notifier)
                .unassign(projectId: projectId, userId: assignment.userId),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Sources that post a debit to a project ledger.
enum ProjectDebitKind { materialBill, siteExpense, payroll }

/// Chooser dialog shown when clicking "Add project debit" inside Workspace.
Future<ProjectDebitKind?> showAddProjectDebitDialog(
  BuildContext context, {
  required String projectName,
  required bool canManage,
}) => showDialog<ProjectDebitKind>(
  context: context,
  builder: (dialogContext) => Dialog(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 440),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        'Add project debit',
                        style: Theme.of(dialogContext).textTheme.titleMedium,
                      ),
                      Text(
                        'Choose how to record a debit for $projectName',
                        style: Theme.of(dialogContext).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Close',
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  icon: const Icon(LucideIcons.x, size: 18),
                ),
              ],
            ),
            const Divider(height: 12),
            ListTile(
              leading: const Icon(LucideIcons.receipt),
              title: const Text('Material bill'),
              subtitle: const Text(
                'Draft a vendor material bill linked to this project',
              ),
              trailing: const Icon(LucideIcons.chevronRight, size: 16),
              onTap: () => Navigator.of(
                dialogContext,
              ).pop(ProjectDebitKind.materialBill),
            ),
            if (canManage) ...[
              ListTile(
                leading: const Icon(LucideIcons.wrench),
                title: const Text('Site expense'),
                subtitle: const Text(
                  'Record and allocate a site expense directly to this project',
                ),
                trailing: const Icon(LucideIcons.chevronRight, size: 16),
                onTap: () => Navigator.of(
                  dialogContext,
                ).pop(ProjectDebitKind.siteExpense),
              ),
              ListTile(
                leading: const Icon(LucideIcons.users),
                title: const Text('Weekly payroll'),
                subtitle: const Text(
                  'Allocate labor wages from a weekly payroll run',
                ),
                trailing: const Icon(LucideIcons.chevronRight, size: 16),
                onTap: () =>
                    Navigator.of(dialogContext).pop(ProjectDebitKind.payroll),
              ),
            ],
          ],
        ),
      ),
    ),
  ),
);
