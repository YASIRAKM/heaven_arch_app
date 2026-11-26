import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged.freezed.dart';

/// One page of a server list, built from `{ data: [...], meta: { page,
/// pageSize, totalCount, totalPages } }`. Pure Dart, so the domain may use it.
@freezed
abstract class Paged<T> with _$Paged<T> {
  const factory Paged({
    required List<T> items,
    required int page,
    required int pageSize,
    required int totalCount,
    required int totalPages,
  }) = _Paged<T>;

  const Paged._();

  /// An empty first page with the server's default page size.
  factory Paged.empty() => const Paged(
    items: [],
    page: 1,
    pageSize: PageRequest.defaultPageSize,
    totalCount: 0,
    totalPages: 0,
  );

  bool get isEmpty => items.isEmpty;

  bool get hasNextPage => page < totalPages;

  /// Converts the items, keeping the paging metadata.
  Paged<R> map<R>(R Function(T item) convert) => Paged<R>(
    items: items.map(convert).toList(growable: false),
    page: page,
    pageSize: pageSize,
    totalCount: totalCount,
    totalPages: totalPages,
  );
}

/// Paging and free-text search for a list request.
///
/// Values are clamped exactly like the API's `PagingQuery`: a page below 1
/// becomes 1, a page size below 1 becomes 25, and above 200 becomes 200.
@immutable
final class PageRequest {
  const PageRequest({int page = 1, int pageSize = defaultPageSize, this.search})
    : page = page < 1 ? 1 : page,
      pageSize = pageSize < 1
          ? defaultPageSize
          : (pageSize > maxPageSize ? maxPageSize : pageSize);

  static const defaultPageSize = 25;
  static const maxPageSize = 200;

  final int page;
  final int pageSize;
  final String? search;

  PageRequest next() =>
      PageRequest(page: page + 1, pageSize: pageSize, search: search);

  @override
  bool operator ==(Object other) =>
      other is PageRequest &&
      other.page == page &&
      other.pageSize == pageSize &&
      other.search == search;

  @override
  int get hashCode => Object.hash(page, pageSize, search);
}
