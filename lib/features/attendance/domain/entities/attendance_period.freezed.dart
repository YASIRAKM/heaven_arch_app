// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_period.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendancePeriod {
  DateTime get from;
  DateTime get to;

  /// Create a copy of AttendancePeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendancePeriodCopyWith<AttendancePeriod> get copyWith =>
      _$AttendancePeriodCopyWithImpl<AttendancePeriod>(
        this as AttendancePeriod,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendancePeriod &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to);

  @override
  String toString() {
    return 'AttendancePeriod(from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $AttendancePeriodCopyWith<$Res> {
  factory $AttendancePeriodCopyWith(
    AttendancePeriod value,
    $Res Function(AttendancePeriod) _then,
  ) = _$AttendancePeriodCopyWithImpl;
  @useResult
  $Res call({DateTime from, DateTime to});
}

/// @nodoc
class _$AttendancePeriodCopyWithImpl<$Res>
    implements $AttendancePeriodCopyWith<$Res> {
  _$AttendancePeriodCopyWithImpl(this._self, this._then);

  final AttendancePeriod _self;
  final $Res Function(AttendancePeriod) _then;

  /// Create a copy of AttendancePeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? from = null, Object? to = null}) {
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendancePeriod].
extension AttendancePeriodPatterns on AttendancePeriod {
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
    TResult Function(_AttendancePeriod value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendancePeriod() when $default != null:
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
    TResult Function(_AttendancePeriod value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendancePeriod():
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
    TResult? Function(_AttendancePeriod value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendancePeriod() when $default != null:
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
    TResult Function(DateTime from, DateTime to)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendancePeriod() when $default != null:
        return $default(_that.from, _that.to);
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
    TResult Function(DateTime from, DateTime to) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendancePeriod():
        return $default(_that.from, _that.to);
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
    TResult? Function(DateTime from, DateTime to)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendancePeriod() when $default != null:
        return $default(_that.from, _that.to);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendancePeriod extends AttendancePeriod {
  const _AttendancePeriod({required this.from, required this.to}) : super._();

  @override
  final DateTime from;
  @override
  final DateTime to;

  /// Create a copy of AttendancePeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendancePeriodCopyWith<_AttendancePeriod> get copyWith =>
      __$AttendancePeriodCopyWithImpl<_AttendancePeriod>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendancePeriod &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to);

  @override
  String toString() {
    return 'AttendancePeriod(from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$AttendancePeriodCopyWith<$Res>
    implements $AttendancePeriodCopyWith<$Res> {
  factory _$AttendancePeriodCopyWith(
    _AttendancePeriod value,
    $Res Function(_AttendancePeriod) _then,
  ) = __$AttendancePeriodCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime from, DateTime to});
}

/// @nodoc
class __$AttendancePeriodCopyWithImpl<$Res>
    implements _$AttendancePeriodCopyWith<$Res> {
  __$AttendancePeriodCopyWithImpl(this._self, this._then);

  final _AttendancePeriod _self;
  final $Res Function(_AttendancePeriod) _then;

  /// Create a copy of AttendancePeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? from = null, Object? to = null}) {
    return _then(
      _AttendancePeriod(
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
