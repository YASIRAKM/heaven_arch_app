import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

void main() {
  group('Paged', () {
    const page = Paged<int>(
      items: [1, 2],
      page: 1,
      pageSize: 2,
      totalCount: 3,
      totalPages: 2,
    );

    test('hasNextPage is true before the last page', () {
      expect(page.hasNextPage, isTrue);
      expect(page.copyWith(page: 2).hasNextPage, isFalse);
    });

    test('map converts items and keeps metadata', () {
      final mapped = page.map((i) => 'n$i');
      expect(mapped.items, ['n1', 'n2']);
      expect(mapped.totalCount, 3);
      expect(mapped.totalPages, 2);
    });

    test('empty has no items and no next page', () {
      final empty = Paged<int>.empty();
      expect(empty.isEmpty, isTrue);
      expect(empty.hasNextPage, isFalse);
      expect(empty.pageSize, 25);
    });

    test('compares by value', () {
      expect(
        page,
        const Paged<int>(
          items: [1, 2],
          page: 1,
          pageSize: 2,
          totalCount: 3,
          totalPages: 2,
        ),
      );
    });
  });

  group('PageRequest', () {
    test('defaults to page 1 of 25', () {
      const r = PageRequest();
      expect((r.page, r.pageSize), (1, 25));
    });

    test('clamps like the API PagingQuery', () {
      expect(const PageRequest(page: 0).page, 1);
      expect(const PageRequest(pageSize: 0).pageSize, 25);
      expect(const PageRequest(pageSize: 500).pageSize, 200);
      expect(const PageRequest(pageSize: 200).pageSize, 200);
    });

    test('next keeps size and search', () {
      expect(
        const PageRequest(page: 2, pageSize: 50, search: 'x').next(),
        const PageRequest(page: 3, pageSize: 50, search: 'x'),
      );
    });
  });
}
