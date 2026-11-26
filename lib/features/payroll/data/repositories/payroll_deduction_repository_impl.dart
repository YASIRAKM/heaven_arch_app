import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_request_models.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';

final class PayrollDeductionRepositoryImpl
    implements PayrollDeductionRepository {
  const PayrollDeductionRepositoryImpl(this._remote);

  final PayrollRemoteDataSource _remote;

  @override
  FutureEither<Paged<PayrollDeduction>> listDeductions(
    ListPayrollDeductionsParams params,
  ) => guard(() async {
    final page = await _remote.listDeductions(
      page: params.page,
      employeeId: params.employeeId,
      from: params.from,
      to: params.to,
    );
    return page.map((m) => m.toEntity());
  });

  @override
  FutureEither<PayrollDeduction> createDeduction(PayrollDeductionInput input) =>
      guard(() async {
        final created = await _remote.createDeduction(
          PayrollDeductionRequestModel.fromInput(input),
        );
        return created.toEntity();
      });

  @override
  FutureEither<PayrollDeduction> updateDeduction(
    UpdatePayrollDeductionParams params,
  ) => guard(() async {
    final updated = await _remote.updateDeduction(
      params.deductionId,
      PayrollDeductionRequestModel.fromInput(params.input),
    );
    return updated.toEntity();
  });

  @override
  FutureEither<Unit> deleteDeduction(String deductionId) => guard(() async {
    await _remote.deleteDeduction(deductionId);
    return unit;
  });
}
