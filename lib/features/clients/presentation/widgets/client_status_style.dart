import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/project_display.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// The only client states the API has (`isArchived`). The prototype's
/// "On hold" has no server field and is not shown.
enum ClientStanding {
  active,
  archived
  ;

  static ClientStanding of(Client client) =>
      client.isArchived ? ClientStanding.archived : ClientStanding.active;

  String get label => switch (this) {
    ClientStanding.active => 'Active',
    ClientStanding.archived => 'Archived',
  };

  StatusTone get tone => switch (this) {
    ClientStanding.active => StatusTone.success,
    ClientStanding.archived => StatusTone.neutral,
  };
}

/// "Phone · email", or null when the client has neither.
String? clientContactLine(Client client) {
  final parts = [
    for (final value in [client.phone, client.email])
      if (value != null && value.trim().isNotEmpty) value.trim(),
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

/// "Category · place · area" for an owned-project row. Labels come from the
/// Projects module so both modules name a category the same way.
String ownedProjectSummary(Project project) {
  final where = project.place ?? project.siteAddress;
  return [
    project.categoryLabel,
    if (where != null && where.trim().isNotEmpty) where.trim(),
    '${project.totalSqft} sq ft',
  ].join(' · ');
}
