import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/network/api_headers.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';

/// Per-request options for `ApiClient`, independent of the HTTP library.
@immutable
final class ApiRequestOptions {
  const ApiRequestOptions({this.headers = const {}, this.idempotencyKey});

  /// Extra request headers.
  final Map<String, String> headers;

  /// Sent as `Idempotency-Key`; overrides a same-named entry in [headers].
  final IdempotencyKey? idempotencyKey;

  /// All headers to send, with the idempotency key applied.
  Map<String, String> get resolvedHeaders => {
    ...headers,
    if (idempotencyKey case final key?) ApiHeaders.idempotencyKey: key.value,
  };
}
