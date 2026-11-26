import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/settlement/data/datasources/settlement_remote_data_source.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_model.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/settlement_domain_fixtures.dart';

void main() {
  late MockApiClient api;
  late SettlementRemoteDataSourceImpl source;
  final key = IdempotencyKey('intent-1');

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() {
    api = MockApiClient();
    source = SettlementRemoteDataSourceImpl(api);
  });

  test('getPreview reads the project settlement-preview', () async {
    when(
      () => api.get<Object?>('projects/$projectId/settlement-preview'),
    ).thenAnswer((_) async => envelope(previewJson()));

    expect((await source.getPreview(projectId)).toEntity(), samplePreview());
  });

  test('listForProject reads the project settlements', () async {
    when(
      () => api.get<Object?>('projects/$projectId/settlements'),
    ).thenAnswer((_) async => envelope([finalizedJson()]));

    final list = await source.listForProject(projectId);

    expect(list.single.toEntity(), sampleFinalized());
  });

  test('create posts the request without an idempotency key', () async {
    when(
      () => api.post<Object?>(
        'projects/$projectId/settlements',
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => envelope(draftJson()));

    final saved = await source.create(
      projectId,
      const CreateSettlementRequestModel(CreateSettlementDraft(notes: 'n')),
    );

    expect(saved.toEntity(), sampleDraft());
    final data =
        verify(
              () => api.post<Object?>(
                'projects/$projectId/settlements',
                data: captureAny(named: 'data'),
              ),
            ).captured.single
            as Map;
    expect(data, {'settlementDate': null, 'notes': 'n'});
  });

  test('get reads one settlement', () async {
    when(
      () => api.get<Object?>('settlements/$settlementId'),
    ).thenAnswer((_) async => envelope(draftJson()));

    expect((await source.get(settlementId)).toEntity(), sampleDraft());
  });

  test('finalize sends the Idempotency-Key', () async {
    when(
      () => api.post<Object?>(
        'settlements/$settlementId/finalize',
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => envelope(finalizedJson()));

    final done = await source.finalize(settlementId, key);

    expect(done.toEntity(), sampleFinalized());
    final options =
        verify(
              () => api.post<Object?>(
                'settlements/$settlementId/finalize',
                options: captureAny(named: 'options'),
              ),
            ).captured.single
            as ApiRequestOptions;
    expect(options.resolvedHeaders['Idempotency-Key'], 'intent-1');
  });

  test('throws ServerException on a malformed envelope', () async {
    when(
      () => api.get<Object?>('settlements/$settlementId'),
    ).thenAnswer((_) async => {'data': 'x'});

    expect(() => source.get(settlementId), throwsA(isA<ServerException>()));
  });
}
