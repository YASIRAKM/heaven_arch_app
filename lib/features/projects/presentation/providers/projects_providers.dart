import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_access_repository_impl.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_attachments_repository_impl.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_workspace_repository_impl.dart';
import 'package:heavens_architecture/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_attachments_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/add_project_attachments.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/assign_project_member.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/create_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/export_project_statement.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_settlement_preview.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_business_members.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_client_options.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_assignments.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_attachments.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_bills.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_quotations.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_settlements.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_projects.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/unassign_project_member.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/update_project.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'projects_providers.g.dart';

// Composition root of the projects feature: data source → repositories →
// use cases. The only place that names concrete data classes.

@riverpod
ProjectsRemoteDataSource projectsRemoteDataSource(Ref ref) =>
    ProjectsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
ProjectsRepository projectsRepository(Ref ref) =>
    ProjectsRepositoryImpl(ref.watch(projectsRemoteDataSourceProvider));

@riverpod
ProjectWorkspaceRepository projectWorkspaceRepository(Ref ref) =>
    ProjectWorkspaceRepositoryImpl(ref.watch(projectsRemoteDataSourceProvider));

@riverpod
ProjectAttachmentsRepository projectAttachmentsRepository(Ref ref) =>
    ProjectAttachmentsRepositoryImpl(
      ref.watch(projectsRemoteDataSourceProvider),
    );

@riverpod
ListProjectAttachments listProjectAttachments(Ref ref) =>
    ListProjectAttachments(ref.watch(projectAttachmentsRepositoryProvider));

@riverpod
AddProjectAttachments addProjectAttachments(Ref ref) =>
    AddProjectAttachments(ref.watch(projectAttachmentsRepositoryProvider));

@riverpod
ExportProjectStatement exportProjectStatement(Ref ref) =>
    ExportProjectStatement(ref.watch(projectWorkspaceRepositoryProvider));

@riverpod
ProjectAccessRepository projectAccessRepository(Ref ref) =>
    ProjectAccessRepositoryImpl(ref.watch(projectsRemoteDataSourceProvider));

@riverpod
ListProjects listProjects(Ref ref) =>
    ListProjects(ref.watch(projectsRepositoryProvider));

@riverpod
GetProject getProject(Ref ref) =>
    GetProject(ref.watch(projectsRepositoryProvider));

@riverpod
CreateProject createProject(Ref ref) =>
    CreateProject(ref.watch(projectsRepositoryProvider));

@riverpod
UpdateProject updateProject(Ref ref) =>
    UpdateProject(ref.watch(projectsRepositoryProvider));

@riverpod
ReopenProject reopenProject(Ref ref) =>
    ReopenProject(ref.watch(projectsRepositoryProvider));

@riverpod
ListClientOptions listClientOptions(Ref ref) =>
    ListClientOptions(ref.watch(projectsRepositoryProvider));

@riverpod
GetProjectLedger getProjectLedger(Ref ref) =>
    GetProjectLedger(ref.watch(projectWorkspaceRepositoryProvider));

@riverpod
ListProjectQuotations listProjectQuotations(Ref ref) =>
    ListProjectQuotations(ref.watch(projectWorkspaceRepositoryProvider));

@riverpod
ListProjectBills listProjectBills(Ref ref) =>
    ListProjectBills(ref.watch(projectWorkspaceRepositoryProvider));

@riverpod
ListProjectSettlements listProjectSettlements(Ref ref) =>
    ListProjectSettlements(ref.watch(projectWorkspaceRepositoryProvider));

@riverpod
GetSettlementPreview getSettlementPreview(Ref ref) =>
    GetSettlementPreview(ref.watch(projectWorkspaceRepositoryProvider));

@riverpod
ListProjectAssignments listProjectAssignments(Ref ref) =>
    ListProjectAssignments(ref.watch(projectAccessRepositoryProvider));

@riverpod
AssignProjectMember assignProjectMember(Ref ref) =>
    AssignProjectMember(ref.watch(projectAccessRepositoryProvider));

@riverpod
UnassignProjectMember unassignProjectMember(Ref ref) =>
    UnassignProjectMember(ref.watch(projectAccessRepositoryProvider));

@riverpod
ListBusinessMembers listBusinessMembers(Ref ref) =>
    ListBusinessMembers(ref.watch(projectAccessRepositoryProvider));
