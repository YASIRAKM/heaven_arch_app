// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollReport {
  ReportMeta get meta;
  List<PayrollReportRow> get rows;
  Decimal get totalRegular;
  Decimal get totalOt;
  Decimal get totalAdvances;
  Decimal get totalDeductions;
  Decimal get totalNet;
  Decimal get totalPaid;
  Decimal get totalPending;

  /// Create a copy of PayrollReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollReportCopyWith<PayrollReport> get copyWith =>
      _$PayrollReportCopyWithImpl<PayrollReport>(
        this as PayrollReport,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollReport &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other.rows, rows) &&
            (identical(other.totalRegular, totalRegular) ||
                other.totalRegular == totalRegular) &&
            (identical(other.totalOt, totalOt) || other.totalOt == totalOt) &&
            (identical(other.totalAdvances, totalAdvances) ||
                other.totalAdvances == totalAdvances) &&
            (identical(other.totalDeductions, totalDeductions) ||
                other.totalDeductions == totalDeductions) &&
            (identical(other.totalNet, totalNet) ||
                other.totalNet == totalNet) &&
            (identical(other.totalPaid, totalPaid) ||
                other.totalPaid == totalPaid) &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    const DeepCollectionEquality().hash(rows),
    totalRegular,
    totalOt,
    totalAdvances,
    totalDeductions,
    totalNet,
    totalPaid,
    totalPending,
  );

  @override
  String toString() {
    return 'PayrollReport(meta: $meta, rows: $rows, totalRegular: $totalRegular, totalOt: $totalOt, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNet: $totalNet, totalPaid: $totalPaid, totalPending: $totalPending)';
  }
}

/// @nodoc
abstract mixin class $PayrollReportCopyWith<$Res> {
  factory $PayrollReportCopyWith(
    PayrollReport value,
    $Res Function(PayrollReport) _then,
  ) = _$PayrollReportCopyWithImpl;
  @useResult
  $Res call({
    ReportMeta meta,
    List<PayrollReportRow> rows,
    Decimal totalRegular,
    Decimal totalOt,
    Decimal totalAdvances,
    Decimal totalDeductions,
    Decimal totalNet,
    Decimal totalPaid,
    Decimal totalPending,
  });

  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$PayrollReportCopyWithImpl<$Res>
    implements $PayrollReportCopyWith<$Res> {
  _$PayrollReportCopyWithImpl(this._self, this._then);

  final PayrollReport _self;
  final $Res Function(PayrollReport) _then;

  /// Create a copy of PayrollReport
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? rows = null,
    Object? totalRegular = null,
    Object? totalOt = null,
    Object? totalAdvances = null,
    Object? totalDeductions = null,
    Object? totalNet = null,
    Object? totalPaid = null,
    Object? totalPending = null,
  }) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        rows: null == rows
            ? _self.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<PayrollReportRow>,
        totalRegular: null == totalRegular
            ? _self.totalRegular
            : totalRegular // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalOt: null == totalOt
            ? _self.totalOt
            : totalOt // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalAdvances: null == totalAdvances
            ? _self.totalAdvances
            : totalAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalDeductions: null == totalDeductions
            ? _self.totalDeductions
            : totalDeductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalNet: null == totalNet
            ? _self.totalNet
            : totalNet // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalPaid: null == totalPaid
            ? _self.totalPaid
            : totalPaid // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalPending: null == totalPending
            ? _self.totalPending
            : totalPending // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }

  /// Create a copy of PayrollReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PayrollReport].
extension PayrollReportPatterns on PayrollReport {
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
    TResult Function(_PayrollReport value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReport() when $default != null:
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
    TResult Function(_PayrollReport value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReport():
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
    TResult? Function(_PayrollReport value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReport() when $default != null:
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
    TResult Function(
      ReportMeta meta,
      List<PayrollReportRow> rows,
      Decimal totalRegular,
      Decimal totalOt,
      Decimal totalAdvances,
      Decimal totalDeductions,
      Decimal totalNet,
      Decimal totalPaid,
      Decimal totalPending,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReport() when $default != null:
        return $default(
          _that.meta,
          _that.rows,
          _that.totalRegular,
          _that.totalOt,
          _that.totalAdvances,
          _that.totalDeductions,
          _that.totalNet,
          _that.totalPaid,
          _that.totalPending,
        );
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
    TResult Function(
      ReportMeta meta,
      List<PayrollReportRow> rows,
      Decimal totalRegular,
      Decimal totalOt,
      Decimal totalAdvances,
      Decimal totalDeductions,
      Decimal totalNet,
      Decimal totalPaid,
      Decimal totalPending,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReport():
        return $default(
          _that.meta,
          _that.rows,
          _that.totalRegular,
          _that.totalOt,
          _that.totalAdvances,
          _that.totalDeductions,
          _that.totalNet,
          _that.totalPaid,
          _that.totalPending,
        );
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
    TResult? Function(
      ReportMeta meta,
      List<PayrollReportRow> rows,
      Decimal totalRegular,
      Decimal totalOt,
      Decimal totalAdvances,
      Decimal totalDeductions,
      Decimal totalNet,
      Decimal totalPaid,
      Decimal totalPending,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReport() when $default != null:
        return $default(
          _that.meta,
          _that.rows,
          _that.totalRegular,
          _that.totalOt,
          _that.totalAdvances,
          _that.totalDeductions,
          _that.totalNet,
          _that.totalPaid,
          _that.totalPending,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollReport implements PayrollReport {
  const _PayrollReport({
    required this.meta,
    required final List<PayrollReportRow> rows,
    required this.totalRegular,
    required this.totalOt,
    required this.totalAdvances,
    required this.totalDeductions,
    required this.totalNet,
    required this.totalPaid,
    required this.totalPending,
  }) : _rows = rows;

  @override
  final ReportMeta meta;
  final List<PayrollReportRow> _rows;
  @override
  List<PayrollReportRow> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  final Decimal totalRegular;
  @override
  final Decimal totalOt;
  @override
  final Decimal totalAdvances;
  @override
  final Decimal totalDeductions;
  @override
  final Decimal totalNet;
  @override
  final Decimal totalPaid;
  @override
  final Decimal totalPending;

  /// Create a copy of PayrollReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollReportCopyWith<_PayrollReport> get copyWith =>
      __$PayrollReportCopyWithImpl<_PayrollReport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollReport &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.totalRegular, totalRegular) ||
                other.totalRegular == totalRegular) &&
            (identical(other.totalOt, totalOt) || other.totalOt == totalOt) &&
            (identical(other.totalAdvances, totalAdvances) ||
                other.totalAdvances == totalAdvances) &&
            (identical(other.totalDeductions, totalDeductions) ||
                other.totalDeductions == totalDeductions) &&
            (identical(other.totalNet, totalNet) ||
                other.totalNet == totalNet) &&
            (identical(other.totalPaid, totalPaid) ||
                other.totalPaid == totalPaid) &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    const DeepCollectionEquality().hash(_rows),
    totalRegular,
    totalOt,
    totalAdvances,
    totalDeductions,
    totalNet,
    totalPaid,
    totalPending,
  );

  @override
  String toString() {
    return 'PayrollReport(meta: $meta, rows: $rows, totalRegular: $totalRegular, totalOt: $totalOt, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNet: $totalNet, totalPaid: $totalPaid, totalPending: $totalPending)';
  }
}

/// @nodoc
abstract mixin class _$PayrollReportCopyWith<$Res>
    implements $PayrollReportCopyWith<$Res> {
  factory _$PayrollReportCopyWith(
    _PayrollReport value,
    $Res Function(_PayrollReport) _then,
  ) = __$PayrollReportCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMeta meta,
    List<PayrollReportRow> rows,
    Decimal totalRegular,
    Decimal totalOt,
    Decimal totalAdvances,
    Decimal totalDeductions,
    Decimal totalNet,
    Decimal totalPaid,
    Decimal totalPending,
  });

  @override
  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$PayrollReportCopyWithImpl<$Res>
    implements _$PayrollReportCopyWith<$Res> {
  __$PayrollReportCopyWithImpl(this._self, this._then);

  final _PayrollReport _self;
  final $Res Function(_PayrollReport) _then;

  /// Create a copy of PayrollReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
    Object? rows = null,
    Object? totalRegular = null,
    Object? totalOt = null,
    Object? totalAdvances = null,
    Object? totalDeductions = null,
    Object? totalNet = null,
    Object? totalPaid = null,
    Object? totalPending = null,
  }) {
    return _then(
      _PayrollReport(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        rows: null == rows
            ? _self._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<PayrollReportRow>,
        totalRegular: null == totalRegular
            ? _self.totalRegular
            : totalRegular // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalOt: null == totalOt
            ? _self.totalOt
            : totalOt // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalAdvances: null == totalAdvances
            ? _self.totalAdvances
            : totalAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalDeductions: null == totalDeductions
            ? _self.totalDeductions
            : totalDeductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalNet: null == totalNet
            ? _self.totalNet
            : totalNet // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalPaid: null == totalPaid
            ? _self.totalPaid
            : totalPaid // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalPending: null == totalPending
            ? _self.totalPending
            : totalPending // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }

  /// Create a copy of PayrollReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$PayrollReportRow {
  String get employeeId;
  String get employeeName;
  int get weeks;
  Decimal get units;
  Decimal get regularPay;
  Decimal get overtimeHours;
  Decimal get overtimeShifts;
  Decimal get otPay;
  Decimal get advances;
  Decimal get deductions;
  Decimal get netPay;
  Decimal get paid;
  Decimal get pending;

  /// Create a copy of PayrollReportRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollReportRowCopyWith<PayrollReportRow> get copyWith =>
      _$PayrollReportRowCopyWithImpl<PayrollReportRow>(
        this as PayrollReportRow,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollReportRow &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.weeks, weeks) || other.weeks == weeks) &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.regularPay, regularPay) ||
                other.regularPay == regularPay) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.otPay, otPay) || other.otPay == otPay) &&
            (identical(other.advances, advances) ||
                other.advances == advances) &&
            (identical(other.deductions, deductions) ||
                other.deductions == deductions) &&
            (identical(other.netPay, netPay) || other.netPay == netPay) &&
            (identical(other.paid, paid) || other.paid == paid) &&
            (identical(other.pending, pending) || other.pending == pending));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    employeeName,
    weeks,
    units,
    regularPay,
    overtimeHours,
    overtimeShifts,
    otPay,
    advances,
    deductions,
    netPay,
    paid,
    pending,
  );

  @override
  String toString() {
    return 'PayrollReportRow(employeeId: $employeeId, employeeName: $employeeName, weeks: $weeks, units: $units, regularPay: $regularPay, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, otPay: $otPay, advances: $advances, deductions: $deductions, netPay: $netPay, paid: $paid, pending: $pending)';
  }
}

/// @nodoc
abstract mixin class $PayrollReportRowCopyWith<$Res> {
  factory $PayrollReportRowCopyWith(
    PayrollReportRow value,
    $Res Function(PayrollReportRow) _then,
  ) = _$PayrollReportRowCopyWithImpl;
  @useResult
  $Res call({
    String employeeId,
    String employeeName,
    int weeks,
    Decimal units,
    Decimal regularPay,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    Decimal otPay,
    Decimal advances,
    Decimal deductions,
    Decimal netPay,
    Decimal paid,
    Decimal pending,
  });
}

/// @nodoc
class _$PayrollReportRowCopyWithImpl<$Res>
    implements $PayrollReportRowCopyWith<$Res> {
  _$PayrollReportRowCopyWithImpl(this._self, this._then);

  final PayrollReportRow _self;
  final $Res Function(PayrollReportRow) _then;

  /// Create a copy of PayrollReportRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
    Object? employeeName = null,
    Object? weeks = null,
    Object? units = null,
    Object? regularPay = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? otPay = null,
    Object? advances = null,
    Object? deductions = null,
    Object? netPay = null,
    Object? paid = null,
    Object? pending = null,
  }) {
    return _then(
      _self.copyWith(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        weeks: null == weeks
            ? _self.weeks
            : weeks // ignore: cast_nullable_to_non_nullable
                  as int,
        units: null == units
            ? _self.units
            : units // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        regularPay: null == regularPay
            ? _self.regularPay
            : regularPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otPay: null == otPay
            ? _self.otPay
            : otPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advances: null == advances
            ? _self.advances
            : advances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        deductions: null == deductions
            ? _self.deductions
            : deductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netPay: null == netPay
            ? _self.netPay
            : netPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        paid: null == paid
            ? _self.paid
            : paid // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        pending: null == pending
            ? _self.pending
            : pending // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollReportRow].
extension PayrollReportRowPatterns on PayrollReportRow {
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
    TResult Function(_PayrollReportRow value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRow() when $default != null:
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
    TResult Function(_PayrollReportRow value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRow():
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
    TResult? Function(_PayrollReportRow value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRow() when $default != null:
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
    TResult Function(
      String employeeId,
      String employeeName,
      int weeks,
      Decimal units,
      Decimal regularPay,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      Decimal otPay,
      Decimal advances,
      Decimal deductions,
      Decimal netPay,
      Decimal paid,
      Decimal pending,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRow() when $default != null:
        return $default(
          _that.employeeId,
          _that.employeeName,
          _that.weeks,
          _that.units,
          _that.regularPay,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.otPay,
          _that.advances,
          _that.deductions,
          _that.netPay,
          _that.paid,
          _that.pending,
        );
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
    TResult Function(
      String employeeId,
      String employeeName,
      int weeks,
      Decimal units,
      Decimal regularPay,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      Decimal otPay,
      Decimal advances,
      Decimal deductions,
      Decimal netPay,
      Decimal paid,
      Decimal pending,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRow():
        return $default(
          _that.employeeId,
          _that.employeeName,
          _that.weeks,
          _that.units,
          _that.regularPay,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.otPay,
          _that.advances,
          _that.deductions,
          _that.netPay,
          _that.paid,
          _that.pending,
        );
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
    TResult? Function(
      String employeeId,
      String employeeName,
      int weeks,
      Decimal units,
      Decimal regularPay,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      Decimal otPay,
      Decimal advances,
      Decimal deductions,
      Decimal netPay,
      Decimal paid,
      Decimal pending,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRow() when $default != null:
        return $default(
          _that.employeeId,
          _that.employeeName,
          _that.weeks,
          _that.units,
          _that.regularPay,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.otPay,
          _that.advances,
          _that.deductions,
          _that.netPay,
          _that.paid,
          _that.pending,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollReportRow implements PayrollReportRow {
  const _PayrollReportRow({
    required this.employeeId,
    required this.employeeName,
    required this.weeks,
    required this.units,
    required this.regularPay,
    required this.overtimeHours,
    required this.overtimeShifts,
    required this.otPay,
    required this.advances,
    required this.deductions,
    required this.netPay,
    required this.paid,
    required this.pending,
  });

  @override
  final String employeeId;
  @override
  final String employeeName;
  @override
  final int weeks;
  @override
  final Decimal units;
  @override
  final Decimal regularPay;
  @override
  final Decimal overtimeHours;
  @override
  final Decimal overtimeShifts;
  @override
  final Decimal otPay;
  @override
  final Decimal advances;
  @override
  final Decimal deductions;
  @override
  final Decimal netPay;
  @override
  final Decimal paid;
  @override
  final Decimal pending;

  /// Create a copy of PayrollReportRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollReportRowCopyWith<_PayrollReportRow> get copyWith =>
      __$PayrollReportRowCopyWithImpl<_PayrollReportRow>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollReportRow &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.weeks, weeks) || other.weeks == weeks) &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.regularPay, regularPay) ||
                other.regularPay == regularPay) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.otPay, otPay) || other.otPay == otPay) &&
            (identical(other.advances, advances) ||
                other.advances == advances) &&
            (identical(other.deductions, deductions) ||
                other.deductions == deductions) &&
            (identical(other.netPay, netPay) || other.netPay == netPay) &&
            (identical(other.paid, paid) || other.paid == paid) &&
            (identical(other.pending, pending) || other.pending == pending));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    employeeName,
    weeks,
    units,
    regularPay,
    overtimeHours,
    overtimeShifts,
    otPay,
    advances,
    deductions,
    netPay,
    paid,
    pending,
  );

  @override
  String toString() {
    return 'PayrollReportRow(employeeId: $employeeId, employeeName: $employeeName, weeks: $weeks, units: $units, regularPay: $regularPay, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, otPay: $otPay, advances: $advances, deductions: $deductions, netPay: $netPay, paid: $paid, pending: $pending)';
  }
}

/// @nodoc
abstract mixin class _$PayrollReportRowCopyWith<$Res>
    implements $PayrollReportRowCopyWith<$Res> {
  factory _$PayrollReportRowCopyWith(
    _PayrollReportRow value,
    $Res Function(_PayrollReportRow) _then,
  ) = __$PayrollReportRowCopyWithImpl;
  @override
  @useResult
  $Res call({
    String employeeId,
    String employeeName,
    int weeks,
    Decimal units,
    Decimal regularPay,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    Decimal otPay,
    Decimal advances,
    Decimal deductions,
    Decimal netPay,
    Decimal paid,
    Decimal pending,
  });
}

/// @nodoc
class __$PayrollReportRowCopyWithImpl<$Res>
    implements _$PayrollReportRowCopyWith<$Res> {
  __$PayrollReportRowCopyWithImpl(this._self, this._then);

  final _PayrollReportRow _self;
  final $Res Function(_PayrollReportRow) _then;

  /// Create a copy of PayrollReportRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? employeeId = null,
    Object? employeeName = null,
    Object? weeks = null,
    Object? units = null,
    Object? regularPay = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? otPay = null,
    Object? advances = null,
    Object? deductions = null,
    Object? netPay = null,
    Object? paid = null,
    Object? pending = null,
  }) {
    return _then(
      _PayrollReportRow(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        weeks: null == weeks
            ? _self.weeks
            : weeks // ignore: cast_nullable_to_non_nullable
                  as int,
        units: null == units
            ? _self.units
            : units // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        regularPay: null == regularPay
            ? _self.regularPay
            : regularPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otPay: null == otPay
            ? _self.otPay
            : otPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        advances: null == advances
            ? _self.advances
            : advances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        deductions: null == deductions
            ? _self.deductions
            : deductions // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netPay: null == netPay
            ? _self.netPay
            : netPay // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        paid: null == paid
            ? _self.paid
            : paid // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        pending: null == pending
            ? _self.pending
            : pending // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
