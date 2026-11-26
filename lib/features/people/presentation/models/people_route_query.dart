import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';

/// The directory filter chips (React `filters`: All people, Active,
/// Inactive), backed by the API's `isActive` query.
enum PeopleFilter { all, active, inactive }

/// The directory's view state as it lives in the URL query, so a filter,
/// search or page survives a web refresh and can be shared (`wiring.md`).
@immutable
final class PeopleRouteQuery {
  const PeopleRouteQuery({
    this.filter = PeopleFilter.all,
    this.search = '',
    this.page = 1,
  });

  /// Reads `status`, `q` and `page`. Unknown values fall back to defaults.
  factory PeopleRouteQuery.fromUri(Uri uri) {
    final params = uri.queryParameters;
    final filter = switch (params[PeopleQueryKeys.status]) {
      PeopleQueryKeys.activeValue => PeopleFilter.active,
      PeopleQueryKeys.inactiveValue => PeopleFilter.inactive,
      _ => PeopleFilter.all,
    };
    final page = int.tryParse(params[PeopleQueryKeys.page] ?? '') ?? 1;
    return PeopleRouteQuery(
      filter: filter,
      search: params[PeopleQueryKeys.search]?.trim() ?? '',
      page: page < 1 ? 1 : page,
    );
  }

  final PeopleFilter filter;
  final String search;
  final int page;

  bool get isFiltered => filter != PeopleFilter.all || search.isNotEmpty;

  EmployeeListQuery toListQuery() => EmployeeListQuery(
    search: search.isEmpty ? null : search,
    isActive: switch (filter) {
      PeopleFilter.all => null,
      PeopleFilter.active => true,
      PeopleFilter.inactive => false,
    },
    page: page,
  );

  /// Only non-default values, so the plain path stays clean.
  Map<String, String> toQueryParameters() => {
    if (filter == PeopleFilter.active)
      PeopleQueryKeys.status: PeopleQueryKeys.activeValue,
    if (filter == PeopleFilter.inactive)
      PeopleQueryKeys.status: PeopleQueryKeys.inactiveValue,
    if (search.isNotEmpty) PeopleQueryKeys.search: search,
    if (page > 1) PeopleQueryKeys.page: '$page',
  };

  /// A new filter or search starts again from page 1.
  PeopleRouteQuery withFilter(PeopleFilter value) =>
      PeopleRouteQuery(filter: value, search: search);

  PeopleRouteQuery withSearch(String value) =>
      PeopleRouteQuery(filter: filter, search: value.trim());

  PeopleRouteQuery withPage(int value) =>
      PeopleRouteQuery(filter: filter, search: search, page: value);

  @override
  bool operator ==(Object other) =>
      other is PeopleRouteQuery &&
      other.filter == filter &&
      other.search == search &&
      other.page == page;

  @override
  int get hashCode => Object.hash(filter, search, page);
}
