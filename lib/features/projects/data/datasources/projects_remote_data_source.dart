import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/projects/data/models/project_access_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_detail_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_ledger_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_records_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_request_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_statement_export_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';

/// HTTP calls for the projects module. Throws `ServerException` or
/// `NetworkException` (through [ApiClient]); repositories map them.
abstract interface class ProjectsRemoteDataSource {
  Future<Paged<ProjectModel>> listProjects(ProjectListQuery query);

  Future<ProjectDetailModel> getProject(String projectId);

  Future<ProjectModel> createProject(
    String clientId,
    ProjectRequestModel request,
  );

  Future<ProjectModel> updateProject(
    String projectId,
    ProjectRequestModel request,
  );

  Future<ProjectModel> reopenProject(String projectId, String reason);

  Future<Paged<ClientOptionModel>> listClients({String? search});

  Future<ProjectLedgerModel> getLedger(
    String projectId, {
    DateTime? from,
    DateTime? to,
  });

  Future<List<ProjectQuotationModel>> listQuotations(String projectId);

  Future<Paged<ProjectBillModel>> listBills(
    String projectId, {
    required int page,
  });

  Future<List<ProjectSettlementModel>> listSettlements(String projectId);

  Future<ProjectSettlementModel> getSettlementPreview(String projectId);

  Future<List<ProjectAssignmentModel>> listAssignments(String projectId);

  Future<ProjectAssignmentModel> assign(String projectId, String userId);

  Future<void> unassign(String projectId, String userId);

  Future<List<BusinessMemberModel>> listMembers();

  Future<List<ProjectAttachmentModel>> listAttachments(String projectId);

  Future<List<ProjectAttachmentModel>> addAttachments(
    ProjectAttachmentUpload upload,
  );

  Future<ProjectStatementExportModel> exportStatement(
    ProjectStatementExportRequest request,
  );
}

final class ProjectsRemoteDataSourceImpl implements ProjectsRemoteDataSource {
  const ProjectsRemoteDataSourceImpl(this._client);

  /// The most clients the project form offers. A business with more clients
  /// narrows the list by search.
  static const clientLookupPageSize = 200;

  final ApiClient _client;

  static String _project(String id) => 'projects/${Uri.encodeComponent(id)}';

  @override
  Future<Paged<ProjectModel>> listProjects(ProjectListQuery query) async {
    final body = await _client.get<Object?>(
      'projects',
      queryParameters: buildQueryParameters(
        page: PageRequest(
          page: query.page,
          pageSize: query.pageSize,
          search: query.search,
        ),
        filters: {
          'clientId': query.clientId,
          'status': query.status == null ? null : enumToWire(query.status!),
          'place': query.place,
          if (query.includeArchived) 'includeArchived': true,
        },
      ),
    );
    return unwrapPaged(body, ProjectModel.fromJson);
  }

  @override
  Future<ProjectDetailModel> getProject(String projectId) async {
    final body = await _client.get<Object?>(_project(projectId));
    return unwrapObject(body, ProjectDetailModel.fromJson);
  }

  @override
  Future<ProjectModel> createProject(
    String clientId,
    ProjectRequestModel request,
  ) async {
    final body = await _client.post<Object?>(
      'clients/${Uri.encodeComponent(clientId)}/projects',
      data: request.toJson(),
    );
    return unwrapObject(body, ProjectModel.fromJson);
  }

  @override
  Future<ProjectModel> updateProject(
    String projectId,
    ProjectRequestModel request,
  ) async {
    final body = await _client.put<Object?>(
      _project(projectId),
      data: request.toJson(),
    );
    return unwrapObject(body, ProjectModel.fromJson);
  }

  @override
  Future<ProjectModel> reopenProject(String projectId, String reason) async {
    final body = await _client.post<Object?>(
      '${_project(projectId)}/reopen',
      data: {'reason': reason.trim()},
    );
    return unwrapObject(body, ProjectModel.fromJson);
  }

  @override
  Future<Paged<ClientOptionModel>> listClients({String? search}) async {
    final body = await _client.get<Object?>(
      'clients',
      queryParameters: buildQueryParameters(
        page: PageRequest(pageSize: clientLookupPageSize, search: search),
      ),
    );
    return unwrapPaged(body, ClientOptionModel.fromJson);
  }

  @override
  Future<ProjectLedgerModel> getLedger(
    String projectId, {
    DateTime? from,
    DateTime? to,
  }) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/ledger',
      queryParameters: {
        if (from != null) 'from': DateOnly.format(from),
        if (to != null) 'to': DateOnly.format(to),
      },
    );
    return unwrapObject(body, ProjectLedgerModel.fromJson);
  }

  @override
  Future<List<ProjectQuotationModel>> listQuotations(String projectId) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/quotations',
    );
    return unwrapList(body, ProjectQuotationModel.fromJson);
  }

  @override
  Future<Paged<ProjectBillModel>> listBills(
    String projectId, {
    required int page,
  }) async {
    final body = await _client.get<Object?>(
      'material-bills',
      queryParameters: buildQueryParameters(
        page: PageRequest(page: page),
        filters: {'projectId': projectId},
      ),
    );
    return unwrapPaged(body, ProjectBillModel.fromJson);
  }

  @override
  Future<List<ProjectSettlementModel>> listSettlements(
    String projectId,
  ) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/settlements',
    );
    return unwrapList(body, ProjectSettlementModel.fromJson);
  }

  @override
  Future<ProjectSettlementModel> getSettlementPreview(String projectId) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/settlement-preview',
    );
    return unwrapObject(body, ProjectSettlementModel.fromJson);
  }

  @override
  Future<List<ProjectAssignmentModel>> listAssignments(
    String projectId,
  ) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/assignments',
    );
    return unwrapList(body, ProjectAssignmentModel.fromJson);
  }

  @override
  Future<ProjectAssignmentModel> assign(String projectId, String userId) async {
    final body = await _client.post<Object?>(
      '${_project(projectId)}/assignments',
      data: {'userId': userId},
    );
    return unwrapObject(body, ProjectAssignmentModel.fromJson);
  }

  @override
  Future<void> unassign(String projectId, String userId) async {
    await _client.delete<Object?>(
      '${_project(projectId)}/assignments/${Uri.encodeComponent(userId)}',
    );
  }

  @override
  Future<List<BusinessMemberModel>> listMembers() async {
    final body = await _client.get<Object?>('business/members');
    return unwrapList(body, BusinessMemberModel.fromJson);
  }

  @override
  Future<List<ProjectAttachmentModel>> listAttachments(
    String projectId,
  ) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/attachments',
    );
    return unwrapList(body, ProjectAttachmentModel.fromJson);
  }

  /// `ProjectAttachmentForm`: repeated `files`, `type` in the API's enum
  /// spelling, and `title` only when given (blank lets the server use each
  /// file's name).
  @override
  Future<List<ProjectAttachmentModel>> addAttachments(
    ProjectAttachmentUpload upload,
  ) async {
    final title = upload.title?.trim();
    final body = await _client.postMultipart<Object?>(
      '${_project(upload.projectId)}/attachments',
      body: MultipartBody(
        fields: {
          'type': enumToWire(upload.type),
          if (title != null && title.isNotEmpty) 'title': title,
        },
        files: [
          for (final file in upload.files)
            UploadFile(
              fileName: file.fileName,
              bytes: file.bytes,
              contentType: file.contentType,
            ),
        ],
      ),
    );
    return unwrapList(body, ProjectAttachmentModel.fromJson);
  }

  @override
  Future<ProjectStatementExportModel> exportStatement(
    ProjectStatementExportRequest request,
  ) async {
    final body = await _client.post<Object?>(
      'exports',
      data: ProjectStatementExportModel.requestJson(request),
      options: ApiRequestOptions(idempotencyKey: request.idempotencyKey),
    );
    return unwrapObject(body, ProjectStatementExportModel.fromJson);
  }
}
