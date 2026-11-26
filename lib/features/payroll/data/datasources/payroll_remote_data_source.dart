import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_deduction_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_lookup_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_payment_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_request_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_detail_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_pdf_model.dart';

/// Calls the payroll endpoints and the lookups payroll forms need. Throws
/// `ServerException` / `NetworkException` (from [ApiClient]) or a
/// `ServerException` for a malformed body.
abstract interface class PayrollRemoteDataSource {
  Future<Paged<PayrollRunModel>> listRuns({
    required PageRequest page,
    DateTime? from,
    DateTime? to,
    String? status,
  });

  Future<PayrollRunDetailModel> getRun(String runId);

  Future<PayrollRunDetailModel> generate(
    GeneratePayrollRequestModel request, {
    required IdempotencyKey idempotencyKey,
  });

  Future<PayrollRunDetailModel> approve(
    String runId, {
    required IdempotencyKey idempotencyKey,
  });

  Future<PayrollPaymentModel> markPaid(
    String paymentId,
    MarkPaidRequestModel request, {
    required IdempotencyKey idempotencyKey,
  });

  Future<PayrollPaymentModel> cancelPayment(
    String paymentId,
    CancelPaymentRequestModel request,
  );

  /// `POST /exports` with `reportType: PayrollRun, format: Pdf`. The answer
  /// is a job with a signed link, so no byte response is needed.
  Future<PayrollRunPdfModel> exportRunPdf(
    String runId, {
    required IdempotencyKey idempotencyKey,
  });

  Future<Paged<PayrollDeductionModel>> listDeductions({
    required PageRequest page,
    String? employeeId,
    DateTime? from,
    DateTime? to,
  });

  Future<PayrollDeductionModel> createDeduction(
    PayrollDeductionRequestModel request,
  );

  Future<PayrollDeductionModel> updateDeduction(
    String deductionId,
    PayrollDeductionRequestModel request,
  );

  Future<void> deleteDeduction(String deductionId);

  Future<Paged<PayrollEmployeeOptionModel>> listActiveEmployees({
    required PageRequest page,
  });

  Future<List<PayrollCashAccountModel>> listCashAccounts();

  /// The raw `weekStartsOn` value of `GET /business`.
  Future<Object?> getWeekStartsOn();
}

final class PayrollRemoteDataSourceImpl implements PayrollRemoteDataSource {
  const PayrollRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static String _id(String id) => Uri.encodeComponent(id);

  @override
  Future<Paged<PayrollRunModel>> listRuns({
    required PageRequest page,
    DateTime? from,
    DateTime? to,
    String? status,
  }) async {
    final body = await _client.get<Object>(
      'payroll/weeks',
      queryParameters: buildQueryParameters(
        page: page,
        filters: {'from': from, 'to': to, 'status': status},
      ),
    );
    return unwrapPaged(body, PayrollRunModel.fromJson);
  }

  @override
  Future<PayrollRunDetailModel> getRun(String runId) async {
    final body = await _client.get<Object>('payroll/runs/${_id(runId)}');
    return unwrapObject(body, PayrollRunDetailModel.fromJson);
  }

  @override
  Future<PayrollRunDetailModel> generate(
    GeneratePayrollRequestModel request, {
    required IdempotencyKey idempotencyKey,
  }) async {
    final body = await _client.post<Object>(
      'payroll/weeks/generate',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    );
    return unwrapObject(body, PayrollRunDetailModel.fromJson);
  }

  @override
  Future<PayrollRunDetailModel> approve(
    String runId, {
    required IdempotencyKey idempotencyKey,
  }) async {
    final body = await _client.post<Object>(
      'payroll/runs/${_id(runId)}/approve',
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    );
    return unwrapObject(body, PayrollRunDetailModel.fromJson);
  }

  @override
  Future<PayrollPaymentModel> markPaid(
    String paymentId,
    MarkPaidRequestModel request, {
    required IdempotencyKey idempotencyKey,
  }) async {
    final body = await _client.post<Object>(
      'payroll/payments/${_id(paymentId)}/mark-paid',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    );
    return unwrapObject(body, PayrollPaymentModel.fromJson);
  }

  @override
  Future<PayrollPaymentModel> cancelPayment(
    String paymentId,
    CancelPaymentRequestModel request,
  ) async {
    final body = await _client.post<Object>(
      'payroll/payments/${_id(paymentId)}/cancel',
      data: request.toJson(),
    );
    return unwrapObject(body, PayrollPaymentModel.fromJson);
  }

  @override
  Future<PayrollRunPdfModel> exportRunPdf(
    String runId, {
    required IdempotencyKey idempotencyKey,
  }) async {
    final body = await _client.post<Object>(
      'exports',
      data: PayrollRunPdfModel.requestJson(runId),
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    );
    return unwrapObject(body, PayrollRunPdfModel.fromJson);
  }

  @override
  Future<Paged<PayrollDeductionModel>> listDeductions({
    required PageRequest page,
    String? employeeId,
    DateTime? from,
    DateTime? to,
  }) async {
    final body = await _client.get<Object>(
      'payroll/deductions',
      queryParameters: buildQueryParameters(
        page: page,
        filters: {'employeeId': employeeId, 'from': from, 'to': to},
      ),
    );
    return unwrapPaged(body, PayrollDeductionModel.fromJson);
  }

  @override
  Future<PayrollDeductionModel> createDeduction(
    PayrollDeductionRequestModel request,
  ) async {
    final body = await _client.post<Object>(
      'payroll/deductions',
      data: request.toJson(),
    );
    return unwrapObject(body, PayrollDeductionModel.fromJson);
  }

  @override
  Future<PayrollDeductionModel> updateDeduction(
    String deductionId,
    PayrollDeductionRequestModel request,
  ) async {
    final body = await _client.put<Object>(
      'payroll/deductions/${_id(deductionId)}',
      data: request.toJson(),
    );
    return unwrapObject(body, PayrollDeductionModel.fromJson);
  }

  @override
  Future<void> deleteDeduction(String deductionId) async {
    // 204 No Content: there is no envelope to unwrap.
    await _client.delete<Object>('payroll/deductions/${_id(deductionId)}');
  }

  @override
  Future<Paged<PayrollEmployeeOptionModel>> listActiveEmployees({
    required PageRequest page,
  }) async {
    final body = await _client.get<Object>(
      'employees',
      queryParameters: buildQueryParameters(
        page: page,
        filters: {'isActive': true},
      ),
    );
    return unwrapPaged(body, PayrollEmployeeOptionModel.fromJson);
  }

  @override
  Future<List<PayrollCashAccountModel>> listCashAccounts() async {
    final body = await _client.get<Object>('cash-accounts');
    return unwrapData(body, (data) {
      if (data is! List) {
        throw const ServerException('Unexpected response from the server.');
      }
      return [
        for (final item in data)
          if (item is Map<String, dynamic>)
            PayrollCashAccountModel.fromJson(item)
          else
            throw const ServerException('Unexpected response from the server.'),
      ];
    });
  }

  @override
  Future<Object?> getWeekStartsOn() async {
    final body = await _client.get<Object>('business');
    return unwrapObject(body, (json) => json['weekStartsOn']);
  }
}
