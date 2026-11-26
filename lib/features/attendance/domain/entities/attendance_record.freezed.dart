// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceRecord {
  String get id;
  String get employeeId;
  String get employeeName;
  DateTime get workDate;
  AttendanceStatus get status;
  Decimal get units;
  Decimal get overtimeHours;
  Decimal get overtimeShifts;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get projectId;
  String? get projectName;
  String? get note;
  String? get createdByUserId;

  /// Create a copy of AttendanceRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceRecordCopyWith<AttendanceRecord> get copyWith =>
      _$AttendanceRecordCopyWithImpl<AttendanceRecord>(
        this as AttendanceRecord,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceRecord &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.workDate, workDate) ||
                other.workDate == workDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdByUserId, createdByUserId) ||
                other.createdByUserId == createdByUserId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    employeeName,
    workDate,
    status,
    units,
    overtimeHours,
    overtimeShifts,
    createdAtUtc,
    updatedAtUtc,
    projectId,
    projectName,
    note,
    createdByUserId,
  );

  @override
  String toString() {
    return 'AttendanceRecord(id: $id, employeeId: $employeeId, employeeName: $employeeName, workDate: $workDate, status: $status, units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, projectId: $projectId, projectName: $projectName, note: $note, createdByUserId: $createdByUserId)';
  }
}

/// @nodoc
abstract mixin class $AttendanceRecordCopyWith<$Res> {
  factory $AttendanceRecordCopyWith(
    AttendanceRecord value,
    $Res Function(AttendanceRecord) _then,
  ) = _$AttendanceRecordCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String employeeId,
    String employeeName,
    DateTime workDate,
    AttendanceStatus status,
    Decimal units,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? projectId,
    String? projectName,
    String? note,
    String? createdByUserId,
  });
}

/// @nodoc
class _$AttendanceRecordCopyWithImpl<$Res>
    implements $AttendanceRecordCopyWith<$Res> {
  _$AttendanceRecordCopyWithImpl(this._self, this._then);

  final AttendanceRecord _self;
  final $Res Function(AttendanceRecord) _then;

  /// Create a copy of AttendanceRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? employeeName = null,
    Object? workDate = null,
    Object? status = null,
    Object? units = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? note = freezed,
    Object? createdByUserId = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        workDate: null == workDate
            ? _self.workDate
            : workDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus,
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
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectName: freezed == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdByUserId: freezed == createdByUserId
            ? _self.createdByUserId
            : createdByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceRecord].
extension AttendanceRecordPatterns on AttendanceRecord {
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
    TResult Function(_AttendanceRecord value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecord() when $default != null:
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
    TResult Function(_AttendanceRecord value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecord():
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
    TResult? Function(_AttendanceRecord value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecord() when $default != null:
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
      String id,
      String employeeId,
      String employeeName,
      DateTime workDate,
      AttendanceStatus status,
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? projectId,
      String? projectName,
      String? note,
      String? createdByUserId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecord() when $default != null:
        return $default(
          _that.id,
          _that.employeeId,
          _that.employeeName,
          _that.workDate,
          _that.status,
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.projectId,
          _that.projectName,
          _that.note,
          _that.createdByUserId,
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
      String id,
      String employeeId,
      String employeeName,
      DateTime workDate,
      AttendanceStatus status,
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? projectId,
      String? projectName,
      String? note,
      String? createdByUserId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecord():
        return $default(
          _that.id,
          _that.employeeId,
          _that.employeeName,
          _that.workDate,
          _that.status,
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.projectId,
          _that.projectName,
          _that.note,
          _that.createdByUserId,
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
      String id,
      String employeeId,
      String employeeName,
      DateTime workDate,
      AttendanceStatus status,
      Decimal units,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? projectId,
      String? projectName,
      String? note,
      String? createdByUserId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceRecord() when $default != null:
        return $default(
          _that.id,
          _that.employeeId,
          _that.employeeName,
          _that.workDate,
          _that.status,
          _that.units,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.createdAtUtc,
          _that.updatedAtUtc,
          _that.projectId,
          _that.projectName,
          _that.note,
          _that.createdByUserId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceRecord implements AttendanceRecord {
  const _AttendanceRecord({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.workDate,
    required this.status,
    required this.units,
    required this.overtimeHours,
    required this.overtimeShifts,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.projectId,
    this.projectName,
    this.note,
    this.createdByUserId,
  });

  @override
  final String id;
  @override
  final String employeeId;
  @override
  final String employeeName;
  @override
  final DateTime workDate;
  @override
  final AttendanceStatus status;
  @override
  final Decimal units;
  @override
  final Decimal overtimeHours;
  @override
  final Decimal overtimeShifts;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
  @override
  final String? projectId;
  @override
  final String? projectName;
  @override
  final String? note;
  @override
  final String? createdByUserId;

  /// Create a copy of AttendanceRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceRecordCopyWith<_AttendanceRecord> get copyWith =>
      __$AttendanceRecordCopyWithImpl<_AttendanceRecord>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceRecord &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.workDate, workDate) ||
                other.workDate == workDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.units, units) || other.units == units) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdByUserId, createdByUserId) ||
                other.createdByUserId == createdByUserId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    employeeName,
    workDate,
    status,
    units,
    overtimeHours,
    overtimeShifts,
    createdAtUtc,
    updatedAtUtc,
    projectId,
    projectName,
    note,
    createdByUserId,
  );

  @override
  String toString() {
    return 'AttendanceRecord(id: $id, employeeId: $employeeId, employeeName: $employeeName, workDate: $workDate, status: $status, units: $units, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, projectId: $projectId, projectName: $projectName, note: $note, createdByUserId: $createdByUserId)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceRecordCopyWith<$Res>
    implements $AttendanceRecordCopyWith<$Res> {
  factory _$AttendanceRecordCopyWith(
    _AttendanceRecord value,
    $Res Function(_AttendanceRecord) _then,
  ) = __$AttendanceRecordCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String employeeId,
    String employeeName,
    DateTime workDate,
    AttendanceStatus status,
    Decimal units,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? projectId,
    String? projectName,
    String? note,
    String? createdByUserId,
  });
}

/// @nodoc
class __$AttendanceRecordCopyWithImpl<$Res>
    implements _$AttendanceRecordCopyWith<$Res> {
  __$AttendanceRecordCopyWithImpl(this._self, this._then);

  final _AttendanceRecord _self;
  final $Res Function(_AttendanceRecord) _then;

  /// Create a copy of AttendanceRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? employeeName = null,
    Object? workDate = null,
    Object? status = null,
    Object? units = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? note = freezed,
    Object? createdByUserId = freezed,
  }) {
    return _then(
      _AttendanceRecord(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeName: null == employeeName
            ? _self.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        workDate: null == workDate
            ? _self.workDate
            : workDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus,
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
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectName: freezed == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdByUserId: freezed == createdByUserId
            ? _self.createdByUserId
            : createdByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
