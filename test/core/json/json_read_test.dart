import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/json/json_read.dart';

enum _Status { unknown, active, onHold }

void main() {
  group('JsonRead', () {
    test('reads typed fields', () {
      final json = <String, dynamic>{
        'name': 'Site A',
        'count': 3.0,
        'amount': 1250.5,
        'date': '2026-11-19',
        'tags': ['a', 'b'],
      };

      expect(json.str('name'), 'Site A');
      expect(json.integer('count'), 3);
      expect(json.decimal('amount'), Decimal.parse('1250.5'));
      expect(json.date('date'), DateTime.utc(2026, 11, 19));
      expect(json.strings('tags'), ['a', 'b']);
      expect(json.strOrNull('missing'), isNull);
    });

    test('throws ServerException for a missing or wrongly typed field', () {
      final json = <String, dynamic>{'count': 'three'};

      expect(() => json.str('name'), throwsA(isA<ServerException>()));
      expect(() => json.integer('count'), throwsA(isA<ServerException>()));
    });

    test('maps PascalCase enums and falls back to unknown', () {
      final json = <String, dynamic>{'a': 'OnHold', 'b': 'Archived'};

      expect(
        json.readEnum('a', _Status.values, _Status.unknown),
        _Status.onHold,
      );
      expect(
        json.readEnum('b', _Status.values, _Status.unknown),
        _Status.unknown,
      );
      expect(enumToWire(_Status.onHold), 'OnHold');
    });

    test('unwrapList reads { data: [...] } and rejects other shapes', () {
      final list = unwrapList<String>({
        'data': [
          {'id': '1'},
        ],
      }, (json) => json.str('id'));

      expect(list, ['1']);
      expect(
        () => unwrapList<String>({'data': 1}, (json) => ''),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
