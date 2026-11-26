import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';

/// Which profile actions are available, and why not when they are not.
///
/// Mirrors server rules only to choose what to show: writes need Owner or
/// Administrator, and an archived client cannot be edited or start projects
/// (`ClientService.UpdateAsync`, `ProjectService.CreateAsync`). The API still
/// decides.
@immutable
final class ClientProfileActions {
  const ClientProfileActions._({
    required this.editBlockedReason,
    required this.archiveBlockedReason,
    required this.addProjectBlockedReason,
  });

  factory ClientProfileActions.of(Client client, {required bool canManage}) {
    if (!canManage) {
      return const ClientProfileActions._(
        editBlockedReason: roleReason,
        archiveBlockedReason: roleReason,
        addProjectBlockedReason: roleReason,
      );
    }
    if (client.isArchived) {
      return const ClientProfileActions._(
        editBlockedReason: 'Archived clients cannot be edited',
        archiveBlockedReason: 'This client is already archived',
        addProjectBlockedReason: 'Only active clients can start projects',
      );
    }
    return const ClientProfileActions._(
      editBlockedReason: null,
      archiveBlockedReason: null,
      addProjectBlockedReason: null,
    );
  }

  static const roleReason = 'Only Owners and Administrators can manage clients';

  final String? editBlockedReason;
  final String? archiveBlockedReason;
  final String? addProjectBlockedReason;

  bool get canEdit => editBlockedReason == null;
  bool get canArchive => archiveBlockedReason == null;
  bool get canAddProject => addProjectBlockedReason == null;
}
