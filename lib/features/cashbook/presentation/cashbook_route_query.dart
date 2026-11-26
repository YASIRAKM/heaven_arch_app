import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';

/// The cashbook view state read from the URL, so a refresh or shared link
/// shows the same view. Invalid values fall back to the defaults.
@immutable
final class CashbookRouteState {
  const CashbookRouteState({
    this.tab = CashbookTab.daybook,
    this.from,
    this.to,
    this.accountId,
    this.filter = CashbookFilter.all,
    this.search = '',
    this.sourceType,
    this.sourceId,
  });

  factory CashbookRouteState.fromUri(Uri uri) {
    final q = uri.queryParameters;
    return CashbookRouteState(
      tab:
          _byName(CashbookTab.values, q[CashbookQuery.tab]) ??
          CashbookTab.daybook,
      from: _date(q[CashbookQuery.from]),
      to: _date(q[CashbookQuery.to]),
      accountId: _nonBlank(q[CashbookQuery.accountId]),
      filter:
          _byName(CashbookFilter.values, q[CashbookQuery.filter]) ??
          CashbookFilter.all,
      search: q[CashbookQuery.search] ?? '',
      sourceType: _nonBlank(q[CashbookQuery.sourceType]),
      sourceId: _nonBlank(q[CashbookQuery.sourceId]),
    );
  }

  final CashbookTab tab;

  /// Date-only; null lets the server default to the month of [to].
  final DateTime? from;

  /// Date-only; null lets the server default to today.
  final DateTime? to;
  final String? accountId;
  final CashbookFilter filter;
  final String search;

  /// A handed-off payment whose cash movement should open.
  final String? sourceType;
  final String? sourceId;

  bool get hasSource => sourceType != null && sourceId != null;

  CashbookPeriod get period =>
      CashbookPeriod(from: from, to: to, accountId: accountId);

  /// The query for this state; defaults are left out. The handoff keys
  /// are kept only when [keepSource] is true.
  Map<String, String> toQueryParameters({bool keepSource = true}) => {
    if (tab != CashbookTab.daybook) CashbookQuery.tab: tab.name,
    if (from case final f?) CashbookQuery.from: DateOnly.format(f),
    if (to case final t?) CashbookQuery.to: DateOnly.format(t),
    CashbookQuery.accountId: ?accountId,
    if (filter != CashbookFilter.all) CashbookQuery.filter: filter.name,
    if (search.trim().isNotEmpty) CashbookQuery.search: search.trim(),
    if (keepSource) ...{
      CashbookQuery.sourceType: ?sourceType,
      CashbookQuery.sourceId: ?sourceId,
    },
  };

  CashbookRouteState copyWith({
    CashbookTab? tab,
    DateTime? from,
    DateTime? to,
    String? accountId,
    bool clearAccount = false,
    CashbookFilter? filter,
    String? search,
  }) => CashbookRouteState(
    tab: tab ?? this.tab,
    from: from ?? this.from,
    to: to ?? this.to,
    accountId: clearAccount ? null : accountId ?? this.accountId,
    filter: filter ?? this.filter,
    search: search ?? this.search,
    sourceType: sourceType,
    sourceId: sourceId,
  );

  static T? _byName<T extends Enum>(List<T> values, String? name) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return null;
  }

  static DateTime? _date(String? value) {
    if (value == null) return null;
    try {
      return DateOnly.parse(value);
    } on FormatException {
      return null;
    }
  }

  static String? _nonBlank(String? value) =>
      value == null || value.trim().isEmpty ? null : value.trim();
}
