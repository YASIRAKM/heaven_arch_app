// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fleet_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FleetReportRow {
  String get vehicleId;
  String get vehicleName;
  String get registrationNumber;
  Decimal get income;
  Decimal get totalExpenses;
  Decimal get margin;

  /// Create a copy of FleetReportRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FleetReportRowCopyWith<FleetReportRow> get copyWith =>
      _$FleetReportRowCopyWithImpl<FleetReportRow>(
        this as FleetReportRow,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FleetReportRow &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.vehicleName, vehicleName) ||
                other.vehicleName == vehicleName) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.margin, margin) || other.margin == margin));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    vehicleId,
    vehicleName,
    registrationNumber,
    income,
    totalExpenses,
    margin,
  );

  @override
  String toString() {
    return 'FleetReportRow(vehicleId: $vehicleId, vehicleName: $vehicleName, registrationNumber: $registrationNumber, income: $income, totalExpenses: $totalExpenses, margin: $margin)';
  }
}

/// @nodoc
abstract mixin class $FleetReportRowCopyWith<$Res> {
  factory $FleetReportRowCopyWith(
    FleetReportRow value,
    $Res Function(FleetReportRow) _then,
  ) = _$FleetReportRowCopyWithImpl;
  @useResult
  $Res call({
    String vehicleId,
    String vehicleName,
    String registrationNumber,
    Decimal income,
    Decimal totalExpenses,
    Decimal margin,
  });
}

/// @nodoc
class _$FleetReportRowCopyWithImpl<$Res>
    implements $FleetReportRowCopyWith<$Res> {
  _$FleetReportRowCopyWithImpl(this._self, this._then);

  final FleetReportRow _self;
  final $Res Function(FleetReportRow) _then;

  /// Create a copy of FleetReportRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vehicleId = null,
    Object? vehicleName = null,
    Object? registrationNumber = null,
    Object? income = null,
    Object? totalExpenses = null,
    Object? margin = null,
  }) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleName: null == vehicleName
            ? _self.vehicleName
            : vehicleName // ignore: cast_nullable_to_non_nullable
                  as String,
        registrationNumber: null == registrationNumber
            ? _self.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        income: null == income
            ? _self.income
            : income // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        margin: null == margin
            ? _self.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [FleetReportRow].
extension FleetReportRowPatterns on FleetReportRow {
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
    TResult Function(_FleetReportRow value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetReportRow() when $default != null:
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
    TResult Function(_FleetReportRow value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReportRow():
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
    TResult? Function(_FleetReportRow value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReportRow() when $default != null:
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
      String vehicleId,
      String vehicleName,
      String registrationNumber,
      Decimal income,
      Decimal totalExpenses,
      Decimal margin,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetReportRow() when $default != null:
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.registrationNumber,
          _that.income,
          _that.totalExpenses,
          _that.margin,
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
      String vehicleId,
      String vehicleName,
      String registrationNumber,
      Decimal income,
      Decimal totalExpenses,
      Decimal margin,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReportRow():
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.registrationNumber,
          _that.income,
          _that.totalExpenses,
          _that.margin,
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
      String vehicleId,
      String vehicleName,
      String registrationNumber,
      Decimal income,
      Decimal totalExpenses,
      Decimal margin,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReportRow() when $default != null:
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.registrationNumber,
          _that.income,
          _that.totalExpenses,
          _that.margin,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FleetReportRow implements FleetReportRow {
  const _FleetReportRow({
    required this.vehicleId,
    required this.vehicleName,
    required this.registrationNumber,
    required this.income,
    required this.totalExpenses,
    required this.margin,
  });

  @override
  final String vehicleId;
  @override
  final String vehicleName;
  @override
  final String registrationNumber;
  @override
  final Decimal income;
  @override
  final Decimal totalExpenses;
  @override
  final Decimal margin;

  /// Create a copy of FleetReportRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FleetReportRowCopyWith<_FleetReportRow> get copyWith =>
      __$FleetReportRowCopyWithImpl<_FleetReportRow>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FleetReportRow &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.vehicleName, vehicleName) ||
                other.vehicleName == vehicleName) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.margin, margin) || other.margin == margin));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    vehicleId,
    vehicleName,
    registrationNumber,
    income,
    totalExpenses,
    margin,
  );

  @override
  String toString() {
    return 'FleetReportRow(vehicleId: $vehicleId, vehicleName: $vehicleName, registrationNumber: $registrationNumber, income: $income, totalExpenses: $totalExpenses, margin: $margin)';
  }
}

/// @nodoc
abstract mixin class _$FleetReportRowCopyWith<$Res>
    implements $FleetReportRowCopyWith<$Res> {
  factory _$FleetReportRowCopyWith(
    _FleetReportRow value,
    $Res Function(_FleetReportRow) _then,
  ) = __$FleetReportRowCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vehicleId,
    String vehicleName,
    String registrationNumber,
    Decimal income,
    Decimal totalExpenses,
    Decimal margin,
  });
}

/// @nodoc
class __$FleetReportRowCopyWithImpl<$Res>
    implements _$FleetReportRowCopyWith<$Res> {
  __$FleetReportRowCopyWithImpl(this._self, this._then);

  final _FleetReportRow _self;
  final $Res Function(_FleetReportRow) _then;

  /// Create a copy of FleetReportRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vehicleId = null,
    Object? vehicleName = null,
    Object? registrationNumber = null,
    Object? income = null,
    Object? totalExpenses = null,
    Object? margin = null,
  }) {
    return _then(
      _FleetReportRow(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleName: null == vehicleName
            ? _self.vehicleName
            : vehicleName // ignore: cast_nullable_to_non_nullable
                  as String,
        registrationNumber: null == registrationNumber
            ? _self.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        income: null == income
            ? _self.income
            : income // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        margin: null == margin
            ? _self.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// @nodoc
mixin _$FleetReport {
  DateTime get from;
  DateTime get to;
  List<FleetReportRow> get rows;
  Decimal get totalIncome;
  Decimal get totalExpenses;
  Decimal get totalMargin;

  /// Create a copy of FleetReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FleetReportCopyWith<FleetReport> get copyWith =>
      _$FleetReportCopyWithImpl<FleetReport>(this as FleetReport, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FleetReport &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            const DeepCollectionEquality().equals(other.rows, rows) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.totalMargin, totalMargin) ||
                other.totalMargin == totalMargin));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    const DeepCollectionEquality().hash(rows),
    totalIncome,
    totalExpenses,
    totalMargin,
  );

  @override
  String toString() {
    return 'FleetReport(from: $from, to: $to, rows: $rows, totalIncome: $totalIncome, totalExpenses: $totalExpenses, totalMargin: $totalMargin)';
  }
}

/// @nodoc
abstract mixin class $FleetReportCopyWith<$Res> {
  factory $FleetReportCopyWith(
    FleetReport value,
    $Res Function(FleetReport) _then,
  ) = _$FleetReportCopyWithImpl;
  @useResult
  $Res call({
    DateTime from,
    DateTime to,
    List<FleetReportRow> rows,
    Decimal totalIncome,
    Decimal totalExpenses,
    Decimal totalMargin,
  });
}

/// @nodoc
class _$FleetReportCopyWithImpl<$Res> implements $FleetReportCopyWith<$Res> {
  _$FleetReportCopyWithImpl(this._self, this._then);

  final FleetReport _self;
  final $Res Function(FleetReport) _then;

  /// Create a copy of FleetReport
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? rows = null,
    Object? totalIncome = null,
    Object? totalExpenses = null,
    Object? totalMargin = null,
  }) {
    return _then(
      _self.copyWith(
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        rows: null == rows
            ? _self.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<FleetReportRow>,
        totalIncome: null == totalIncome
            ? _self.totalIncome
            : totalIncome // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMargin: null == totalMargin
            ? _self.totalMargin
            : totalMargin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [FleetReport].
extension FleetReportPatterns on FleetReport {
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
    TResult Function(_FleetReport value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetReport() when $default != null:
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
    TResult Function(_FleetReport value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReport():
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
    TResult? Function(_FleetReport value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReport() when $default != null:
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
      DateTime from,
      DateTime to,
      List<FleetReportRow> rows,
      Decimal totalIncome,
      Decimal totalExpenses,
      Decimal totalMargin,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetReport() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.rows,
          _that.totalIncome,
          _that.totalExpenses,
          _that.totalMargin,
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
      DateTime from,
      DateTime to,
      List<FleetReportRow> rows,
      Decimal totalIncome,
      Decimal totalExpenses,
      Decimal totalMargin,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReport():
        return $default(
          _that.from,
          _that.to,
          _that.rows,
          _that.totalIncome,
          _that.totalExpenses,
          _that.totalMargin,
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
      DateTime from,
      DateTime to,
      List<FleetReportRow> rows,
      Decimal totalIncome,
      Decimal totalExpenses,
      Decimal totalMargin,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetReport() when $default != null:
        return $default(
          _that.from,
          _that.to,
          _that.rows,
          _that.totalIncome,
          _that.totalExpenses,
          _that.totalMargin,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FleetReport implements FleetReport {
  const _FleetReport({
    required this.from,
    required this.to,
    required final List<FleetReportRow> rows,
    required this.totalIncome,
    required this.totalExpenses,
    required this.totalMargin,
  }) : _rows = rows;

  @override
  final DateTime from;
  @override
  final DateTime to;
  final List<FleetReportRow> _rows;
  @override
  List<FleetReportRow> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  final Decimal totalIncome;
  @override
  final Decimal totalExpenses;
  @override
  final Decimal totalMargin;

  /// Create a copy of FleetReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FleetReportCopyWith<_FleetReport> get copyWith =>
      __$FleetReportCopyWithImpl<_FleetReport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FleetReport &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.totalMargin, totalMargin) ||
                other.totalMargin == totalMargin));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    from,
    to,
    const DeepCollectionEquality().hash(_rows),
    totalIncome,
    totalExpenses,
    totalMargin,
  );

  @override
  String toString() {
    return 'FleetReport(from: $from, to: $to, rows: $rows, totalIncome: $totalIncome, totalExpenses: $totalExpenses, totalMargin: $totalMargin)';
  }
}

/// @nodoc
abstract mixin class _$FleetReportCopyWith<$Res>
    implements $FleetReportCopyWith<$Res> {
  factory _$FleetReportCopyWith(
    _FleetReport value,
    $Res Function(_FleetReport) _then,
  ) = __$FleetReportCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime from,
    DateTime to,
    List<FleetReportRow> rows,
    Decimal totalIncome,
    Decimal totalExpenses,
    Decimal totalMargin,
  });
}

/// @nodoc
class __$FleetReportCopyWithImpl<$Res> implements _$FleetReportCopyWith<$Res> {
  __$FleetReportCopyWithImpl(this._self, this._then);

  final _FleetReport _self;
  final $Res Function(_FleetReport) _then;

  /// Create a copy of FleetReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? rows = null,
    Object? totalIncome = null,
    Object? totalExpenses = null,
    Object? totalMargin = null,
  }) {
    return _then(
      _FleetReport(
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        rows: null == rows
            ? _self._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<FleetReportRow>,
        totalIncome: null == totalIncome
            ? _self.totalIncome
            : totalIncome // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMargin: null == totalMargin
            ? _self.totalMargin
            : totalMargin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
