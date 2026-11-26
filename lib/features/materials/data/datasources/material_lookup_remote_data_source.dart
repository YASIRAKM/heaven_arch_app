import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/materials/data/models/project_option_model.dart';
import 'package:heavens_architecture/features/materials/data/models/vendor_option_model.dart';

/// Reads vendor and project choices for the bill form. Throws
/// `AppException`s.
abstract interface class MaterialLookupRemoteDataSource {
  Future<List<VendorOptionModel>> getVendors();

  Future<List<ProjectOptionModel>> getProjects();
}

final class MaterialLookupRemoteDataSourceImpl
    implements MaterialLookupRemoteDataSource {
  const MaterialLookupRemoteDataSourceImpl(this._client);

  static const _page = PageRequest(pageSize: PageRequest.maxPageSize);

  final ApiClient _client;

  @override
  Future<List<VendorOptionModel>> getVendors() async {
    final body = await _client.get<Object?>(
      'vendors',
      queryParameters: buildQueryParameters(page: _page),
    );
    return unwrapPaged(body, VendorOptionModel.fromJson).items;
  }

  @override
  Future<List<ProjectOptionModel>> getProjects() async {
    final body = await _client.get<Object?>(
      'projects',
      queryParameters: buildQueryParameters(page: _page),
    );
    return unwrapPaged(body, ProjectOptionModel.fromJson).items;
  }
}
