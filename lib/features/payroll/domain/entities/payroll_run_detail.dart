import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';

part 'payroll_run_detail.freezed.dart';

/// A run with its payment lines, ordered by employee name by the server.
@freezed
abstract class PayrollRunDetail with _$PayrollRunDetail {
  const factory PayrollRunDetail({
    required PayrollRun run,
    required List<PayrollPayment> payments,
  }) = _PayrollRunDetail;
}
