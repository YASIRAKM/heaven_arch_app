// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_matrix.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceMatrixRow {
  String get employeeId;
  String get employeeName;
  List<AttendanceRecord?> get cells;
  Decimal get units;
  Decimal get overtimeHours;
  Decimal get overtimeShifts;

  /// Create a copy of AttendanceMatrixRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceMatrixRowCopyWith<AttendanceMatrixRow> get copyWith =>
      _$AttendanceMatrixRowCopyWithImpl<AttendanceMatrixRow>(
        this as AttendanceMatrixRow,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceMatrixRow &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            const DeepCollectionEquality().equals(other.cells, cells) &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    employeeName,
    const DeepCollectionEquality().hash(cells),
    units,
    overtimeHours,
    overtimeShifts,
  );

  @override
  String toString() {
    return 'AttendanceMatrixRow(employeeId: $employeeId, employeeName: $employeeName, cells: $cells, units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts)';
  }
}

/// @nodoc
abstract mixin class $AttendanceMatrixRowCopyWith<$Res> {
  factory $AttendanceMatrixRowCopyWith(
    AttendanceMatrixRow value,
    $Res Function(AttendanceMatrixRow) _then,
  ) = _$AttendanceMatrixRowCopyWithImpl;
  @useResult
  $Res call({
    String employeeId,
    String employeeName,
    List<AttendanceRecord?> cells,
    Decimal units,
    Decimal overtimeHours,
    Decimal overtimeShifts,
  });
}

/// @nodoc
class _$AttendanceMatrixRowCopyWithImpl<$Res>
    implements $AttendanceMatrixRowCopyWith<$Res> {
  _$AttendanceMatrixRowCopyWithImpl(this._self, this._then);

  final AttendanceMatrixRow _self;
  final $Res Function(AttendanceMatrixRow) _then;

  /// Create a copy of AttendanceMatrixRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? employeeId = null,
    Object? employeeName = null,
    Object? cells = null,
    Object? units = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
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
        cells: null == cells
            ? _self.cells
            : cells // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecord?>,
        units: null == units
            ? _self.units
            : units // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceMatrixRow].
extension AttendanceMatrixRowPatterns on AttendanceMatrixRow {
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
    TResult Function(_AttendanceMatrixRow value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrixRow() when $default != null:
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
    TResult Function(_AttendanceMatrixRow value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrixRow():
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
    TResult? Function(_AttendanceMatrixRow value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrixRow() when $default != null:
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
      List<AttendanceRecord?> cells,
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrixRow() when $default != null:
        return $default(
          _that.employeeId,
          _that.employeeName,
          _that.cells,
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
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
      List<AttendanceRecord?> cells,
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrixRow():
        return $default(
          _that.employeeId,
          _that.employeeName,
          _that.cells,
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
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
      List<AttendanceRecord?> cells,
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrixRow() when $default != null:
        return $default(
          _that.employeeId,
          _that.employeeName,
          _that.cells,
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceMatrixRow extends AttendanceMatrixRow {
  const _AttendanceMatrixRow({
    required this.employeeId,
    required this.employeeName,
    required final List<AttendanceRecord?> cells,
    required this.units,
    required this.overtimeHours,
    required this.overtimeShifts,
  }) : _cells = cells,
       super._();

  @override
  final String employeeId;
  @override
  final String employeeName;
  final List<AttendanceRecord?> _cells;
  @override
  List<AttendanceRecord?> get cells {
    if (_cells is EqualUnmodifiableListView) return _cells;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cells);
  }

  @override
  final Decimal units;
  @override
  final Decimal overtimeHours;
  @override
  final Decimal overtimeShifts;

  /// Create a copy of AttendanceMatrixRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceMatrixRowCopyWith<_AttendanceMatrixRow> get copyWith =>
      __$AttendanceMatrixRowCopyWithImpl<_AttendanceMatrixRow>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceMatrixRow &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            const DeepCollectionEquality().equals(other._cells, _cells) &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    employeeId,
    employeeName,
    const DeepCollectionEquality().hash(_cells),
    units,
    overtimeHours,
    overtimeShifts,
  );

  @override
  String toString() {
    return 'AttendanceMatrixRow(employeeId: $employeeId, employeeName: $employeeName, cells: $cells, units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceMatrixRowCopyWith<$Res>
    implements $AttendanceMatrixRowCopyWith<$Res> {
  factory _$AttendanceMatrixRowCopyWith(
    _AttendanceMatrixRow value,
    $Res Function(_AttendanceMatrixRow) _then,
  ) = __$AttendanceMatrixRowCopyWithImpl;
  @override
  @useResult
  $Res call({
    String employeeId,
    String employeeName,
    List<AttendanceRecord?> cells,
    Decimal units,
    Decimal overtimeHours,
    Decimal overtimeShifts,
  });
}

/// @nodoc
class __$AttendanceMatrixRowCopyWithImpl<$Res>
    implements _$AttendanceMatrixRowCopyWith<$Res> {
  __$AttendanceMatrixRowCopyWithImpl(this._self, this._then);

  final _AttendanceMatrixRow _self;
  final $Res Function(_AttendanceMatrixRow) _then;

  /// Create a copy of AttendanceMatrixRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? employeeId = null,
    Object? employeeName = null,
    Object? cells = null,
    Object? units = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
  }) {
    return _then(
      _AttendanceMatrixRow(
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        cells: null == cells
            ? _self._cells
            : cells // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRecord?>,
        units: null == units
            ? _self.units
            : units // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// @nodoc
mixin _$AttendanceMatrix {
  List<DateTime> get days;
  List<AttendanceMatrixRow> get rows;

  /// Sum of payable units per day, in the order of [days].
  List<Decimal> get dayUnits;
  Decimal get totalUnits;

  /// False when the period had more rows than were read.
  bool get isComplete;
  int get totalCount;

  /// Create a copy of AttendanceMatrix
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceMatrixCopyWith<AttendanceMatrix> get copyWith =>
      _$AttendanceMatrixCopyWithImpl<AttendanceMatrix>(
        this as AttendanceMatrix,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceMatrix &&
            const DeepCollectionEquality().equals(other.days, days) &&
            const DeepCollectionEquality().equals(other.rows, rows) &&
            const DeepCollectionEquality().equals(other.dayUnits, dayUnits) &&
            (identical(other.totalUnits, totalUnits) ||
                other.totalUnits == totalUnits) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(days),
    const DeepCollectionEquality().hash(rows),
    const DeepCollectionEquality().hash(dayUnits),
    totalUnits,
    isComplete,
    totalCount,
  );

  @override
  String toString() {
    return 'AttendanceMatrix(days: $days, rows: $rows, dayUnits: $dayUnits, totalUnits: $totalUnits, isComplete: $isComplete, totalCount: $totalCount)';
  }
}

/// @nodoc
abstract mixin class $AttendanceMatrixCopyWith<$Res> {
  factory $AttendanceMatrixCopyWith(
    AttendanceMatrix value,
    $Res Function(AttendanceMatrix) _then,
  ) = _$AttendanceMatrixCopyWithImpl;
  @useResult
  $Res call({
    List<DateTime> days,
    List<AttendanceMatrixRow> rows,
    List<Decimal> dayUnits,
    Decimal totalUnits,
    bool isComplete,
    int totalCount,
  });
}

/// @nodoc
class _$AttendanceMatrixCopyWithImpl<$Res>
    implements $AttendanceMatrixCopyWith<$Res> {
  _$AttendanceMatrixCopyWithImpl(this._self, this._then);

  final AttendanceMatrix _self;
  final $Res Function(AttendanceMatrix) _then;

  /// Create a copy of AttendanceMatrix
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? days = null,
    Object? rows = null,
    Object? dayUnits = null,
    Object? totalUnits = null,
    Object? isComplete = null,
    Object? totalCount = null,
  }) {
    return _then(
      _self.copyWith(
        days: null == days
            ? _self.days
            : days // ignore: cast_nullable_to_non_nullable
                  as List<DateTime>,
        rows: null == rows
            ? _self.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceMatrixRow>,
        dayUnits: null == dayUnits
            ? _self.dayUnits
            : dayUnits // ignore: cast_nullable_to_non_nullable
                  as List<Decimal>,
        totalUnits: null == totalUnits
            ? _self.totalUnits
            : totalUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        isComplete: null == isComplete
            ? _self.isComplete
            : isComplete // ignore: cast_nullable_to_non_nullable
                  as bool,
        totalCount: null == totalCount
            ? _self.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceMatrix].
extension AttendanceMatrixPatterns on AttendanceMatrix {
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
    TResult Function(_AttendanceMatrix value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrix() when $default != null:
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
    TResult Function(_AttendanceMatrix value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrix():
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
    TResult? Function(_AttendanceMatrix value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrix() when $default != null:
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
      List<DateTime> days,
      List<AttendanceMatrixRow> rows,
      List<Decimal> dayUnits,
      Decimal totalUnits,
      bool isComplete,
      int totalCount,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrix() when $default != null:
        return $default(
          _that.days,
          _that.rows,
          _that.dayUnits,
          _that.totalUnits,
          _that.isComplete,
          _that.totalCount,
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
      List<DateTime> days,
      List<AttendanceMatrixRow> rows,
      List<Decimal> dayUnits,
      Decimal totalUnits,
      bool isComplete,
      int totalCount,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrix():
        return $default(
          _that.days,
          _that.rows,
          _that.dayUnits,
          _that.totalUnits,
          _that.isComplete,
          _that.totalCount,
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
      List<DateTime> days,
      List<AttendanceMatrixRow> rows,
      List<Decimal> dayUnits,
      Decimal totalUnits,
      bool isComplete,
      int totalCount,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceMatrix() when $default != null:
        return $default(
          _that.days,
          _that.rows,
          _that.dayUnits,
          _that.totalUnits,
          _that.isComplete,
          _that.totalCount,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceMatrix extends AttendanceMatrix {
  const _AttendanceMatrix({
    required final List<DateTime> days,
    required final List<AttendanceMatrixRow> rows,
    required final List<Decimal> dayUnits,
    required this.totalUnits,
    required this.isComplete,
    required this.totalCount,
  }) : _days = days,
       _rows = rows,
       _dayUnits = dayUnits,
       super._();

  final List<DateTime> _days;
  @override
  List<DateTime> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  final List<AttendanceMatrixRow> _rows;
  @override
  List<AttendanceMatrixRow> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  /// Sum of payable units per day, in the order of [days].
  final List<Decimal> _dayUnits;

  /// Sum of payable units per day, in the order of [days].
  @override
  List<Decimal> get dayUnits {
    if (_dayUnits is EqualUnmodifiableListView) return _dayUnits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dayUnits);
  }

  @override
  final Decimal totalUnits;

  /// False when the period had more rows than were read.
  @override
  final bool isComplete;
  @override
  final int totalCount;

  /// Create a copy of AttendanceMatrix
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceMatrixCopyWith<_AttendanceMatrix> get copyWith =>
      __$AttendanceMatrixCopyWithImpl<_AttendanceMatrix>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceMatrix &&
            const DeepCollectionEquality().equals(other._days, _days) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            const DeepCollectionEquality().equals(other._dayUnits, _dayUnits) &&
            (identical(other.totalUnits, totalUnits) ||
                other.totalUnits == totalUnits) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_days),
    const DeepCollectionEquality().hash(_rows),
    const DeepCollectionEquality().hash(_dayUnits),
    totalUnits,
    isComplete,
    totalCount,
  );

  @override
  String toString() {
    return 'AttendanceMatrix(days: $days, rows: $rows, dayUnits: $dayUnits, totalUnits: $totalUnits, isComplete: $isComplete, totalCount: $totalCount)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceMatrixCopyWith<$Res>
    implements $AttendanceMatrixCopyWith<$Res> {
  factory _$AttendanceMatrixCopyWith(
    _AttendanceMatrix value,
    $Res Function(_AttendanceMatrix) _then,
  ) = __$AttendanceMatrixCopyWithImpl;
  @override
  @useResult
  $Res call({
    List<DateTime> days,
    List<AttendanceMatrixRow> rows,
    List<Decimal> dayUnits,
    Decimal totalUnits,
    bool isComplete,
    int totalCount,
  });
}

/// @nodoc
class __$AttendanceMatrixCopyWithImpl<$Res>
    implements _$AttendanceMatrixCopyWith<$Res> {
  __$AttendanceMatrixCopyWithImpl(this._self, this._then);

  final _AttendanceMatrix _self;
  final $Res Function(_AttendanceMatrix) _then;

  /// Create a copy of AttendanceMatrix
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? days = null,
    Object? rows = null,
    Object? dayUnits = null,
    Object? totalUnits = null,
    Object? isComplete = null,
    Object? totalCount = null,
  }) {
    return _then(
      _AttendanceMatrix(
        days: null == days
            ? _self._days
            : days // ignore: cast_nullable_to_non_nullable
                  as List<DateTime>,
        rows: null == rows
            ? _self._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceMatrixRow>,
        dayUnits: null == dayUnits
            ? _self._dayUnits
            : dayUnits // ignore: cast_nullable_to_non_nullable
                  as List<Decimal>,
        totalUnits: null == totalUnits
            ? _self.totalUnits
            : totalUnits // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        isComplete: null == isComplete
            ? _self.isComplete
            : isComplete // ignore: cast_nullable_to_non_nullable
                  as bool,
        totalCount: null == totalCount
            ? _self.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
