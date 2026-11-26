import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/dio_api_client.dart';

/// Answers with fixed bytes and headers, recording the request.
final class _BytesAdapter implements HttpClientAdapter {
  _BytesAdapter({
    required this.status,
    required this.body,
    this.headers = const {},
  });

  final int status;
  final List<int> body;
  final Map<String, List<String>> headers;
  RequestOptions? lastOptions;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    return ResponseBody.fromBytes(body, status, headers: headers);
  }

  @override
  void close({bool force = false}) {}
}

({DioApiClient client, _BytesAdapter adapter}) _client(_BytesAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5020/api/v1/'))
    ..httpClientAdapter = adapter;
  return (client: DioApiClient(dio), adapter: adapter);
}

void main() {
  group('DioApiClient.getBytes', () {
    test('returns the bytes, type and server file name', () async {
      final (:client, :adapter) = _client(
        _BytesAdapter(
          status: 200,
          body: [37, 80, 68, 70],
          headers: {
            Headers.contentTypeHeader: ['application/pdf'],
            'content-disposition': ['attachment; filename=Q-0042.pdf'],
          },
        ),
      );

      final file = await client.getBytes(
        'quotations/q-1/pdf',
        fallbackFileName: 'quotation.pdf',
      );

      expect(file.bytes, [37, 80, 68, 70]);
      expect(file.mimeType, 'application/pdf');
      expect(file.fileName, 'Q-0042.pdf');
      expect(adapter.lastOptions?.responseType, ResponseType.bytes);
    });

    test(
      'uses the fallback name and its type when headers are missing',
      () async {
        final (:client, adapter: _) = _client(
          _BytesAdapter(status: 200, body: [1]),
        );

        final file = await client.getBytes(
          'payroll/runs/r-1/pdf',
          fallbackFileName: 'payroll.pdf',
        );

        expect(file.fileName, 'payroll.pdf');
        expect(file.mimeType, 'application/pdf');
      },
    );

    test('sends the request headers', () async {
      final (:client, :adapter) = _client(
        _BytesAdapter(status: 200, body: [1]),
      );

      await client.getBytes(
        'settlements/s-1/pdf',
        fallbackFileName: 'settlement.pdf',
        options: const ApiRequestOptions(headers: {'X-Trace': 't-1'}),
      );

      expect(adapter.lastOptions?.headers['X-Trace'], 't-1');
    });

    test('parses an error envelope sent as bytes', () async {
      final (:client, adapter: _) = _client(
        _BytesAdapter(
          status: 409,
          body: utf8.encode(
            jsonEncode({
              'error': {
                'code': 'INVALID_STATE',
                'message': 'Settlement is not finalized.',
                'traceId': 'abc',
              },
            }),
          ),
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        ),
      );

      await expectLater(
        client.getBytes('settlements/s-1/pdf', fallbackFileName: 's.pdf'),
        throwsA(
          isA<ServerException>()
              .having((e) => e.code, 'code', 'INVALID_STATE')
              .having((e) => e.statusCode, 'status', 409)
              .having(
                (e) => e.message,
                'message',
                'Settlement is not finalized.',
              )
              .having((e) => e.traceId, 'traceId', 'abc'),
        ),
      );
    });

    test(
      'still throws ServerException when the error body is not JSON',
      () async {
        final (:client, adapter: _) = _client(
          _BytesAdapter(status: 500, body: [0xff, 0x00]),
        );

        await expectLater(
          client.getBytes('quotations/q-1/pdf', fallbackFileName: 'q.pdf'),
          throwsA(isA<ServerException>()),
        );
      },
    );
  });
}
