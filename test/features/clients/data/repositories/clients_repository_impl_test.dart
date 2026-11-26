import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/clients/data/models/client_model.dart';
import 'package:heavens_architecture/features/clients/data/models/client_removal_model.dart';
import 'package:heavens_architecture/features/clients/data/models/client_request_model.dart';
import 'package:heavens_architecture/features/clients/data/repositories/clients_repository_impl.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRemoteDataSource remote;
  late ClientsRepositoryImpl repository;

  setUpAll(registerClientsFallbacks);

  setUp(() {
    remote = MockClientsRemoteDataSource();
    repository = ClientsRepositoryImpl(remote: remote);
  });

  ServerException serverError(String code, int status) =>
      ServerException('Server says no', code: code, statusCode: status);

  group('getClients', () {
    test('returns the mapped page', () async {
      when(() => remote.getClients(any())).thenAnswer(
        (_) async => pageOf([ClientModel.fromJson(clientJson())]),
      );

      final result = await repository.getClients(const ClientsQuery());

      expect(result.isRight(), isTrue);
      expect(
        result.getOrElse((_) => throw StateError('left')).items.single.name,
        'Mr. Rahul Sharma',
      );
    });

    test('returns NetworkFailure when offline', () async {
      when(
        () => remote.getClients(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getClients(const ClientsQuery());

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });

  group('getClient', () {
    test('returns the entity', () async {
      when(
        () => remote.getClient('c1'),
      ).thenAnswer((_) async => ClientModel.fromJson(clientJson(id: 'c1')));

      final result = await repository.getClient('c1');

      expect(result.toNullable()?.id, 'c1');
    });

    test('returns NotFoundFailure for NOT_FOUND', () async {
      when(
        () => remote.getClient('c1'),
      ).thenThrow(serverError(ApiErrorCodes.notFound, 404));

      final result = await repository.getClient('c1');

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });
  });

  group('createClient', () {
    test('sends the request built from the input', () async {
      when(
        () => remote.createClient(any()),
      ).thenAnswer((_) async => ClientModel.fromJson(clientJson()));

      await repository.createClient(sampleInput);

      final request = verify(
        () => remote.createClient(captureAny()),
      ).captured.single;
      expect(
        (request as ClientRequestModel).toJson()['name'],
        'Northstar Homes',
      );
    });

    test(
      'returns ValidationFailure with fields for VALIDATION_ERROR',
      () async {
        when(() => remote.createClient(any())).thenThrow(
          const ServerException(
            'One or more fields are invalid.',
            code: ApiErrorCodes.validation,
            statusCode: 400,
            fields: {
              'email': ["'Email' is not a valid email address."],
            },
          ),
        );

        final result = await repository.createClient(sampleInput);

        final failure = result.getLeft().toNullable();
        expect(failure, isA<ValidationFailure>());
        expect((failure! as ValidationFailure).fields.keys, ['email']);
      },
    );

    test('returns ForbiddenFailure for FORBIDDEN', () async {
      when(
        () => remote.createClient(any()),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.createClient(sampleInput);

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });

  group('updateClient', () {
    test('returns InvalidStateFailure for an archived client', () async {
      when(
        () => remote.updateClient('c1', any()),
      ).thenThrow(serverError(ApiErrorCodes.invalidState, 409));

      final result = await repository.updateClient('c1', sampleInput);

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('returns the saved entity', () async {
      when(
        () => remote.updateClient('c1', any()),
      ).thenAnswer((_) async => ClientModel.fromJson(clientJson(id: 'c1')));

      final result = await repository.updateClient('c1', sampleInput);

      expect(result.toNullable()?.id, 'c1');
    });
  });

  group('removeClient', () {
    test('returns what the server did', () async {
      when(() => remote.removeClient('c1')).thenAnswer(
        (_) async => const ClientRemovalModel(deleted: true, archived: false),
      );

      final result = await repository.removeClient('c1');

      expect(result.toNullable(), ClientRemoval.deleted);
    });

    test('returns a failure for a malformed result', () async {
      when(() => remote.removeClient('c1')).thenAnswer(
        (_) async => const ClientRemovalModel(deleted: true, archived: true),
      );

      final result = await repository.removeClient('c1');

      expect(result.isLeft(), isTrue);
    });
  });
}
