import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';

/// The directory's view filter. The API has only "include archived", so the
/// prototype's "On hold" and "Archived only" are not offered.
enum ClientListFilter {
  /// Archived clients hidden (the API default).
  active('active'),

  /// Archived clients included.
  all('all')
  ;

  const ClientListFilter(this.queryValue);

  /// Value in the `view` URL query parameter.
  final String queryValue;

  static ClientListFilter fromQuery(String? value) => switch (value) {
    'all' => ClientListFilter.all,
    _ => ClientListFilter.active,
  };
}

/// Everything that defines one directory page. It comes from the URL, so the
/// view survives a web refresh and can be shared.
@immutable
final class ClientsListArgs {
  const ClientsListArgs({
    this.filter = ClientListFilter.active,
    this.search = '',
    this.page = 1,
  });

  /// Reads `view`, `q` and `page`; anything malformed falls back to defaults.
  factory ClientsListArgs.fromQuery(Map<String, String> query) {
    final page = int.tryParse(query[ClientsQueryKeys.page] ?? '') ?? 1;
    return ClientsListArgs(
      filter: ClientListFilter.fromQuery(query[ClientsQueryKeys.view]),
      search: (query[ClientsQueryKeys.search] ?? '').trim(),
      page: page < 1 ? 1 : page,
    );
  }

  final ClientListFilter filter;
  final String search;
  final int page;

  bool get isFiltered => search.isNotEmpty || filter != ClientListFilter.active;

  ClientsQuery toQuery() => ClientsQuery(
    page: PageRequest(page: page, search: search.isEmpty ? null : search),
    includeArchived: filter == ClientListFilter.all,
  );

  /// URL query for these args, leaving defaults out.
  Map<String, String> toQueryParameters() => {
    if (filter != ClientListFilter.active)
      ClientsQueryKeys.view: filter.queryValue,
    if (search.isNotEmpty) ClientsQueryKeys.search: search,
    if (page > 1) ClientsQueryKeys.page: '$page',
  };

  ClientsListArgs copyWith({
    ClientListFilter? filter,
    String? search,
    int? page,
  }) => ClientsListArgs(
    filter: filter ?? this.filter,
    search: search ?? this.search,
    page: page ?? this.page,
  );

  @override
  bool operator ==(Object other) =>
      other is ClientsListArgs &&
      other.filter == filter &&
      other.search == search &&
      other.page == page;

  @override
  int get hashCode => Object.hash(filter, search, page);
}
