import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

part 'clients_query.freezed.dart';

/// `GET /clients`: paging, free-text search (name, place, phone) and whether
/// archived clients are included.
@freezed
abstract class ClientsQuery with _$ClientsQuery {
  const factory ClientsQuery({
    @Default(PageRequest()) PageRequest page,
    @Default(false) bool includeArchived,
  }) = _ClientsQuery;
}
