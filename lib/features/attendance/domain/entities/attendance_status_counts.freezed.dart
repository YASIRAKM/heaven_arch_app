// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_status_counts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceStatusCounts {
  int get fullDay;
  int get halfDay;
  int get absent;
  int get leave;

  /// Create a copy of AttendanceStatusCounts
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceStatusCountsCopyWith<AttendanceStatusCounts> get copyWith =>
      _$AttendanceStatusCountsCopyWithImpl<AttendanceStatusCounts>(
        this as AttendanceStatusCounts,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceStatusCounts &&
            (identical(other.fullDay, fullDay) || other.fullDay == fullDay) &&
            (identical(other.halfDay, halfDay) || other.halfDay == halfDay) &&
            (identical(other.absent, absent) || other.absent == absent) &&
            (identical(other.leave, leave) || other.leave == leave));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fullDay, halfDay, absent, leave);

  @override
  String toString() {
    return 'AttendanceStatusCounts(fullDay: $fullDay, halfDay: $halfDay, absent: $absent, leave: $leave)';
  }
}

/// @nodoc
abstract mixin class $AttendanceStatusCountsCopyWith<$Res> {
  factory $AttendanceStatusCountsCopyWith(
    AttendanceStatusCounts value,
    $Res Function(AttendanceStatusCounts) _then,
  ) = _$AttendanceStatusCountsCopyWithImpl;
  @useResult
  $Res call({int fullDay, int halfDay, int absent, int leave});
}

/// @nodoc
class _$AttendanceStatusCountsCopyWithImpl<$Res>
    implements $AttendanceStatusCountsCopyWith<$Res> {
  _$AttendanceStatusCountsCopyWithImpl(this._self, this._then);

  final AttendanceStatusCounts _self;
  final $Res Function(AttendanceStatusCounts) _then;

  /// Create a copy of AttendanceStatusCounts
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullDay = null,
    Object? halfDay = null,
    Object? absent = null,
    Object? leave = null,
  }) {
    return _then(
      _self.copyWith(
        fullDay: null == fullDay
            ? _self.fullDay
            : fullDay // ignore: cast_nullable_to_non_nullable
                  as int,
        halfDay: null == halfDay
            ? _self.halfDay
            : halfDay // ignore: cast_nullable_to_non_nullable
                  as int,
        absent: null == absent
            ? _self.absent
            : absent // ignore: cast_nullable_to_non_nullable
                  as int,
        leave: null == leave
            ? _self.leave
            : leave // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceStatusCounts].
extension AttendanceStatusCountsPatterns on AttendanceStatusCounts {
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
    TResult Function(_AttendanceStatusCounts value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceStatusCounts() when $default != null:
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
    TResult Function(_AttendanceStatusCounts value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStatusCounts():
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
    TResult? Function(_AttendanceStatusCounts value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStatusCounts() when $default != null:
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
    TResult Function(int fullDay, int halfDay, int absent, int leave)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceStatusCounts() when $default != null:
        return $default(
          _that.fullDay,
          _that.halfDay,
          _that.absent,
          _that.leave,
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
    TResult Function(int fullDay, int halfDay, int absent, int leave) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStatusCounts():
        return $default(
          _that.fullDay,
          _that.halfDay,
          _that.absent,
          _that.leave,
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
    TResult? Function(int fullDay, int halfDay, int absent, int leave)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStatusCounts() when $default != null:
        return $default(
          _that.fullDay,
          _that.halfDay,
          _that.absent,
          _that.leave,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceStatusCounts extends AttendanceStatusCounts {
  const _AttendanceStatusCounts({
    required this.fullDay,
    required this.halfDay,
    required this.absent,
    required this.leave,
  }) : super._();

  @override
  final int fullDay;
  @override
  final int halfDay;
  @override
  final int absent;
  @override
  final int leave;

  /// Create a copy of AttendanceStatusCounts
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceStatusCountsCopyWith<_AttendanceStatusCounts> get copyWith =>
      __$AttendanceStatusCountsCopyWithImpl<_AttendanceStatusCounts>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceStatusCounts &&
            (identical(other.fullDay, fullDay) || other.fullDay == fullDay) &&
            (identical(other.halfDay, halfDay) || other.halfDay == halfDay) &&
            (identical(other.absent, absent) || other.absent == absent) &&
            (identical(other.leave, leave) || other.leave == leave));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fullDay, halfDay, absent, leave);

  @override
  String toString() {
    return 'AttendanceStatusCounts(fullDay: $fullDay, halfDay: $halfDay, absent: $absent, leave: $leave)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceStatusCountsCopyWith<$Res>
    implements $AttendanceStatusCountsCopyWith<$Res> {
  factory _$AttendanceStatusCountsCopyWith(
    _AttendanceStatusCounts value,
    $Res Function(_AttendanceStatusCounts) _then,
  ) = __$AttendanceStatusCountsCopyWithImpl;
  @override
  @useResult
  $Res call({int fullDay, int halfDay, int absent, int leave});
}

/// @nodoc
class __$AttendanceStatusCountsCopyWithImpl<$Res>
    implements _$AttendanceStatusCountsCopyWith<$Res> {
  __$AttendanceStatusCountsCopyWithImpl(this._self, this._then);

  final _AttendanceStatusCounts _self;
  final $Res Function(_AttendanceStatusCounts) _then;

  /// Create a copy of AttendanceStatusCounts
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullDay = null,
    Object? halfDay = null,
    Object? absent = null,
    Object? leave = null,
  }) {
    return _then(
      _AttendanceStatusCounts(
        fullDay: null == fullDay
            ? _self.fullDay
            : fullDay // ignore: cast_nullable_to_non_nullable
                  as int,
        halfDay: null == halfDay
            ? _self.halfDay
            : halfDay // ignore: cast_nullable_to_non_nullable
                  as int,
        absent: null == absent
            ? _self.absent
            : absent // ignore: cast_nullable_to_non_nullable
                  as int,
        leave: null == leave
            ? _self.leave
            : leave // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
