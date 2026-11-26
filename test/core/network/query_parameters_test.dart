import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

enum _Status { active }

void main() {
  group('buildQueryParameters', () {
    test('writes page, pageSize and trimmed search', () {
      expect(
        buildQueryParameters(
          page: const PageRequest(page: 2, pageSize: 50, search: '  river  '),
        ),
        {'page': 2, 'pageSize': 50, 'search': 'river'},
      );
    });

    test('omits a blank search', () {
      expect(
        buildQueryParameters(page: const PageRequest(search: '  ')),
        {'page': 1, 'pageSize': 25},
      );
    });

    test('drops nulls and blanks and encodes values', () {
      expect(
        buildQueryParameters(
          filters: {
            'clientId': 'c-1',
            'status': null,
            'place': ' ',
            'includeArchived': true,
            'from': DateTime.utc(2026, 10),
            'to': DateTime(2026, 10, 31, 23, 30),
            'limit': 3,
          },
        ),
        {
          'clientId': 'c-1',
          'includeArchived': 'true',
          'from': '2026-10-01',
          'to': '2026-10-31',
          'limit': 3,
        },
      );
    });

    test('rejects raw enums', () {
      expect(
        () => buildQueryParameters(filters: {'status': _Status.active}),
        throwsArgumentError,
      );
    });
  });
}
