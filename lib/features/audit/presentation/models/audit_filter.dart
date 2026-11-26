import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';

/// The audit log's filters as the user sees them: calendar days for the
/// period, in the device's time zone. They live in the URL so the view
/// survives a web refresh and can be shared.
@immutable
final class AuditFilter {
  const AuditFilter({
    this.entityType,
    this.entityId,
    this.action,
    this.from,
    this.to,
    this.page = 1,
  });

  /// Reads the filters from a route's query. Unparseable values are dropped,
  /// so a hand-edited URL still opens the log.
  factory AuditFilter.fromQuery(Map<String, String> query) {
    final page = int.tryParse(query[AuditQueryKeys.page] ?? '') ?? 1;
    return AuditFilter(
      entityType: _text(query[AuditQueryKeys.entityType]),
      entityId: _text(query[AuditQueryKeys.entityId]),
      action: _text(query[AuditQueryKeys.action]),
      from: _date(query[AuditQueryKeys.from]),
      to: _date(query[AuditQueryKeys.to]),
      page: page < 1 ? 1 : page,
    );
  }

  static const int pageSize = PageRequest.defaultPageSize;

  final String? entityType;
  final String? entityId;

  /// A prefix of the action name, such as `project.`.
  final String? action;

  /// First and last calendar day, inclusive (`DateTime.utc(y, m, d)`, the
  /// project's date-only convention).
  final DateTime? from;
  final DateTime? to;
  final int page;

  bool get hasFilters =>
      entityType != null ||
      entityId != null ||
      action != null ||
      from != null ||
      to != null;

  /// Whether the period is backwards, which the server would answer with an
  /// empty list rather than an error.
  bool get hasInvalidRange {
    final from = this.from;
    final to = this.to;
    return from != null && to != null && from.isAfter(to);
  }

  Map<String, String> toQuery() => {
    AuditQueryKeys.entityType: ?entityType,
    AuditQueryKeys.entityId: ?entityId,
    AuditQueryKeys.action: ?action,
    if (from != null) AuditQueryKeys.from: DateOnly.format(from!),
    if (to != null) AuditQueryKeys.to: DateOnly.format(to!),
    if (page > 1) AuditQueryKeys.page: '$page',
  };

  AuditFilter withPage(int page) => AuditFilter(
    entityType: entityType,
    entityId: entityId,
    action: action,
    from: from,
    to: to,
    page: page < 1 ? 1 : page,
  );

  /// The server query. A calendar day is turned into the UTC instants of
  /// its local start and end, because the API filters on `CreatedAtUtc`.
  AuditQuery toAuditQuery() {
    final from = this.from;
    final to = this.to;
    return AuditQuery(
      page: PageRequest(page: page),
      entityType: entityType,
      entityId: entityId,
      action: action,
      fromUtc: from == null
          ? null
          : DateTime(from.year, from.month, from.day).toUtc(),
      toUtc: to == null
          ? null
          : DateTime(to.year, to.month, to.day, 23, 59, 59, 999).toUtc(),
    );
  }

  static String? _text(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  static DateTime? _date(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return DateOnly.parse(value);
    } on FormatException {
      return null;
    }
  }

  @override
  bool operator ==(Object other) =>
      other is AuditFilter &&
      other.entityType == entityType &&
      other.entityId == entityId &&
      other.action == action &&
      other.from == from &&
      other.to == to &&
      other.page == page;

  @override
  int get hashCode => Object.hash(entityType, entityId, action, from, to, page);
}
