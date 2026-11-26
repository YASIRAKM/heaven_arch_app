import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'materials_list_query_controller.g.dart';

/// Search text and page of one materials list. The status or state filter
/// is not here: it lives in the URL and selects the `scope`.
@immutable
final class ListQueryState {
  const ListQueryState({this.search = '', this.page = 1});

  final String search;
  final int page;

  bool get isSearching => search.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      other is ListQueryState && other.search == search && other.page == page;

  @override
  int get hashCode => Object.hash(search, page);
}

/// Holds search and page for a list scope such as `bills:draft`. Search is
/// debounced so typing does not send a request per keystroke.
@riverpod
class MaterialsListQueryController extends _$MaterialsListQueryController {
  static const debounce = Duration(milliseconds: 350);

  Timer? _timer;

  @override
  ListQueryState build(String scope) {
    ref.onDispose(() => _timer?.cancel());
    return const ListQueryState();
  }

  void setSearch(String text) {
    _timer?.cancel();
    final value = text.trim();
    _timer = Timer(debounce, () {
      if (!ref.mounted || value == state.search) return;
      state = ListQueryState(search: value);
    });
  }

  void setPage(int page) {
    if (page < 1 || page == state.page) return;
    state = ListQueryState(search: state.search, page: page);
  }

  void clear() {
    _timer?.cancel();
    state = const ListQueryState();
  }
}
