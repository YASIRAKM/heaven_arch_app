import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_payment_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_model.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';

part 'payroll_run_detail_model.freezed.dart';
part 'payroll_run_detail_model.g.dart';

/// Wire shape of `PayrollRunDetailDto`.
@freezed
abstract class PayrollRunDetailModel with _$PayrollRunDetailModel {
  const factory PayrollRunDetailModel({
    required PayrollRunModel run,
    required List<PayrollPaymentModel> payments,
  }) = _PayrollRunDetailModel;

  const PayrollRunDetailModel._();

  factory PayrollRunDetailModel.fromJson(Json json) =>
      _$PayrollRunDetailModelFromJson(json);

  PayrollRunDetail toEntity() => PayrollRunDetail(
    run: run.toEntity(),
    payments: List.unmodifiable(payments.map((p) => p.toEntity())),
  );
}
