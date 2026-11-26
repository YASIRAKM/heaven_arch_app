import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bills_list_query_controller.g.dart';

/// Search text and page of the bills queue. The status filter is not here:
/// it lives in the URL and selects the [BillsListQueryController] scope.
@immutable
final class BillsListQuery {
  const BillsListQuery({this.search = '', this.page = 1});

  final String search;
  final int page;

  bool get isSearching => search.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      other is BillsListQuery && other.search == search && other.page == page;

  @override
  int get hashCode => Object.hash(search, page);
}

/// Holds search and page for one status scope (`all`, `draft`, ...). Search
/// is debounced so typing does not send a request per keystroke.
@riverpod
class BillsListQueryController extends _$BillsListQueryController {
  static const debounce = Duration(milliseconds: 350);

  Timer? _timer;

  @override
  BillsListQuery build(String scope) {
    ref.onDispose(() => _timer?.cancel());
    return const BillsListQuery();
  }

  void setSearch(String text) {
    _timer?.cancel();
    final value = text.trim();
    _timer = Timer(debounce, () {
      if (!ref.mounted || value == state.search) return;
      state = BillsListQuery(search: value);
    });
  }

  void setPage(int page) {
    if (page < 1 || page == state.page) return;
    state = BillsListQuery(search: state.search, page: page);
  }

  void clear() {
    _timer?.cancel();
    state = const BillsListQuery();
  }
}
