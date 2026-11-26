import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/data/models/report_lookup_option_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';

/// Reads the short lists report filters pick from. Throws `ServerException`
/// / `NetworkException`.
// ignore: one_member_abstracts, a seam so the lists can be mocked.
abstract interface class ReportLookupRemoteDataSource {
  /// One page of matches for [query], with the server's total match count.
  Future<Paged<ReportLookupOptionModel>> options(ReportLookupQuery query);
}

final class ReportLookupRemoteDataSourceImpl
    implements ReportLookupRemoteDataSource {
  const ReportLookupRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  /// Lists that hide archived records unless asked. Statements must reach
  /// archived records too (closeout, historical payables), and
  /// `VendorStatementAsync` / `ProjectStatementAsync` accept them.
  static const Set<ReportLookupKind> _archivable = {
    ReportLookupKind.client,
    ReportLookupKind.project,
    ReportLookupKind.vendor,
  };

  @override
  Future<Paged<ReportLookupOptionModel>> options(
    ReportLookupQuery query,
  ) async {
    final kind = query.kind;
    if (kind == ReportLookupKind.account) {
      // `GET /cash-accounts` is neither paged nor searchable; it is short.
      final items = unwrapData(
        await _client.get<Object?>('cash-accounts'),
        (data) => _list(kind, data),
      );
      return Paged(
        items: items,
        page: 1,
        pageSize: items.length,
        totalCount: items.length,
        totalPages: 1,
      );
    }
    final path = switch (kind) {
      ReportLookupKind.client => 'clients',
      ReportLookupKind.project => 'projects',
      ReportLookupKind.vendor => 'vendors',
      ReportLookupKind.employee => 'employees',
      ReportLookupKind.vehicle => 'vehicles',
      ReportLookupKind.account => 'cash-accounts',
    };
    return unwrapPaged(
      await _client.get<Object?>(
        path,
        queryParameters: buildQueryParameters(
          // The API's maximum page; `search` narrows on the server.
          page: PageRequest(
            pageSize: PageRequest.maxPageSize,
            search: query.search,
          ),
          filters: {
            if (kind == ReportLookupKind.project) 'clientId': query.clientId,
            if (_archivable.contains(kind)) 'includeArchived': true,
          },
        ),
      ),
      (json) => ReportLookupOptionModel.fromRecord(kind, json),
    );
  }

  static List<ReportLookupOptionModel> _list(
    ReportLookupKind kind,
    Object? data,
  ) {
    if (data is! List) {
      throw const ServerException('Unexpected response from the server.');
    }
    return [
      for (final item in data)
        if (item is Map<String, dynamic>)
          ReportLookupOptionModel.fromRecord(kind, item)
        else
          throw const ServerException('Unexpected response from the server.'),
    ];
  }
}
