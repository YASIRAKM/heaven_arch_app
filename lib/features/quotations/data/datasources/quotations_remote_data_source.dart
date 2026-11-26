import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_project_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_request_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_summary_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_template_model.dart';

/// HTTP calls of the Quotations API. Throws `ServerException` or
/// `NetworkException` (from `ApiClient`), and `ServerException` for a body
/// that does not match the envelope.
abstract interface class QuotationsRemoteDataSource {
  Future<List<QuotationSummaryModel>> getProjectQuotations(String projectId);

  Future<QuotationModel> getQuotation(String quotationId);

  Future<List<QuotationTemplateModel>> getTemplates();

  Future<Paged<QuotationProjectModel>> searchProjects(PageRequest page);

  /// `GET /projects/{projectId}`: reads `data.project` of the
  /// `ProjectDetailDto`, for the project's status.
  Future<QuotationProjectModel> getProject(String projectId);

  Future<QuotationModel> createQuotation(
    String projectId,
    QuotationRequestModel request,
  );

  Future<QuotationModel> updateQuotation(
    String quotationId,
    QuotationRequestModel request,
  );

  Future<QuotationModel> submitQuotation(String quotationId);

  Future<QuotationModel> approveQuotation(
    String quotationId, {
    required IdempotencyKey idempotencyKey,
    String? notes,
  });

  Future<QuotationModel> rejectQuotation(String quotationId, String reason);

  Future<QuotationModel> reviseQuotation(String quotationId);
}

final class QuotationsRemoteDataSourceImpl
    implements QuotationsRemoteDataSource {
  const QuotationsRemoteDataSourceImpl(this._api);

  final ApiClient _api;

  static String _projectQuotations(String projectId) =>
      'projects/${Uri.encodeComponent(projectId)}/quotations';

  static String _quotation(String quotationId) =>
      'quotations/${Uri.encodeComponent(quotationId)}';

  @override
  Future<List<QuotationSummaryModel>> getProjectQuotations(
    String projectId,
  ) async {
    final body = await _api.get<Object?>(_projectQuotations(projectId));
    return _unwrapList(body, QuotationSummaryModel.fromJson);
  }

  @override
  Future<QuotationModel> getQuotation(String quotationId) async {
    final body = await _api.get<Object?>(_quotation(quotationId));
    return unwrapObject(body, QuotationModel.fromJson);
  }

  @override
  Future<List<QuotationTemplateModel>> getTemplates() async {
    final body = await _api.get<Object?>('quotation-templates');
    return _unwrapList(body, QuotationTemplateModel.fromJson);
  }

  @override
  Future<Paged<QuotationProjectModel>> searchProjects(PageRequest page) async {
    final body = await _api.get<Object?>(
      'projects',
      queryParameters: buildQueryParameters(page: page),
    );
    return unwrapPaged(body, QuotationProjectModel.fromJson);
  }

  @override
  Future<QuotationProjectModel> getProject(String projectId) async {
    final body = await _api.get<Object?>(
      'projects/${Uri.encodeComponent(projectId)}',
    );
    return unwrapObject(body, (json) {
      final project = json['project'];
      if (project is! Map<String, dynamic>) {
        throw const ServerException('Unexpected response from the server.');
      }
      return QuotationProjectModel.fromJson(project);
    });
  }

  @override
  Future<QuotationModel> createQuotation(
    String projectId,
    QuotationRequestModel request,
  ) async {
    final body = await _api.post<Object?>(
      _projectQuotations(projectId),
      data: request.toJson(),
    );
    return unwrapObject(body, QuotationModel.fromJson);
  }

  @override
  Future<QuotationModel> updateQuotation(
    String quotationId,
    QuotationRequestModel request,
  ) async {
    final body = await _api.put<Object?>(
      _quotation(quotationId),
      data: request.toJson(),
    );
    return unwrapObject(body, QuotationModel.fromJson);
  }

  @override
  Future<QuotationModel> submitQuotation(String quotationId) async {
    final body = await _api.post<Object?>('${_quotation(quotationId)}/submit');
    return unwrapObject(body, QuotationModel.fromJson);
  }

  @override
  Future<QuotationModel> approveQuotation(
    String quotationId, {
    required IdempotencyKey idempotencyKey,
    String? notes,
  }) async {
    final trimmed = notes?.trim();
    final body = await _api.post<Object?>(
      '${_quotation(quotationId)}/approve',
      // Always an object, so a retry with the same key sends the same body.
      data: <String, dynamic>{
        'notes': trimmed == null || trimmed.isEmpty ? null : trimmed,
      },
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    );
    return unwrapObject(body, QuotationModel.fromJson);
  }

  @override
  Future<QuotationModel> rejectQuotation(
    String quotationId,
    String reason,
  ) async {
    final body = await _api.post<Object?>(
      '${_quotation(quotationId)}/reject',
      data: <String, dynamic>{'reason': reason.trim()},
    );
    return unwrapObject(body, QuotationModel.fromJson);
  }

  @override
  Future<QuotationModel> reviseQuotation(String quotationId) async {
    final body = await _api.post<Object?>('${_quotation(quotationId)}/revise');
    return unwrapObject(body, QuotationModel.fromJson);
  }

  /// Unwraps an unpaged list: `{ data: [ {...}, ... ], meta: {} }`.
  static List<T> _unwrapList<T>(Object? body, T Function(Json json) parse) =>
      unwrapData(body, (data) {
        if (data is! List) {
          throw const ServerException('Unexpected response from the server.');
        }
        return [
          for (final item in data)
            if (item is Map<String, dynamic>)
              parse(item)
            else
              throw const ServerException(
                'Unexpected response from the server.',
              ),
        ];
      });
}
