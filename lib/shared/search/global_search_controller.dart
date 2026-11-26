import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'global_search_controller.g.dart';

/// Text in the shell's global search field. Module list pages may combine it
/// with their own filter, as the prototype's module pages do.
@Riverpod(keepAlive: true)
class GlobalSearchController extends _$GlobalSearchController {
  @override
  String build() => '';

  // A plain setter would read as a field; this is a state change.
  // ignore: use_setters_to_change_properties
  void update(String query) => state = query;

  void clear() => state = '';
}
