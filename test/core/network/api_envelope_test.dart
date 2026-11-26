import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

void main() {
  group('unwrapData', () {
    test('passes data to the parser', () {
      expect(
        unwrapData({'data': 5, 'meta': <String, dynamic>{}}, (d) => d),
        5,
      );
    });

    test('allows null data', () {
      expect(unwrapData({'data': null}, (d) => d ?? 'none'), 'none');
    });

    test('throws ServerException when data is missing', () {
      expect(
        () => unwrapData({'meta': <String, dynamic>{}}, (d) => d),
        throwsA(isA<ServerException>()),
      );
    });

    test('throws ServerException for a non-map body', () {
      expect(() => unwrapData('x', (d) => d), throwsA(isA<ServerException>()));
    });
  });

  group('unwrapObject', () {
    test('parses an object payload', () {
      expect(
        unwrapObject({
          'data': {'id': 'a'},
        }, (j) => j['id']),
        'a',
      );
    });

    test('throws when data is not an object', () {
      expect(
        () => unwrapObject({'data': <Object>[]}, (j) => j),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('unwrapPaged', () {
    test('builds Paged from data and meta', () {
      final paged = unwrapPaged(
        {
          'data': [
            {'id': 'a'},
            {'id': 'b'},
          ],
          'meta': {
            'page': 1,
            'pageSize': 25,
            'totalCount': 42,
            'totalPages': 2,
          },
        },
        (j) => j['id']! as String,
      );

      expect(
        paged,
        const Paged<String>(
          items: ['a', 'b'],
          page: 1,
          pageSize: 25,
          totalCount: 42,
          totalPages: 2,
        ),
      );
    });

    test('accepts whole-number doubles in meta', () {
      final paged = unwrapPaged(
        {
          'data': <Object>[],
          'meta': {
            'page': 1.0,
            'pageSize': 25,
            'totalCount': 0,
            'totalPages': 0,
          },
        },
        (j) => j,
      );
      expect(paged.page, 1);
    });

    test('throws when meta lacks paging fields', () {
      expect(
        () => unwrapPaged({
          'data': <Object>[],
          'meta': <String, dynamic>{},
        }, (j) => j),
        throwsA(isA<ServerException>()),
      );
    });

    test('throws when an item is not an object', () {
      expect(
        () => unwrapPaged({
          'data': [1],
          'meta': {'page': 1, 'pageSize': 25, 'totalCount': 1, 'totalPages': 1},
        }, (j) => j),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
