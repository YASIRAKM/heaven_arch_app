// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportPreviewRequest {
  ReportFamily get family;
  ReportQuery get query;

  /// Create a copy of ReportPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportPreviewRequestCopyWith<ReportPreviewRequest> get copyWith =>
      _$ReportPreviewRequestCopyWithImpl<ReportPreviewRequest>(
        this as ReportPreviewRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportPreviewRequest &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, family, query);

  @override
  String toString() {
    return 'ReportPreviewRequest(family: $family, query: $query)';
  }
}

/// @nodoc
abstract mixin class $ReportPreviewRequestCopyWith<$Res> {
  factory $ReportPreviewRequestCopyWith(
    ReportPreviewRequest value,
    $Res Function(ReportPreviewRequest) _then,
  ) = _$ReportPreviewRequestCopyWithImpl;
  @useResult
  $Res call({ReportFamily family, ReportQuery query});

  $ReportQueryCopyWith<$Res> get query;
}

/// @nodoc
class _$ReportPreviewRequestCopyWithImpl<$Res>
    implements $ReportPreviewRequestCopyWith<$Res> {
  _$ReportPreviewRequestCopyWithImpl(this._self, this._then);

  final ReportPreviewRequest _self;
  final $Res Function(ReportPreviewRequest) _then;

  /// Create a copy of ReportPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? family = null, Object? query = null}) {
    return _then(
      _self.copyWith(
        family: null == family
            ? _self.family
            : family // ignore: cast_nullable_to_non_nullable
                  as ReportFamily,
        query: null == query
            ? _self.query
            : query // ignore: cast_nullable_to_non_nullable
                  as ReportQuery,
      ),
    );
  }

  /// Create a copy of ReportPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportQueryCopyWith<$Res> get query {
    return $ReportQueryCopyWith<$Res>(_self.query, (value) {
      return _then(_self.copyWith(query: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ReportPreviewRequest].
extension ReportPreviewRequestPatterns on ReportPreviewRequest {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ReportPreviewRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportPreviewRequest() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ReportPreviewRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportPreviewRequest():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ReportPreviewRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportPreviewRequest() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(ReportFamily family, ReportQuery query)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportPreviewRequest() when $default != null:
        return $default(_that.family, _that.query);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(ReportFamily family, ReportQuery query) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportPreviewRequest():
        return $default(_that.family, _that.query);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(ReportFamily family, ReportQuery query)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportPreviewRequest() when $default != null:
        return $default(_that.family, _that.query);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportPreviewRequest implements ReportPreviewRequest {
  const _ReportPreviewRequest({
    required this.family,
    this.query = const ReportQuery(),
  });

  @override
  final ReportFamily family;
  @override
  @JsonKey()
  final ReportQuery query;

  /// Create a copy of ReportPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportPreviewRequestCopyWith<_ReportPreviewRequest> get copyWith =>
      __$ReportPreviewRequestCopyWithImpl<_ReportPreviewRequest>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportPreviewRequest &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, family, query);

  @override
  String toString() {
    return 'ReportPreviewRequest(family: $family, query: $query)';
  }
}

/// @nodoc
abstract mixin class _$ReportPreviewRequestCopyWith<$Res>
    implements $ReportPreviewRequestCopyWith<$Res> {
  factory _$ReportPreviewRequestCopyWith(
    _ReportPreviewRequest value,
    $Res Function(_ReportPreviewRequest) _then,
  ) = __$ReportPreviewRequestCopyWithImpl;
  @override
  @useResult
  $Res call({ReportFamily family, ReportQuery query});

  @override
  $ReportQueryCopyWith<$Res> get query;
}

/// @nodoc
class __$ReportPreviewRequestCopyWithImpl<$Res>
    implements _$ReportPreviewRequestCopyWith<$Res> {
  __$ReportPreviewRequestCopyWithImpl(this._self, this._then);

  final _ReportPreviewRequest _self;
  final $Res Function(_ReportPreviewRequest) _then;

  /// Create a copy of ReportPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? family = null, Object? query = null}) {
    return _then(
      _ReportPreviewRequest(
        family: null == family
            ? _self.family
            : family // ignore: cast_nullable_to_non_nullable
                  as ReportFamily,
        query: null == query
            ? _self.query
            : query // ignore: cast_nullable_to_non_nullable
                  as ReportQuery,
      ),
    );
  }

  /// Create a copy of ReportPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportQueryCopyWith<$Res> get query {
    return $ReportQueryCopyWith<$Res>(_self.query, (value) {
      return _then(_self.copyWith(query: value));
    });
  }
}

/// @nodoc
mixin _$ReportResult {
  Object get report;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportResult &&
            const DeepCollectionEquality().equals(other.report, report));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(report));

  @override
  String toString() {
    return 'ReportResult(report: $report)';
  }
}

/// @nodoc
class $ReportResultCopyWith<$Res> {
  $ReportResultCopyWith(ReportResult _, $Res Function(ReportResult) __);
}

/// Adds pattern-matching-related methods to [ReportResult].
extension ReportResultPatterns on ReportResult {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DashboardResult value)? dashboard,
    TResult Function(ProjectStatementResult value)? projectStatement,
    TResult Function(VendorStatementResult value)? vendorStatement,
    TResult Function(PayrollResult value)? payroll,
    TResult Function(VehicleResult value)? vehicles,
    TResult Function(CashbookResult value)? cashbook,
    TResult Function(ProfitLossResult value)? profitLoss,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DashboardResult() when dashboard != null:
        return dashboard(_that);
      case ProjectStatementResult() when projectStatement != null:
        return projectStatement(_that);
      case VendorStatementResult() when vendorStatement != null:
        return vendorStatement(_that);
      case PayrollResult() when payroll != null:
        return payroll(_that);
      case VehicleResult() when vehicles != null:
        return vehicles(_that);
      case CashbookResult() when cashbook != null:
        return cashbook(_that);
      case ProfitLossResult() when profitLoss != null:
        return profitLoss(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DashboardResult value) dashboard,
    required TResult Function(ProjectStatementResult value) projectStatement,
    required TResult Function(VendorStatementResult value) vendorStatement,
    required TResult Function(PayrollResult value) payroll,
    required TResult Function(VehicleResult value) vehicles,
    required TResult Function(CashbookResult value) cashbook,
    required TResult Function(ProfitLossResult value) profitLoss,
  }) {
    final _that = this;
    switch (_that) {
      case DashboardResult():
        return dashboard(_that);
      case ProjectStatementResult():
        return projectStatement(_that);
      case VendorStatementResult():
        return vendorStatement(_that);
      case PayrollResult():
        return payroll(_that);
      case VehicleResult():
        return vehicles(_that);
      case CashbookResult():
        return cashbook(_that);
      case ProfitLossResult():
        return profitLoss(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DashboardResult value)? dashboard,
    TResult? Function(ProjectStatementResult value)? projectStatement,
    TResult? Function(VendorStatementResult value)? vendorStatement,
    TResult? Function(PayrollResult value)? payroll,
    TResult? Function(VehicleResult value)? vehicles,
    TResult? Function(CashbookResult value)? cashbook,
    TResult? Function(ProfitLossResult value)? profitLoss,
  }) {
    final _that = this;
    switch (_that) {
      case DashboardResult() when dashboard != null:
        return dashboard(_that);
      case ProjectStatementResult() when projectStatement != null:
        return projectStatement(_that);
      case VendorStatementResult() when vendorStatement != null:
        return vendorStatement(_that);
      case PayrollResult() when payroll != null:
        return payroll(_that);
      case VehicleResult() when vehicles != null:
        return vehicles(_that);
      case CashbookResult() when cashbook != null:
        return cashbook(_that);
      case ProfitLossResult() when profitLoss != null:
        return profitLoss(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DashboardReport report)? dashboard,
    TResult Function(ProjectStatement report)? projectStatement,
    TResult Function(VendorStatement report)? vendorStatement,
    TResult Function(PayrollReport report)? payroll,
    TResult Function(VehicleReport report)? vehicles,
    TResult Function(CashbookReport report)? cashbook,
    TResult Function(ProfitLossReport report)? profitLoss,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DashboardResult() when dashboard != null:
        return dashboard(_that.report);
      case ProjectStatementResult() when projectStatement != null:
        return projectStatement(_that.report);
      case VendorStatementResult() when vendorStatement != null:
        return vendorStatement(_that.report);
      case PayrollResult() when payroll != null:
        return payroll(_that.report);
      case VehicleResult() when vehicles != null:
        return vehicles(_that.report);
      case CashbookResult() when cashbook != null:
        return cashbook(_that.report);
      case ProfitLossResult() when profitLoss != null:
        return profitLoss(_that.report);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DashboardReport report) dashboard,
    required TResult Function(ProjectStatement report) projectStatement,
    required TResult Function(VendorStatement report) vendorStatement,
    required TResult Function(PayrollReport report) payroll,
    required TResult Function(VehicleReport report) vehicles,
    required TResult Function(CashbookReport report) cashbook,
    required TResult Function(ProfitLossReport report) profitLoss,
  }) {
    final _that = this;
    switch (_that) {
      case DashboardResult():
        return dashboard(_that.report);
      case ProjectStatementResult():
        return projectStatement(_that.report);
      case VendorStatementResult():
        return vendorStatement(_that.report);
      case PayrollResult():
        return payroll(_that.report);
      case VehicleResult():
        return vehicles(_that.report);
      case CashbookResult():
        return cashbook(_that.report);
      case ProfitLossResult():
        return profitLoss(_that.report);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DashboardReport report)? dashboard,
    TResult? Function(ProjectStatement report)? projectStatement,
    TResult? Function(VendorStatement report)? vendorStatement,
    TResult? Function(PayrollReport report)? payroll,
    TResult? Function(VehicleReport report)? vehicles,
    TResult? Function(CashbookReport report)? cashbook,
    TResult? Function(ProfitLossReport report)? profitLoss,
  }) {
    final _that = this;
    switch (_that) {
      case DashboardResult() when dashboard != null:
        return dashboard(_that.report);
      case ProjectStatementResult() when projectStatement != null:
        return projectStatement(_that.report);
      case VendorStatementResult() when vendorStatement != null:
        return vendorStatement(_that.report);
      case PayrollResult() when payroll != null:
        return payroll(_that.report);
      case VehicleResult() when vehicles != null:
        return vehicles(_that.report);
      case CashbookResult() when cashbook != null:
        return cashbook(_that.report);
      case ProfitLossResult() when profitLoss != null:
        return profitLoss(_that.report);
      case _:
        return null;
    }
  }
}

/// @nodoc

class DashboardResult extends ReportResult {
  const DashboardResult(this.report) : super._();

  @override
  final DashboardReport report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardResultCopyWith<DashboardResult> get copyWith =>
      _$DashboardResultCopyWithImpl<DashboardResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.dashboard(report: $report)';
  }
}

/// @nodoc
abstract mixin class $DashboardResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $DashboardResultCopyWith(
    DashboardResult value,
    $Res Function(DashboardResult) _then,
  ) = _$DashboardResultCopyWithImpl;
  @useResult
  $Res call({DashboardReport report});

  $DashboardReportCopyWith<$Res> get report;
}

/// @nodoc
class _$DashboardResultCopyWithImpl<$Res>
    implements $DashboardResultCopyWith<$Res> {
  _$DashboardResultCopyWithImpl(this._self, this._then);

  final DashboardResult _self;
  final $Res Function(DashboardResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      DashboardResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as DashboardReport,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardReportCopyWith<$Res> get report {
    return $DashboardReportCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// @nodoc

class ProjectStatementResult extends ReportResult {
  const ProjectStatementResult(this.report) : super._();

  @override
  final ProjectStatement report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectStatementResultCopyWith<ProjectStatementResult> get copyWith =>
      _$ProjectStatementResultCopyWithImpl<ProjectStatementResult>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectStatementResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.projectStatement(report: $report)';
  }
}

/// @nodoc
abstract mixin class $ProjectStatementResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $ProjectStatementResultCopyWith(
    ProjectStatementResult value,
    $Res Function(ProjectStatementResult) _then,
  ) = _$ProjectStatementResultCopyWithImpl;
  @useResult
  $Res call({ProjectStatement report});

  $ProjectStatementCopyWith<$Res> get report;
}

/// @nodoc
class _$ProjectStatementResultCopyWithImpl<$Res>
    implements $ProjectStatementResultCopyWith<$Res> {
  _$ProjectStatementResultCopyWithImpl(this._self, this._then);

  final ProjectStatementResult _self;
  final $Res Function(ProjectStatementResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      ProjectStatementResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as ProjectStatement,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectStatementCopyWith<$Res> get report {
    return $ProjectStatementCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// @nodoc

class VendorStatementResult extends ReportResult {
  const VendorStatementResult(this.report) : super._();

  @override
  final VendorStatement report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorStatementResultCopyWith<VendorStatementResult> get copyWith =>
      _$VendorStatementResultCopyWithImpl<VendorStatementResult>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorStatementResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.vendorStatement(report: $report)';
  }
}

/// @nodoc
abstract mixin class $VendorStatementResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $VendorStatementResultCopyWith(
    VendorStatementResult value,
    $Res Function(VendorStatementResult) _then,
  ) = _$VendorStatementResultCopyWithImpl;
  @useResult
  $Res call({VendorStatement report});

  $VendorStatementCopyWith<$Res> get report;
}

/// @nodoc
class _$VendorStatementResultCopyWithImpl<$Res>
    implements $VendorStatementResultCopyWith<$Res> {
  _$VendorStatementResultCopyWithImpl(this._self, this._then);

  final VendorStatementResult _self;
  final $Res Function(VendorStatementResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      VendorStatementResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as VendorStatement,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VendorStatementCopyWith<$Res> get report {
    return $VendorStatementCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// @nodoc

class PayrollResult extends ReportResult {
  const PayrollResult(this.report) : super._();

  @override
  final PayrollReport report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollResultCopyWith<PayrollResult> get copyWith =>
      _$PayrollResultCopyWithImpl<PayrollResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.payroll(report: $report)';
  }
}

/// @nodoc
abstract mixin class $PayrollResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $PayrollResultCopyWith(
    PayrollResult value,
    $Res Function(PayrollResult) _then,
  ) = _$PayrollResultCopyWithImpl;
  @useResult
  $Res call({PayrollReport report});

  $PayrollReportCopyWith<$Res> get report;
}

/// @nodoc
class _$PayrollResultCopyWithImpl<$Res>
    implements $PayrollResultCopyWith<$Res> {
  _$PayrollResultCopyWithImpl(this._self, this._then);

  final PayrollResult _self;
  final $Res Function(PayrollResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      PayrollResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as PayrollReport,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollReportCopyWith<$Res> get report {
    return $PayrollReportCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// @nodoc

class VehicleResult extends ReportResult {
  const VehicleResult(this.report) : super._();

  @override
  final VehicleReport report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleResultCopyWith<VehicleResult> get copyWith =>
      _$VehicleResultCopyWithImpl<VehicleResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.vehicles(report: $report)';
  }
}

/// @nodoc
abstract mixin class $VehicleResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $VehicleResultCopyWith(
    VehicleResult value,
    $Res Function(VehicleResult) _then,
  ) = _$VehicleResultCopyWithImpl;
  @useResult
  $Res call({VehicleReport report});

  $VehicleReportCopyWith<$Res> get report;
}

/// @nodoc
class _$VehicleResultCopyWithImpl<$Res>
    implements $VehicleResultCopyWith<$Res> {
  _$VehicleResultCopyWithImpl(this._self, this._then);

  final VehicleResult _self;
  final $Res Function(VehicleResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      VehicleResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as VehicleReport,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleReportCopyWith<$Res> get report {
    return $VehicleReportCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// @nodoc

class CashbookResult extends ReportResult {
  const CashbookResult(this.report) : super._();

  @override
  final CashbookReport report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashbookResultCopyWith<CashbookResult> get copyWith =>
      _$CashbookResultCopyWithImpl<CashbookResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashbookResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.cashbook(report: $report)';
  }
}

/// @nodoc
abstract mixin class $CashbookResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $CashbookResultCopyWith(
    CashbookResult value,
    $Res Function(CashbookResult) _then,
  ) = _$CashbookResultCopyWithImpl;
  @useResult
  $Res call({CashbookReport report});

  $CashbookReportCopyWith<$Res> get report;
}

/// @nodoc
class _$CashbookResultCopyWithImpl<$Res>
    implements $CashbookResultCopyWith<$Res> {
  _$CashbookResultCopyWithImpl(this._self, this._then);

  final CashbookResult _self;
  final $Res Function(CashbookResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      CashbookResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as CashbookReport,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashbookReportCopyWith<$Res> get report {
    return $CashbookReportCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}

/// @nodoc

class ProfitLossResult extends ReportResult {
  const ProfitLossResult(this.report) : super._();

  @override
  final ProfitLossReport report;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfitLossResultCopyWith<ProfitLossResult> get copyWith =>
      _$ProfitLossResultCopyWithImpl<ProfitLossResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfitLossResult &&
            (identical(other.report, report) || other.report == report));
  }

  @override
  int get hashCode => Object.hash(runtimeType, report);

  @override
  String toString() {
    return 'ReportResult.profitLoss(report: $report)';
  }
}

/// @nodoc
abstract mixin class $ProfitLossResultCopyWith<$Res>
    implements $ReportResultCopyWith<$Res> {
  factory $ProfitLossResultCopyWith(
    ProfitLossResult value,
    $Res Function(ProfitLossResult) _then,
  ) = _$ProfitLossResultCopyWithImpl;
  @useResult
  $Res call({ProfitLossReport report});

  $ProfitLossReportCopyWith<$Res> get report;
}

/// @nodoc
class _$ProfitLossResultCopyWithImpl<$Res>
    implements $ProfitLossResultCopyWith<$Res> {
  _$ProfitLossResultCopyWithImpl(this._self, this._then);

  final ProfitLossResult _self;
  final $Res Function(ProfitLossResult) _then;

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? report = null}) {
    return _then(
      ProfitLossResult(
        null == report
            ? _self.report
            : report // ignore: cast_nullable_to_non_nullable
                  as ProfitLossReport,
      ),
    );
  }

  /// Create a copy of ReportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProfitLossReportCopyWith<$Res> get report {
    return $ProfitLossReportCopyWith<$Res>(_self.report, (value) {
      return _then(_self.copyWith(report: value));
    });
  }
}
