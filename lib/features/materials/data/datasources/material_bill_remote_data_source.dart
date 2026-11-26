import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_request_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_return_request_model.dart';
import 'package:heavens_architecture/features/materials/data/models/materials_wire_enums.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';

/// HTTP calls for `/material-bills`. Throws `AppException`s.
abstract interface class MaterialBillRemoteDataSource {
  Future<Paged<MaterialBillModel>> getBills(MaterialBillQuery query);

  Future<MaterialBillModel> getBill(String billId);

  Future<MaterialBillModel> createBill(MaterialBillInput input);

  Future<MaterialBillModel> updateBill(String billId, MaterialBillInput input);

  Future<MaterialBillModel> reviewBill(String billId);

  Future<MaterialBillModel> postBill(
    String billId, {
    required Decimal confirmedNetAmount,
    IdempotencyKey? idempotencyKey,
  });

  Future<MaterialBillModel> voidBill(String billId, {required String reason});

  Future<MaterialBillModel> recordReturn(
    String billId,
    MaterialReturnInput input, {
    IdempotencyKey? idempotencyKey,
  });

  Future<MaterialBillModel> addAttachments(
    String billId,
    List<CaptureFile> files,
  );
}

final class MaterialBillRemoteDataSourceImpl
    implements MaterialBillRemoteDataSource {
  const MaterialBillRemoteDataSourceImpl(this._client);

  static const _base = 'material-bills';

  final ApiClient _client;

  @override
  Future<Paged<MaterialBillModel>> getBills(MaterialBillQuery query) async {
    final body = await _client.get<Object?>(
      _base,
      queryParameters: buildQueryParameters(
        page: PageRequest(
          page: query.page,
          pageSize: query.pageSize,
          search: query.search,
        ),
        filters: {
          'status': switch (query.status) {
            null => null,
            final status => MaterialsWireEnums.billStatusToWire(status),
          },
          'projectId': query.projectId,
          'vendorId': query.vendorId,
          'from': query.from,
          'to': query.to,
        },
      ),
    );
    return unwrapPaged(body, MaterialBillModel.fromJson);
  }

  @override
  Future<MaterialBillModel> getBill(String billId) async =>
      unwrapObject(await _client.get<Object?>(_path(billId)), _parse);

  @override
  Future<MaterialBillModel> createBill(MaterialBillInput input) async =>
      unwrapObject(
        await _client.post<Object?>(
          _base,
          data: MaterialBillRequestModel.fromInput(input).toJson(),
        ),
        _parse,
      );

  @override
  Future<MaterialBillModel> updateBill(
    String billId,
    MaterialBillInput input,
  ) async => unwrapObject(
    await _client.put<Object?>(
      _path(billId),
      data: MaterialBillRequestModel.fromInput(input).toJson(),
    ),
    _parse,
  );

  @override
  Future<MaterialBillModel> reviewBill(String billId) async => unwrapObject(
    await _client.post<Object?>('${_path(billId)}/review'),
    _parse,
  );

  @override
  Future<MaterialBillModel> postBill(
    String billId, {
    required Decimal confirmedNetAmount,
    IdempotencyKey? idempotencyKey,
  }) async => unwrapObject(
    await _client.post<Object?>(
      '${_path(billId)}/post',
      data: {'confirmedNetAmount': decimalToJson(confirmedNetAmount)},
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    ),
    _parse,
  );

  @override
  Future<MaterialBillModel> voidBill(
    String billId, {
    required String reason,
  }) async => unwrapObject(
    await _client.post<Object?>(
      '${_path(billId)}/void',
      data: {'reason': reason.trim()},
    ),
    _parse,
  );

  @override
  Future<MaterialBillModel> recordReturn(
    String billId,
    MaterialReturnInput input, {
    IdempotencyKey? idempotencyKey,
  }) async => unwrapObject(
    await _client.post<Object?>(
      '${_path(billId)}/returns',
      data: MaterialReturnRequestModel.fromInput(input).toJson(),
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    ),
    _parse,
  );

  @override
  Future<MaterialBillModel> addAttachments(
    String billId,
    List<CaptureFile> files,
  ) async => unwrapObject(
    await _client.postMultipart<Object?>(
      '${_path(billId)}/attachments',
      body: MultipartBody(
        files: [
          for (final file in files)
            UploadFile(
              fileName: file.fileName,
              bytes: file.bytes,
              contentType: file.contentType,
            ),
        ],
      ),
    ),
    _parse,
  );

  static String _path(String billId) => '$_base/$billId';

  static MaterialBillModel _parse(Map<String, dynamic> json) =>
      MaterialBillModel.fromJson(json);
}
