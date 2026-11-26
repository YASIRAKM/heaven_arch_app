import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

/// The two record views of the payroll list (React `views`-style switcher).
enum PayrollListView { runs, deductions }

/// Status chips on the run list. The API has no "awaiting approval" state:
/// a Draft run is the one awaiting approval.
enum PayrollRunFilter {
  all(null),
  draft(PayrollRunStatus.draft),
  approved(PayrollRunStatus.approved),
  paid(PayrollRunStatus.paid),
  cancelled(PayrollRunStatus.cancelled)
  ;

  const PayrollRunFilter(this.status);

  /// The API status filter, or null for every run.
  final PayrollRunStatus? status;
}

/// What the payroll list shows. It lives in the URL query so a web refresh
/// or a shared link opens the same view (`wiring.md`).
@immutable
final class PayrollListQuery {
  const PayrollListQuery({
    this.view = PayrollListView.runs,
    this.filter = PayrollRunFilter.all,
    this.page = 1,
    this.handoffWeek,
  });

  /// Reads the query, ignoring values it does not recognise.
  factory PayrollListQuery.fromQuery(Map<String, String> query) {
    final page = int.tryParse(query[PayrollQueryKeys.page] ?? '');
    final week = query[PayrollQueryKeys.week];
    DateTime? handoffWeek;
    if (week != null) {
      try {
        handoffWeek = DateOnly.parse(week);
      } on FormatException {
        handoffWeek = null;
      }
    }
    return PayrollListQuery(
      view:
          PayrollListView.values.asNameMap()[query[PayrollQueryKeys.view]] ??
          PayrollListView.runs,
      filter:
          PayrollRunFilter.values.asNameMap()[query[PayrollQueryKeys.status]] ??
          PayrollRunFilter.all,
      page: page == null || page < 1 ? 1 : page,
      handoffWeek: handoffWeek,
    );
  }

  final PayrollListView view;
  final PayrollRunFilter filter;
  final int page;

  /// A week handed over from Attendance (`?week=yyyy-MM-dd`), React's
  /// `attendance-to-payroll` flow.
  final DateTime? handoffWeek;

  PayrollListQuery copyWith({
    PayrollListView? view,
    PayrollRunFilter? filter,
    int? page,
  }) => PayrollListQuery(
    view: view ?? this.view,
    filter: filter ?? this.filter,
    page: page ?? this.page,
    handoffWeek: handoffWeek,
  );

  /// The URL query for this view. Defaults are left out.
  Map<String, String> toQuery() => {
    if (view != PayrollListView.runs) PayrollQueryKeys.view: view.name,
    if (filter != PayrollRunFilter.all) PayrollQueryKeys.status: filter.name,
    if (page > 1) PayrollQueryKeys.page: '$page',
    if (handoffWeek case final week?)
      PayrollQueryKeys.week: DateOnly.format(week),
  };

  @override
  bool operator ==(Object other) =>
      other is PayrollListQuery &&
      other.view == view &&
      other.filter == filter &&
      other.page == page &&
      other.handoffWeek == handoffWeek;

  @override
  int get hashCode => Object.hash(view, filter, page, handoffWeek);
}

/// The arguments of the run list controller: one status and one page.
@immutable
final class PayrollRunsQuery {
  const PayrollRunsQuery({this.filter = PayrollRunFilter.all, this.page = 1});

  final PayrollRunFilter filter;
  final int page;

  @override
  bool operator ==(Object other) =>
      other is PayrollRunsQuery && other.filter == filter && other.page == page;

  @override
  int get hashCode => Object.hash(filter, page);
}
