import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/projects/presentation/models/project_links.dart';

void main() {
  group('resolve', () {
    test('makes a server-relative signed link absolute', () {
      expect(
        ProjectLinks.resolve(
          'https://api.example.com/api/v1/',
          '/api/v1/files/f1?token=a%2Bb',
        ).toString(),
        'https://api.example.com/api/v1/files/f1?token=a%2Bb',
      );
    });

    test('keeps an absolute link unchanged', () {
      expect(
        ProjectLinks.resolve(
          'https://api.example.com/api/v1/',
          'https://files.example/signed/1',
        ).toString(),
        'https://files.example/signed/1',
      );
    });
  });

  test('quotationsQuery filters Quotations to the project', () {
    expect(ProjectLinks.quotationsQuery('p1'), {'projectId': 'p1'});
  });

  test('statementQuery opens the project statement with the range', () {
    expect(
      ProjectLinks.statementQuery(
        projectId: 'p1',
        clientId: 'c1',
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 10, 31),
      ),
      {
        'report': 'projectStatement',
        'clientId': 'c1',
        'projectId': 'p1',
        'from': '2026-10-01',
        'to': '2026-10-31',
      },
    );
  });

  test('statementQuery leaves the period to Reports without a range', () {
    expect(
      ProjectLinks.statementQuery(projectId: 'p1', clientId: 'c1'),
      {'report': 'projectStatement', 'clientId': 'c1', 'projectId': 'p1'},
    );
  });
}
