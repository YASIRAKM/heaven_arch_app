import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/network_error_kind.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/dio_api_client.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// Answers every request with a fixed response and records what was sent.
final class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter({this.status = 200, this.body = '{"data":null,"meta":{}}'});

  final int status;
  final String body;
  RequestOptions? lastOptions;
  Uint8List? lastBody;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    if (requestStream != null) {
      final chunks = await requestStream.toList();
      lastBody = Uint8List.fromList(chunks.expand((c) => c).toList());
    }
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

({DioApiClient client, _FakeAdapter adapter}) _client({
  int status = 200,
  String body = '{"data":null,"meta":{}}',
}) {
  final adapter = _FakeAdapter(status: status, body: body);
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5020/api/v1/'))
    ..httpClientAdapter = adapter;
  return (client: DioApiClient(dio), adapter: adapter);
}

/// Fails every request with a [DioException] of [type], carrying Dio-style
/// developer text that must never reach the user.
final class _FailingAdapter implements HttpClientAdapter {
  _FailingAdapter(this.type);

  final DioExceptionType type;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => throw DioException(
    requestOptions: options,
    type: type,
    message: 'The connection errored: XMLHttpRequest onError callback',
  );

  @override
  void close({bool force = false}) {}
}

DioApiClient _failingClient(DioExceptionType type) => DioApiClient(
  Dio(BaseOptions(baseUrl: 'http://localhost:5020/api/v1/'))
    ..httpClientAdapter = _FailingAdapter(type),
);

void main() {
  group('DioApiClient transport errors', () {
    const expectedKinds = {
      DioExceptionType.connectionTimeout: NetworkErrorKind.timeout,
      DioExceptionType.sendTimeout: NetworkErrorKind.timeout,
      DioExceptionType.receiveTimeout: NetworkErrorKind.timeout,
      DioExceptionType.connectionError: NetworkErrorKind.noConnection,
      DioExceptionType.badCertificate: NetworkErrorKind.badCertificate,
      DioExceptionType.cancel: NetworkErrorKind.cancelled,
    };

    for (final MapEntry(key: type, value: kind) in expectedKinds.entries) {
      test('maps ${type.name} to a NetworkException of kind ${kind.name}', () {
        expect(
          _failingClient(type).get<Object>('clients'),
          throwsA(
            isA<NetworkException>().having((e) => e.kind, 'kind', kind),
          ),
        );
      });
    }

    test('maps unknown to a ServerException with neutral text', () {
      expect(
        _failingClient(DioExceptionType.unknown).get<Object>('clients'),
        throwsA(
          isA<ServerException>().having(
            (e) => e.message,
            'message',
            isNot(contains('XMLHttpRequest')),
          ),
        ),
      );
    });

    test('keeps Dio text out of the message the user sees', () async {
      for (final type in expectedKinds.keys) {
        try {
          await _failingClient(type).get<Object>('clients');
          fail('expected a NetworkException');
        } on NetworkException catch (e) {
          final shown = failureMessage(mapErrorToFailure(e));
          expect(shown, isNot(contains('XMLHttpRequest')));
          expect(shown, isNot(contains('connection errored')));
        }
      }
    });
  });

  group('DioApiClient errors', () {
    test('turns an error envelope into a ServerException', () async {
      final (:client, adapter: _) = _client(
        status: 409,
        body: jsonEncode({
          'error': {
            'code': 'IDEMPOTENCY_CONFLICT',
            'message':
                'This Idempotency-Key was already used with a different request.',
            'fields': null,
            'traceId': 'trace-9',
          },
        }),
      );

      await expectLater(
        client.post<Object>('material-bills', data: const {}),
        throwsA(
          isA<ServerException>()
              .having((e) => e.statusCode, 'statusCode', 409)
              .having((e) => e.code, 'code', 'IDEMPOTENCY_CONFLICT')
              .having((e) => e.traceId, 'traceId', 'trace-9'),
        ),
      );
    });

    test('keeps validation fields', () async {
      final (:client, adapter: _) = _client(
        status: 400,
        body: jsonEncode({
          'error': {
            'code': 'VALIDATION_ERROR',
            'message': 'One or more fields are invalid.',
            'fields': {
              'email': ["'Email' is not a valid email address."],
            },
            'traceId': 't',
          },
        }),
      );

      await expectLater(
        client.get<Object>('clients'),
        throwsA(
          isA<ServerException>().having((e) => e.fields, 'fields', {
            'email': ["'Email' is not a valid email address."],
          }),
        ),
      );
    });
  });

  group('DioApiClient request options', () {
    test('sends the Idempotency-Key and extra headers', () async {
      final (:client, :adapter) = _client();

      await client.post<Object>(
        'cashbook/entries',
        data: const {'amount': 118},
        options: ApiRequestOptions(
          headers: const {'X-Extra': '1'},
          idempotencyKey: IdempotencyKey('key-123'),
        ),
      );

      final headers = adapter.lastOptions!.headers;
      expect(headers['Idempotency-Key'], 'key-123');
      expect(headers['X-Extra'], '1');
    });

    test('sends no Idempotency-Key without options', () async {
      final (:client, :adapter) = _client();

      await client.get<Object>('clients');

      expect(
        adapter.lastOptions!.headers.containsKey('Idempotency-Key'),
        isFalse,
      );
    });

    test('resolves paths under /api/v1/', () async {
      final (:client, :adapter) = _client();

      await client.get<Object>('/clients', queryParameters: {'page': 2});

      expect(
        adapter.lastOptions!.uri.toString(),
        'http://localhost:5020/api/v1/clients?page=2',
      );
    });
  });

  group('DioApiClient.postMultipart', () {
    test('sends repeated files and fields from bytes', () async {
      final (:client, :adapter) = _client();
      final progress = <int>[];

      await client.postMultipart<Object>(
        'captures/images',
        body: MultipartBody(
          fields: const {'target': 'MaterialBill', 'projectId': 'p-1'},
          files: [
            UploadFile(
              fileName: 'bill-1.jpg',
              bytes: Uint8List.fromList([1, 2, 3]),
              contentType: 'image/jpeg',
            ),
            UploadFile(
              fileName: 'bill-2.pdf',
              bytes: Uint8List.fromList([4, 5]),
              contentType: 'application/pdf',
            ),
          ],
        ),
        options: ApiRequestOptions(idempotencyKey: IdempotencyKey('up-1')),
        onSendProgress: (sent, _) => progress.add(sent),
      );

      final options = adapter.lastOptions!;
      expect(options.method, 'POST');
      expect(options.contentType, startsWith('multipart/form-data'));
      expect(options.headers['Idempotency-Key'], 'up-1');
      final sent = latin1.decode(adapter.lastBody!);
      expect('name="files"'.allMatches(sent).length, 2);
      expect(sent, contains('filename="bill-1.jpg"'));
      expect(sent, contains('content-type: image/jpeg'));
      expect(sent, contains('filename="bill-2.pdf"'));
      expect(sent, contains('name="target"'));
      expect(sent, contains('MaterialBill'));
      expect(progress, isNotEmpty);
    });
  });
}
