import 'package:freezed_annotation/freezed_annotation.dart';

/// A project and a business member, for assign and unassign.
@immutable
final class ProjectMemberParams {
  const ProjectMemberParams({required this.projectId, required this.userId});

  final String projectId;
  final String userId;

  @override
  bool operator ==(Object other) =>
      other is ProjectMemberParams &&
      other.projectId == projectId &&
      other.userId == userId;

  @override
  int get hashCode => Object.hash(projectId, userId);
}
