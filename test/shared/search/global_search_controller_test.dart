import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';

void main() {
  test('starts empty, updates and clears', () {
    final container = ProviderContainer.test();
    final search = container.read(globalSearchControllerProvider.notifier);
    expect(container.read(globalSearchControllerProvider), '');

    search.update('cement');
    expect(container.read(globalSearchControllerProvider), 'cement');

    search.clear();
    expect(container.read(globalSearchControllerProvider), '');
  });
}
