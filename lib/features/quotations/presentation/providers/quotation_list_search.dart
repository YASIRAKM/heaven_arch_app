import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quotation_list_search.g.dart';

/// The quotations list search text. Search narrows rows already loaded, so it
/// is held here rather than in the URL; status and project are in the URL.
@riverpod
class QuotationListSearch extends _$QuotationListSearch {
  @override
  String build() => '';

  // A plain setter would read as a field; this is a state change.
  // ignore: use_setters_to_change_properties
  void update(String text) => state = text;

  void clear() => state = '';
}
