import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/clients/data/models/client_model.dart';
import 'package:heavens_architecture/features/clients/data/models/client_removal_model.dart';
import 'package:heavens_architecture/features/clients/data/models/client_request_model.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';

import '../../fixtures/clients_fixtures.dart';

void main() {
  group('ClientModel', () {
    test('parses the API example and maps to the entity', () {
      final client = ClientModel.fromJson(clientJson()).toEntity();

      expect(client.id, '0ce9ccac-ffbe-4184-867e-3062504162d9');
      expect(client.name, 'Mr. Rahul Sharma');
      expect(client.place, 'Whitefield, Bengaluru');
      expect(client.email, 'rahul.sharma@example.com');
      expect(client.isArchived, isFalse);
      expect(client.projectCount, 0);
      expect(client.createdAtUtc.isUtc, isTrue);
      expect(client.createdAtUtc.year, 2026);
    });

    test('keeps null optional fields', () {
      final json = clientJson()
        ..['place'] = null
        ..['phone'] = null
        ..['email'] = null
        ..['notes'] = null;

      final client = ClientModel.fromJson(json).toEntity();

      expect(client.place, isNull);
      expect(client.phone, isNull);
      expect(client.email, isNull);
      expect(client.notes, isNull);
    });

    test('round-trips through toJson', () {
      final model = ClientModel.fromJson(clientJson(projectCount: 3));

      expect(ClientModel.fromJson(model.toJson()), model);
    });
  });

  group('ClientRemovalModel', () {
    test('archived when the server archived', () {
      final model = ClientRemovalModel.fromJson(const {
        'deleted': false,
        'archived': true,
      });

      expect(model.toEntity(), ClientRemoval.archived);
    });

    test('deleted when the server deleted', () {
      final model = ClientRemovalModel.fromJson(const {
        'deleted': true,
        'archived': false,
      });

      expect(model.toEntity(), ClientRemoval.deleted);
    });

    test('throws ServerException when neither or both flags are set', () {
      const model = ClientRemovalModel(deleted: false, archived: false);

      expect(model.toEntity, throwsA(isA<ServerException>()));
    });
  });

  group('ClientRequestModel', () {
    test('serializes camelCase with nulls present', () {
      const input = ClientInput(
        name: '  Mr. Rahul Sharma ',
        place: 'Whitefield, Bengaluru',
        phone: '9880011223',
        email: 'rahul.sharma@example.com',
      );

      expect(ClientRequestModel.fromInput(input).toJson(), {
        'name': 'Mr. Rahul Sharma',
        'place': 'Whitefield, Bengaluru',
        'phone': '9880011223',
        'email': 'rahul.sharma@example.com',
        'notes': null,
      });
    });

    test('sends blank optional values as null', () {
      const input = ClientInput(name: 'A', place: ' ', email: '');

      final json = ClientRequestModel.fromInput(input).toJson();

      expect(json['place'], isNull);
      expect(json['email'], isNull);
      expect(json.containsKey('phone'), isTrue);
    });
  });
}
