import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_bill_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';

final class MaterialBillRepositoryImpl implements MaterialBillRepository {
  const MaterialBillRepositoryImpl(this._remote);

  final MaterialBillRemoteDataSource _remote;

  @override
  FutureEither<Paged<MaterialBill>> getBills(MaterialBillQuery query) => guard(
    () async => (await _remote.getBills(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<MaterialBill> getBill(String billId) =>
      guard(() async => (await _remote.getBill(billId)).toEntity());

  @override
  FutureEither<MaterialBill> createBill(MaterialBillInput input) =>
      guard(() async => (await _remote.createBill(input)).toEntity());

  @override
  FutureEither<MaterialBill> updateBill(
    String billId,
    MaterialBillInput input,
  ) => guard(() async => (await _remote.updateBill(billId, input)).toEntity());

  @override
  FutureEither<MaterialBill> reviewBill(String billId) =>
      guard(() async => (await _remote.reviewBill(billId)).toEntity());

  @override
  FutureEither<MaterialBill> postBill(
    String billId, {
    required Decimal confirmedNetAmount,
    IdempotencyKey? idempotencyKey,
  }) => guard(
    () async => (await _remote.postBill(
      billId,
      confirmedNetAmount: confirmedNetAmount,
      idempotencyKey: idempotencyKey,
    )).toEntity(),
  );

  @override
  FutureEither<MaterialBill> voidBill(
    String billId, {
    required String reason,
  }) => guard(
    () async => (await _remote.voidBill(billId, reason: reason)).toEntity(),
  );

  @override
  FutureEither<MaterialBill> recordReturn(
    String billId,
    MaterialReturnInput input, {
    IdempotencyKey? idempotencyKey,
  }) => guard(
    () async => (await _remote.recordReturn(
      billId,
      input,
      idempotencyKey: idempotencyKey,
    )).toEntity(),
  );

  @override
  FutureEither<MaterialBill> addAttachments(
    String billId,
    List<CaptureFile> files,
  ) => guard(
    () async => (await _remote.addAttachments(billId, files)).toEntity(),
  );
}
