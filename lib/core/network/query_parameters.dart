import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';

/// Builds list query parameters (`page`, `pageSize`, `search` and filters) in
/// the shape the API binds.
///
/// Nulls and blank strings are dropped so the server applies its defaults.
/// `bool` becomes `true`/`false`, `DateTime` becomes `yyyy-MM-dd` (every date
/// filter in the API is a `DateOnly`), numbers and strings pass through.
/// Enums must be converted by the caller to their PascalCase wire value.
Map<String, dynamic> buildQueryParameters({
  PageRequest? page,
  Map<String, Object?> filters = const {},
}) {
  final result = <String, dynamic>{};
  if (page != null) {
    result['page'] = page.page;
    result['pageSize'] = page.pageSize;
    final search = page.search?.trim();
    if (search != null && search.isNotEmpty) result['search'] = search;
  }
  for (final MapEntry(:key, :value) in filters.entries) {
    final encoded = switch (value) {
      null => null,
      final String s => s.trim().isEmpty ? null : s.trim(),
      final bool b => b.toString(),
      final DateTime d => DateOnly.format(d),
      final num n => n,
      final Enum e => throw ArgumentError.value(
        e,
        key,
        'Convert enums to their PascalCase wire value',
      ),
      final Object other => other.toString(),
    };
    if (encoded != null) result[key] = encoded;
  }
  return result;
}
