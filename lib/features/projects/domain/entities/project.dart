import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'project.freezed.dart';

/// A client-owned project (`ProjectDto`). Areas are square feet with 2
/// decimals; [totalSqft] is ground + first floor unless an Owner or
/// Administrator overrode it ([totalSqftOverridden]).
@freezed
abstract class Project with _$Project {
  const factory Project({
    required String id,
    required String clientId,
    required String clientName,
    required String name,
    required ProjectCategory category,
    required Decimal groundFloorSqft,
    required Decimal firstFloorSqft,
    required Decimal totalSqft,
    required bool totalSqftOverridden,
    required ProjectStatus status,
    required bool isArchived,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? siteAddress,
    String? place,
    String? designerName,
    String? contractorName,
    DateTime? startDate,
    DateTime? endDate,
    String? notes,
    DateTime? closedAtUtc,
  }) = _Project;

  const Project._();

  /// Closed projects are read-only until an Owner reopens them.
  bool get isClosed => status == ProjectStatus.closed;
}
