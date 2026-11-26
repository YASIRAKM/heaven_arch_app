import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

void main() {
  const back = ReturnContext(path: '/operations/materials', label: 'Materials');

  test('round trips through a handoff location', () {
    final location = handoffLocation(
      '/money/bills/b1',
      query: {'projectId': 'p1'},
      returnTo: back,
    );
    final uri = Uri.parse(location);

    expect(uri.path, '/money/bills/b1');
    expect(uri.queryParameters['projectId'], 'p1');
    expect(ReturnContext.fromUri(uri), back);
  });

  test('keeps a query string inside the return path', () {
    const filtered = ReturnContext(
      path: '/money/bills?status=Draft',
      label: 'Bills',
    );
    final uri = Uri.parse(
      handoffLocation('/money/vendors', returnTo: filtered),
    );
    expect(ReturnContext.fromUri(uri)?.path, '/money/bills?status=Draft');
  });

  test('has no query when there is nothing to carry', () {
    expect(handoffLocation('/money/bills'), '/money/bills');
  });

  test('defaults the label when it is missing', () {
    final uri = Uri.parse('/x?returnTo=%2Fclients');
    expect(ReturnContext.fromUri(uri)?.label, 'previous view');
  });

  for (final unsafe in [
    'https://evil.example',
    '//evil.example/path',
    'clients',
    r'/\evil.example',
    'javascript:alert(1)',
  ]) {
    test('rejects $unsafe as a return path', () {
      final uri = Uri(
        path: '/x',
        queryParameters: {'returnTo': unsafe, 'returnLabel': 'x'},
      );
      expect(ReturnContext.fromUri(uri), isNull);
    });
  }
}
