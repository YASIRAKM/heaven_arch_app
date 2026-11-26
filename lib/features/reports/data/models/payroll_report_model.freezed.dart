// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollReportModel {
  ReportMetaModel get meta;
  List<PayrollReportRowModel> get rows;
  @DecimalConverter()
  Decimal get totalRegular;
  @DecimalConverter()
  Decimal get totalOt;
  @DecimalConverter()
  Decimal get totalAdvances;
  @DecimalConverter()
  Decimal get totalDeductions;
  @DecimalConverter()
  Decimal get totalNet;
  @DecimalConverter()
  Decimal get totalPaid;
  @DecimalConverter()
  Decimal get totalPending;

  /// Create a copy of PayrollReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollReportModelCopyWith<PayrollReportModel> get copyWith =>
      _$PayrollReportModelCopyWithImpl<PayrollReportModel>(
        this as PayrollReportModel,
        _$identity,
      );

  /// Serializes this PayrollReportModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollReportModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'PayrollReportModel(meta: $meta, rows: $rows, totalRegular: $totalRegular, totalOt: $totalOt, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNet: $totalNet, totalPaid: $totalPaid, totalPending: $totalPending)';
  }
}

/// @nodoc
abstract mixin class $PayrollReportModelCopyWith<$Res> {
  factory $PayrollReportModelCopyWith(
    PayrollReportModel value,
    $Res Function(PayrollReportModel) _then,
  ) = _$PayrollReportModelCopyWithImpl;
  @useResult
  $Res call({
    ReportMetaModel meta,
    List<PayrollReportRowModel> rows,
    @DecimalConverter() Decimal totalRegular,
    @DecimalConverter() Decimal totalOt,
    @DecimalConverter() Decimal totalAdvances,
    @DecimalConverter() Decimal totalDeductions,
    @DecimalConverter() Decimal totalNet,
    @DecimalConverter() Decimal totalPaid,
    @DecimalConverter() Decimal totalPending,
  });

  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$PayrollReportModelCopyWithImpl<$Res>
    implements $PayrollReportModelCopyWith<$Res> {
  _$PayrollReportModelCopyWithImpl(this._self, this._then);

  final PayrollReportModel _self;
  final $Res Function(PayrollReportModel) _then;

  /// Create a copy of PayrollReportModel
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
                  as ReportMetaModel,
        rows: null == rows
            ? _self.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<PayrollReportRowModel>,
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

  /// Create a copy of PayrollReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PayrollReportModel].
extension PayrollReportModelPatterns on PayrollReportModel {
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
    TResult Function(_PayrollReportModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReportModel() when $default != null:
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
    TResult Function(_PayrollReportModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportModel():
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
    TResult? Function(_PayrollReportModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportModel() when $default != null:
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
      ReportMetaModel meta,
      List<PayrollReportRowModel> rows,
      @DecimalConverter() Decimal totalRegular,
      @DecimalConverter() Decimal totalOt,
      @DecimalConverter() Decimal totalAdvances,
      @DecimalConverter() Decimal totalDeductions,
      @DecimalConverter() Decimal totalNet,
      @DecimalConverter() Decimal totalPaid,
      @DecimalConverter() Decimal totalPending,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReportModel() when $default != null:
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
      ReportMetaModel meta,
      List<PayrollReportRowModel> rows,
      @DecimalConverter() Decimal totalRegular,
      @DecimalConverter() Decimal totalOt,
      @DecimalConverter() Decimal totalAdvances,
      @DecimalConverter() Decimal totalDeductions,
      @DecimalConverter() Decimal totalNet,
      @DecimalConverter() Decimal totalPaid,
      @DecimalConverter() Decimal totalPending,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportModel():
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
      ReportMetaModel meta,
      List<PayrollReportRowModel> rows,
      @DecimalConverter() Decimal totalRegular,
      @DecimalConverter() Decimal totalOt,
      @DecimalConverter() Decimal totalAdvances,
      @DecimalConverter() Decimal totalDeductions,
      @DecimalConverter() Decimal totalNet,
      @DecimalConverter() Decimal totalPaid,
      @DecimalConverter() Decimal totalPending,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportModel() when $default != null:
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
@JsonSerializable()
class _PayrollReportModel extends PayrollReportModel {
  const _PayrollReportModel({
    required this.meta,
    required final List<PayrollReportRowModel> rows,
    @DecimalConverter() required this.totalRegular,
    @DecimalConverter() required this.totalOt,
    @DecimalConverter() required this.totalAdvances,
    @DecimalConverter() required this.totalDeductions,
    @DecimalConverter() required this.totalNet,
    @DecimalConverter() required this.totalPaid,
    @DecimalConverter() required this.totalPending,
  }) : _rows = rows,
       super._();
  factory _PayrollReportModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollReportModelFromJson(json);

  @override
  final ReportMetaModel meta;
  final List<PayrollReportRowModel> _rows;
  @override
  List<PayrollReportRowModel> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  @DecimalConverter()
  final Decimal totalRegular;
  @override
  @DecimalConverter()
  final Decimal totalOt;
  @override
  @DecimalConverter()
  final Decimal totalAdvances;
  @override
  @DecimalConverter()
  final Decimal totalDeductions;
  @override
  @DecimalConverter()
  final Decimal totalNet;
  @override
  @DecimalConverter()
  final Decimal totalPaid;
  @override
  @DecimalConverter()
  final Decimal totalPending;

  /// Create a copy of PayrollReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollReportModelCopyWith<_PayrollReportModel> get copyWith =>
      __$PayrollReportModelCopyWithImpl<_PayrollReportModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollReportModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollReportModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'PayrollReportModel(meta: $meta, rows: $rows, totalRegular: $totalRegular, totalOt: $totalOt, totalAdvances: $totalAdvances, totalDeductions: $totalDeductions, totalNet: $totalNet, totalPaid: $totalPaid, totalPending: $totalPending)';
  }
}

/// @nodoc
abstract mixin class _$PayrollReportModelCopyWith<$Res>
    implements $PayrollReportModelCopyWith<$Res> {
  factory _$PayrollReportModelCopyWith(
    _PayrollReportModel value,
    $Res Function(_PayrollReportModel) _then,
  ) = __$PayrollReportModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMetaModel meta,
    List<PayrollReportRowModel> rows,
    @DecimalConverter() Decimal totalRegular,
    @DecimalConverter() Decimal totalOt,
    @DecimalConverter() Decimal totalAdvances,
    @DecimalConverter() Decimal totalDeductions,
    @DecimalConverter() Decimal totalNet,
    @DecimalConverter() Decimal totalPaid,
    @DecimalConverter() Decimal totalPending,
  });

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$PayrollReportModelCopyWithImpl<$Res>
    implements _$PayrollReportModelCopyWith<$Res> {
  __$PayrollReportModelCopyWithImpl(this._self, this._then);

  final _PayrollReportModel _self;
  final $Res Function(_PayrollReportModel) _then;

  /// Create a copy of PayrollReportModel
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
      _PayrollReportModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        rows: null == rows
            ? _self._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<PayrollReportRowModel>,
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

  /// Create a copy of PayrollReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$PayrollReportRowModel {
  String get employeeId;
  String get employeeName;
  int get weeks;
  @DecimalConverter()
  Decimal get units;
  @DecimalConverter()
  Decimal get regularPay;
  @DecimalConverter()
  Decimal get overtimeHours;
  @DecimalConverter()
  Decimal get overtimeShifts;
  @DecimalConverter()
  Decimal get otPay;
  @DecimalConverter()
  Decimal get advances;
  @DecimalConverter()
  Decimal get deductions;
  @DecimalConverter()
  Decimal get netPay;
  @DecimalConverter()
  Decimal get paid;
  @DecimalConverter()
  Decimal get pending;

  /// Create a copy of PayrollReportRowModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollReportRowModelCopyWith<PayrollReportRowModel> get copyWith =>
      _$PayrollReportRowModelCopyWithImpl<PayrollReportRowModel>(
        this as PayrollReportRowModel,
        _$identity,
      );

  /// Serializes this PayrollReportRowModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollReportRowModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'PayrollReportRowModel(employeeId: $employeeId, employeeName: $employeeName, weeks: $weeks, units: $units, regularPay: $regularPay, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, otPay: $otPay, advances: $advances, deductions: $deductions, netPay: $netPay, paid: $paid, pending: $pending)';
  }
}

/// @nodoc
abstract mixin class $PayrollReportRowModelCopyWith<$Res> {
  factory $PayrollReportRowModelCopyWith(
    PayrollReportRowModel value,
    $Res Function(PayrollReportRowModel) _then,
  ) = _$PayrollReportRowModelCopyWithImpl;
  @useResult
  $Res call({
    String employeeId,
    String employeeName,
    int weeks,
    @DecimalConverter() Decimal units,
    @DecimalConverter() Decimal regularPay,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    @DecimalConverter() Decimal otPay,
    @DecimalConverter() Decimal advances,
    @DecimalConverter() Decimal deductions,
    @DecimalConverter() Decimal netPay,
    @DecimalConverter() Decimal paid,
    @DecimalConverter() Decimal pending,
  });
}

/// @nodoc
class _$PayrollReportRowModelCopyWithImpl<$Res>
    implements $PayrollReportRowModelCopyWith<$Res> {
  _$PayrollReportRowModelCopyWithImpl(this._self, this._then);

  final PayrollReportRowModel _self;
  final $Res Function(PayrollReportRowModel) _then;

  /// Create a copy of PayrollReportRowModel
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

/// Adds pattern-matching-related methods to [PayrollReportRowModel].
extension PayrollReportRowModelPatterns on PayrollReportRowModel {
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
    TResult Function(_PayrollReportRowModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRowModel() when $default != null:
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
    TResult Function(_PayrollReportRowModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRowModel():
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
    TResult? Function(_PayrollReportRowModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRowModel() when $default != null:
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
      @DecimalConverter() Decimal units,
      @DecimalConverter() Decimal regularPay,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal otPay,
      @DecimalConverter() Decimal advances,
      @DecimalConverter() Decimal deductions,
      @DecimalConverter() Decimal netPay,
      @DecimalConverter() Decimal paid,
      @DecimalConverter() Decimal pending,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRowModel() when $default != null:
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
      @DecimalConverter() Decimal units,
      @DecimalConverter() Decimal regularPay,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal otPay,
      @DecimalConverter() Decimal advances,
      @DecimalConverter() Decimal deductions,
      @DecimalConverter() Decimal netPay,
      @DecimalConverter() Decimal paid,
      @DecimalConverter() Decimal pending,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRowModel():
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
      @DecimalConverter() Decimal units,
      @DecimalConverter() Decimal regularPay,
      @DecimalConverter() Decimal overtimeHours,
      @DecimalConverter() Decimal overtimeShifts,
      @DecimalConverter() Decimal otPay,
      @DecimalConverter() Decimal advances,
      @DecimalConverter() Decimal deductions,
      @DecimalConverter() Decimal netPay,
      @DecimalConverter() Decimal paid,
      @DecimalConverter() Decimal pending,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollReportRowModel() when $default != null:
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
@JsonSerializable()
class _PayrollReportRowModel extends PayrollReportRowModel {
  const _PayrollReportRowModel({
    required this.employeeId,
    required this.employeeName,
    required this.weeks,
    @DecimalConverter() required this.units,
    @DecimalConverter() required this.regularPay,
    @DecimalConverter() required this.overtimeHours,
    @DecimalConverter() required this.overtimeShifts,
    @DecimalConverter() required this.otPay,
    @DecimalConverter() required this.advances,
    @DecimalConverter() required this.deductions,
    @DecimalConverter() required this.netPay,
    @DecimalConverter() required this.paid,
    @DecimalConverter() required this.pending,
  }) : super._();
  factory _PayrollReportRowModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollReportRowModelFromJson(json);

  @override
  final String employeeId;
  @override
  final String employeeName;
  @override
  final int weeks;
  @override
  @DecimalConverter()
  final Decimal units;
  @override
  @DecimalConverter()
  final Decimal regularPay;
  @override
  @DecimalConverter()
  final Decimal overtimeHours;
  @override
  @DecimalConverter()
  final Decimal overtimeShifts;
  @override
  @DecimalConverter()
  final Decimal otPay;
  @override
  @DecimalConverter()
  final Decimal advances;
  @override
  @DecimalConverter()
  final Decimal deductions;
  @override
  @DecimalConverter()
  final Decimal netPay;
  @override
  @DecimalConverter()
  final Decimal paid;
  @override
  @DecimalConverter()
  final Decimal pending;

  /// Create a copy of PayrollReportRowModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollReportRowModelCopyWith<_PayrollReportRowModel> get copyWith =>
      __$PayrollReportRowModelCopyWithImpl<_PayrollReportRowModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollReportRowModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollReportRowModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'PayrollReportRowModel(employeeId: $employeeId, employeeName: $employeeName, weeks: $weeks, units: $units, regularPay: $regularPay, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, otPay: $otPay, advances: $advances, deductions: $deductions, netPay: $netPay, paid: $paid, pending: $pending)';
  }
}

/// @nodoc
abstract mixin class _$PayrollReportRowModelCopyWith<$Res>
    implements $PayrollReportRowModelCopyWith<$Res> {
  factory _$PayrollReportRowModelCopyWith(
    _PayrollReportRowModel value,
    $Res Function(_PayrollReportRowModel) _then,
  ) = __$PayrollReportRowModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String employeeId,
    String employeeName,
    int weeks,
    @DecimalConverter() Decimal units,
    @DecimalConverter() Decimal regularPay,
    @DecimalConverter() Decimal overtimeHours,
    @DecimalConverter() Decimal overtimeShifts,
    @DecimalConverter() Decimal otPay,
    @DecimalConverter() Decimal advances,
    @DecimalConverter() Decimal deductions,
    @DecimalConverter() Decimal netPay,
    @DecimalConverter() Decimal paid,
    @DecimalConverter() Decimal pending,
  });
}

/// @nodoc
class __$PayrollReportRowModelCopyWithImpl<$Res>
    implements _$PayrollReportRowModelCopyWith<$Res> {
  __$PayrollReportRowModelCopyWithImpl(this._self, this._then);

  final _PayrollReportRowModel _self;
  final $Res Function(_PayrollReportRowModel) _then;

  /// Create a copy of PayrollReportRowModel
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
      _PayrollReportRowModel(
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
