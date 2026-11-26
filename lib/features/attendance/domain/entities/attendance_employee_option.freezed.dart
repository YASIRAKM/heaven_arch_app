// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_employee_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceEmployeeOption {
  String get id;
  String get fullName;
  String? get role;

  /// Create a copy of AttendanceEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceEmployeeOptionCopyWith<AttendanceEmployeeOption> get copyWith =>
      _$AttendanceEmployeeOptionCopyWithImpl<AttendanceEmployeeOption>(
        this as AttendanceEmployeeOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceEmployeeOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role);

  @override
  String toString() {
    return 'AttendanceEmployeeOption(id: $id, fullName: $fullName, role: $role)';
  }
}

/// @nodoc
abstract mixin class $AttendanceEmployeeOptionCopyWith<$Res> {
  factory $AttendanceEmployeeOptionCopyWith(
    AttendanceEmployeeOption value,
    $Res Function(AttendanceEmployeeOption) _then,
  ) = _$AttendanceEmployeeOptionCopyWithImpl;
  @useResult
  $Res call({String id, String fullName, String? role});
}

/// @nodoc
class _$AttendanceEmployeeOptionCopyWithImpl<$Res>
    implements $AttendanceEmployeeOptionCopyWith<$Res> {
  _$AttendanceEmployeeOptionCopyWithImpl(this._self, this._then);

  final AttendanceEmployeeOption _self;
  final $Res Function(AttendanceEmployeeOption) _then;

  /// Create a copy of AttendanceEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceEmployeeOption].
extension AttendanceEmployeeOptionPatterns on AttendanceEmployeeOption {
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
    TResult Function(_AttendanceEmployeeOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceEmployeeOption() when $default != null:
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
    TResult Function(_AttendanceEmployeeOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceEmployeeOption():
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
    TResult? Function(_AttendanceEmployeeOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceEmployeeOption() when $default != null:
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
    TResult Function(String id, String fullName, String? role)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceEmployeeOption() when $default != null:
        return $default(_that.id, _that.fullName, _that.role);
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
    TResult Function(String id, String fullName, String? role) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceEmployeeOption():
        return $default(_that.id, _that.fullName, _that.role);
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
    TResult? Function(String id, String fullName, String? role)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceEmployeeOption() when $default != null:
        return $default(_that.id, _that.fullName, _that.role);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AttendanceEmployeeOption implements AttendanceEmployeeOption {
  const _AttendanceEmployeeOption({
    required this.id,
    required this.fullName,
    this.role,
  });

  @override
  final String id;
  @override
  final String fullName;
  @override
  final String? role;

  /// Create a copy of AttendanceEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceEmployeeOptionCopyWith<_AttendanceEmployeeOption> get copyWith =>
      __$AttendanceEmployeeOptionCopyWithImpl<_AttendanceEmployeeOption>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceEmployeeOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role);

  @override
  String toString() {
    return 'AttendanceEmployeeOption(id: $id, fullName: $fullName, role: $role)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceEmployeeOptionCopyWith<$Res>
    implements $AttendanceEmployeeOptionCopyWith<$Res> {
  factory _$AttendanceEmployeeOptionCopyWith(
    _AttendanceEmployeeOption value,
    $Res Function(_AttendanceEmployeeOption) _then,
  ) = __$AttendanceEmployeeOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String fullName, String? role});
}

/// @nodoc
class __$AttendanceEmployeeOptionCopyWithImpl<$Res>
    implements _$AttendanceEmployeeOptionCopyWith<$Res> {
  __$AttendanceEmployeeOptionCopyWithImpl(this._self, this._then);

  final _AttendanceEmployeeOption _self;
  final $Res Function(_AttendanceEmployeeOption) _then;

  /// Create a copy of AttendanceEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
  }) {
    return _then(
      _AttendanceEmployeeOption(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
