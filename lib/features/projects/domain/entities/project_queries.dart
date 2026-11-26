import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'project_queries.freezed.dart';

/// `ProjectListQuery`: filters for `GET /projects`. Site Supervisors and
/// Viewers only ever get their assigned projects back.
@freezed
abstract class ProjectListQuery with _$ProjectListQuery {
  const factory ProjectListQuery({
    @Default(1) int page,
    @Default(PageRequest.defaultPageSize) int pageSize,
    String? search,
    ProjectStatus? status,
    String? clientId,
    String? place,
    @Default(false) bool includeArchived,
  }) = _ProjectListQuery;
}

/// The writable fields of a project (`ProjectRequest`).
///
/// Leave [totalSqftOverride] null to let the server use ground + first
/// floor. Only an Owner or Administrator may override it.
@freezed
abstract class ProjectDraft with _$ProjectDraft {
  const factory ProjectDraft({
    required String name,
    required ProjectCategory category,
    required ProjectStatus status,
    required Decimal groundFloorSqft,
    required Decimal firstFloorSqft,
    Decimal? totalSqftOverride,
    String? siteAddress,
    String? place,
    String? designerName,
    String? contractorName,
    DateTime? startDate,
    DateTime? endDate,
    String? notes,
  }) = _ProjectDraft;
}
