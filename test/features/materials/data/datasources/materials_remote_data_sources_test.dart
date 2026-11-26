import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/materials/data/datasources/capture_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_bill_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/materials_fixtures.dart';

Map<String, Object?> _envelope(Object data) => {'data': data, 'meta': {}};

Map<String, Object?> _paged(List<Object> items) => {
  'data': items,
  'meta': {
    'page': 1,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': 1,
  },
};

void main() {
  late MockApiClient client;

  setUpAll(() {
    registerFallbackValue(const ApiRequestOptions());
    registerFallbackValue(const MultipartBody());
  });

  setUp(() => client = MockApiClient());

  group('MaterialBillRemoteDataSourceImpl', () {
    late MaterialBillRemoteDataSourceImpl source;

    setUp(() => source = MaterialBillRemoteDataSourceImpl(client));

    test('getBills sends paging, search, status and date filters', () async {
      when(
        () => client.get<Object?>(
          any(),
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => _paged([billJson()]));

      final page = await source.getBills(
        MaterialBillQuery(
          page: 2,
          status: MaterialBillStatus.reviewed,
          projectId: projectId,
          from: DateTime.utc(2026, 10),
          to: DateTime.utc(2026, 10, 31),
          search: ' Bright ',
        ),
      );

      expect(page.items.single.id, billId);
      verify(
        () => client.get<Object?>(
          'material-bills',
          queryParameters: {
            'page': 2,
            'pageSize': 25,
            'search': 'Bright',
            'status': 'Reviewed',
            'projectId': projectId,
            'from': '2026-10-01',
            'to': '2026-10-31',
          },
        ),
      ).called(1);
    });

    test('postBill sends the confirmed net and the idempotency key', () async {
      final key = IdempotencyKey('post-1');
      when(
        () => client.post<Object?>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((_) async => _envelope(billJson(status: 'Posted')));

      await source.postBill(
        billId,
        confirmedNetAmount: Decimal.parse('5398.00'),
        idempotencyKey: key,
      );

      final captured = verify(
        () => client.post<Object?>(
          'material-bills/$billId/post',
          data: captureAny(named: 'data'),
          options: captureAny(named: 'options'),
        ),
      ).captured;
      expect(captured[0], {'confirmedNetAmount': 5398});
      expect((captured[1] as ApiRequestOptions).idempotencyKey, key);
    });

    test('voidBill trims the reason', () async {
      when(
        () => client.post<Object?>(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => _envelope(billJson(status: 'Voided')));

      await source.voidBill(billId, reason: '  Duplicate entry ');

      verify(
        () => client.post<Object?>(
          'material-bills/$billId/void',
          data: {'reason': 'Duplicate entry'},
        ),
      ).called(1);
    });

    test('reviewBill posts to the review path', () async {
      when(
        () => client.post<Object?>(any()),
      ).thenAnswer((_) async => _envelope(billJson(status: 'Reviewed')));

      final bill = await source.reviewBill(billId);

      expect(bill.status, 'Reviewed');
      verify(
        () => client.post<Object?>('material-bills/$billId/review'),
      ).called(1);
    });
  });

  group('CaptureRemoteDataSourceImpl', () {
    late CaptureRemoteDataSourceImpl source;

    setUp(() => source = CaptureRemoteDataSourceImpl(client));

    test('getCaptures sends the PascalCase state filter', () async {
      when(
        () => client.get<Object?>(
          any(),
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => _paged([captureJson()]));

      await source.getCaptures(
        const CaptureQuery(state: CaptureState.needsReview),
      );

      verify(
        () => client.get<Object?>(
          'captures',
          queryParameters: {'page': 1, 'pageSize': 25, 'state': 'NeedsReview'},
        ),
      ).called(1);
    });

    test(
      'createVoice sends the transcript and context as form fields',
      () async {
        when(
          () => client.postMultipart<Object?>(any(), body: any(named: 'body')),
        ).thenAnswer((_) async => _envelope(captureJson()));

        await source.createVoice(
          const VoiceCaptureInput(
            target: CaptureTarget.materialBill,
            transcript: ' 50 bags cement ',
            projectId: projectId,
          ),
        );

        final body =
            verify(
                  () => client.postMultipart<Object?>(
                    'captures/voice',
                    body: captureAny(named: 'body'),
                  ),
                ).captured.single
                as MultipartBody;
        expect(body.fields, {
          'target': 'MaterialBill',
          'projectId': projectId,
          'transcript': '50 bags cement',
        });
        expect(body.files, isEmpty);
      },
    );

    test('review sends the draft under fields', () async {
      when(
        () => client.put<Object?>(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => _envelope(captureJson()));

      await source.review(captureId, draft);

      final data =
          verify(
                () => client.put<Object?>(
                  'captures/$captureId/review',
                  data: captureAny(named: 'data'),
                ),
              ).captured.single
              as Map<String, Object?>;
      expect(data['target'], isNull);
      expect((data['fields']! as Map<String, Object?>)['vendorId'], vendorId);
    });
  });
}
