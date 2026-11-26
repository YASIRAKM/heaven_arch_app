// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceChange {
  String get attendanceId;
  AttendanceStatus get status;
  Decimal get overtimeHours;
  Decimal get overtimeShifts;
  String? get projectId;
  String? get note;

  /// Create a copy of AttendanceChange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceChangeCopyWith<AttendanceChange> get copyWith =>
      _$AttendanceChangeCopyWithImpl<AttendanceChange>(
        this as AttendanceChange,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceChange &&
            (identical(other.attendanceId, attendanceId) ||
                other.attendanceId == attendanceId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    attendanceId,
    status,
    overtimeHours,
    overtimeShifts,
    projectId,
    note,
  );

  @override
  String toString() {
    return 'AttendanceChange(attendanceId: $attendanceId, status: $status, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, projectId: $projectId, note: $note)';
  }
}

/// @nodoc
abstract mixin class $AttendanceChangeCopyWith<$Res> {
  factory $AttendanceChangeCopyWith(
    AttendanceChange value,
    $Res Function(AttendanceChange) _then,
  ) = _$AttendanceChangeCopyWithImpl;
  @useResult
  $Res call({
    String attendanceId,
    AttendanceStatus status,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    String? projectId,
    String? note,
  });
}

/// @nodoc
class _$AttendanceChangeCopyWithImpl<$Res>
    implements $AttendanceChangeCopyWith<$Res> {
  _$AttendanceChangeCopyWithImpl(this._self, this._then);

  final AttendanceChange _self;
  final $Res Function(AttendanceChange) _then;

  /// Create a copy of AttendanceChange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceId = null,
    Object? status = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? projectId = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _self.copyWith(
        attendanceId: null == attendanceId
            ? _self.attendanceId
            : attendanceId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceChange].
extension AttendanceChangePatterns on AttendanceChange {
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
    TResult Function(_AttendanceChange value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceChange() when $default != null:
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
    TResult Function(_AttendanceChange value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceChange():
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
    TResult? Function(_AttendanceChange value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceChange() when $default != null:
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
      String attendanceId,
      AttendanceStatus status,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      String? projectId,
      String? note,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceChange() when $default != null:
        return $default(
          _that.attendanceId,
          _that.status,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.projectId,
          _that.note,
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
      String attendanceId,
      AttendanceStatus status,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      String? projectId,
      String? note,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceChange():
        return $default(
          _that.attendanceId,
          _that.status,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.projectId,
          _that.note,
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
      String attendanceId,
      AttendanceStatus status,
      Decimal overtimeHours,
      Decimal overtimeShifts,
      String? projectId,
      String? note,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceChange() when $default != null:
        return $default(
          _that.attendanceId,
          _that.status,
          _that.overtimeHours,
          _that.overtimeShifts,
          _that.projectId,
          _that.note,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceChange implements AttendanceChange {
  const _AttendanceChange({
    required this.attendanceId,
    required this.status,
    required this.overtimeHours,
    required this.overtimeShifts,
    this.projectId,
    this.note,
  });

  @override
  final String attendanceId;
  @override
  final AttendanceStatus status;
  @override
  final Decimal overtimeHours;
  @override
  final Decimal overtimeShifts;
  @override
  final String? projectId;
  @override
  final String? note;

  /// Create a copy of AttendanceChange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceChangeCopyWith<_AttendanceChange> get copyWith =>
      __$AttendanceChangeCopyWithImpl<_AttendanceChange>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceChange &&
            (identical(other.attendanceId, attendanceId) ||
                other.attendanceId == attendanceId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.overtimeHours, overtimeHours) ||
                other.overtimeHours == overtimeHours) &&
            (identical(other.overtimeShifts, overtimeShifts) ||
                other.overtimeShifts == overtimeShifts) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    attendanceId,
    status,
    overtimeHours,
    overtimeShifts,
    projectId,
    note,
  );

  @override
  String toString() {
    return 'AttendanceChange(attendanceId: $attendanceId, status: $status, overtimeHours: $overtimeHours, overtimeShifts: $overtimeShifts, projectId: $projectId, note: $note)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceChangeCopyWith<$Res>
    implements $AttendanceChangeCopyWith<$Res> {
  factory _$AttendanceChangeCopyWith(
    _AttendanceChange value,
    $Res Function(_AttendanceChange) _then,
  ) = __$AttendanceChangeCopyWithImpl;
  @override
  @useResult
  $Res call({
    String attendanceId,
    AttendanceStatus status,
    Decimal overtimeHours,
    Decimal overtimeShifts,
    String? projectId,
    String? note,
  });
}

/// @nodoc
class __$AttendanceChangeCopyWithImpl<$Res>
    implements _$AttendanceChangeCopyWith<$Res> {
  __$AttendanceChangeCopyWithImpl(this._self, this._then);

  final _AttendanceChange _self;
  final $Res Function(_AttendanceChange) _then;

  /// Create a copy of AttendanceChange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attendanceId = null,
    Object? status = null,
    Object? overtimeHours = null,
    Object? overtimeShifts = null,
    Object? projectId = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _AttendanceChange(
        attendanceId: null == attendanceId
            ? _self.attendanceId
            : attendanceId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus,
        overtimeHours: null == overtimeHours
            ? _self.overtimeHours
            : overtimeHours // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overtimeShifts: null == overtimeShifts
            ? _self.overtimeShifts
            : overtimeShifts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
