import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/data/models/asset_expense_model.dart';
import 'package:heavens_architecture/features/equipment/data/models/asset_expense_request_model.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_wire.dart';
import 'package:heavens_architecture/features/equipment/data/models/overhead_period_total_model.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';

/// Calls `/assets-and-expenses` and, for the overheads metric,
/// `/reports/dashboard`. Throws `ServerException` or `NetworkException`.
abstract interface class EquipmentRemoteDataSource {
  Future<Paged<AssetExpenseModel>> getAssetExpenses(
    AssetExpenseListQuery query,
  );

  Future<AssetExpenseModel> getAssetExpense(String expenseId);

  Future<AssetExpenseModel> createAssetExpense(CreateAssetExpenseParams params);

  Future<AssetExpenseModel> correctAssetExpense(
    CorrectAssetExpenseParams params,
  );

  Future<void> voidAssetExpense(VoidAssetExpenseParams params);

  /// `GET /reports/dashboard` with no range (server default: month to
  /// date). Owner and Administrator only.
  Future<OverheadPeriodTotal> getMonthToDateOverheads();
}

final class EquipmentRemoteDataSourceImpl implements EquipmentRemoteDataSource {
  const EquipmentRemoteDataSourceImpl(this._client);

  static const _path = 'assets-and-expenses';

  final ApiClient _client;

  String _record(String id) => '$_path/${Uri.encodeComponent(id)}';

  @override
  Future<Paged<AssetExpenseModel>> getAssetExpenses(
    AssetExpenseListQuery query,
  ) async {
    final kind = query.kind;
    final status = query.status;
    final body = await _client.get<Object>(
      _path,
      queryParameters: buildQueryParameters(
        page: query.page,
        filters: {
          'kind': kind == null ? null : EquipmentWire.enumToWire(kind),
          'status': status == null ? null : EquipmentWire.enumToWire(status),
          'category': query.category,
          'projectId': query.projectId,
          'from': query.from,
          'to': query.to,
        },
      ),
    );
    return unwrapPaged(body, AssetExpenseModel.fromJson);
  }

  @override
  Future<AssetExpenseModel> getAssetExpense(String expenseId) async {
    final body = await _client.get<Object>(_record(expenseId));
    return unwrapObject(body, AssetExpenseModel.fromJson);
  }

  @override
  Future<AssetExpenseModel> createAssetExpense(
    CreateAssetExpenseParams params,
  ) async {
    final body = await _client.post<Object>(
      _path,
      data: AssetExpenseRequestModel.toJson(params.draft),
      options: ApiRequestOptions(idempotencyKey: params.idempotencyKey),
    );
    return unwrapObject(body, AssetExpenseModel.fromJson);
  }

  @override
  Future<AssetExpenseModel> correctAssetExpense(
    CorrectAssetExpenseParams params,
  ) async {
    final body = await _client.put<Object>(
      _record(params.expenseId),
      data: AssetExpenseRequestModel.toJson(params.draft),
    );
    return unwrapObject(body, AssetExpenseModel.fromJson);
  }

  @override
  Future<void> voidAssetExpense(VoidAssetExpenseParams params) async {
    await _client.delete<Object>(
      _record(params.expenseId),
      queryParameters: buildQueryParameters(
        filters: {'reason': params.reason},
      ),
    );
  }

  @override
  Future<OverheadPeriodTotal> getMonthToDateOverheads() async {
    final body = await _client.get<Object>('reports/dashboard');
    return unwrapObject(body, OverheadPeriodTotalModel.fromJson);
  }
}
