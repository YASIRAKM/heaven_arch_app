// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberUpdate {
  String get userId;
  UserRole get role;
  bool get isActive;

  /// Create a copy of MemberUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberUpdateCopyWith<MemberUpdate> get copyWith =>
      _$MemberUpdateCopyWithImpl<MemberUpdate>(
        this as MemberUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberUpdate &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, role, isActive);

  @override
  String toString() {
    return 'MemberUpdate(userId: $userId, role: $role, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $MemberUpdateCopyWith<$Res> {
  factory $MemberUpdateCopyWith(
    MemberUpdate value,
    $Res Function(MemberUpdate) _then,
  ) = _$MemberUpdateCopyWithImpl;
  @useResult
  $Res call({String userId, UserRole role, bool isActive});
}

/// @nodoc
class _$MemberUpdateCopyWithImpl<$Res> implements $MemberUpdateCopyWith<$Res> {
  _$MemberUpdateCopyWithImpl(this._self, this._then);

  final MemberUpdate _self;
  final $Res Function(MemberUpdate) _then;

  /// Create a copy of MemberUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? role = null,
    Object? isActive = null,
  }) {
    return _then(
      _self.copyWith(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MemberUpdate].
extension MemberUpdatePatterns on MemberUpdate {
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
    TResult Function(_MemberUpdate value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MemberUpdate() when $default != null:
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
    TResult Function(_MemberUpdate value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberUpdate():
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
    TResult? Function(_MemberUpdate value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberUpdate() when $default != null:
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
    TResult Function(String userId, UserRole role, bool isActive)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MemberUpdate() when $default != null:
        return $default(_that.userId, _that.role, _that.isActive);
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
    TResult Function(String userId, UserRole role, bool isActive) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberUpdate():
        return $default(_that.userId, _that.role, _that.isActive);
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
    TResult? Function(String userId, UserRole role, bool isActive)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberUpdate() when $default != null:
        return $default(_that.userId, _that.role, _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MemberUpdate implements MemberUpdate {
  const _MemberUpdate({
    required this.userId,
    required this.role,
    required this.isActive,
  });

  @override
  final String userId;
  @override
  final UserRole role;
  @override
  final bool isActive;

  /// Create a copy of MemberUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MemberUpdateCopyWith<_MemberUpdate> get copyWith =>
      __$MemberUpdateCopyWithImpl<_MemberUpdate>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MemberUpdate &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, role, isActive);

  @override
  String toString() {
    return 'MemberUpdate(userId: $userId, role: $role, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$MemberUpdateCopyWith<$Res>
    implements $MemberUpdateCopyWith<$Res> {
  factory _$MemberUpdateCopyWith(
    _MemberUpdate value,
    $Res Function(_MemberUpdate) _then,
  ) = __$MemberUpdateCopyWithImpl;
  @override
  @useResult
  $Res call({String userId, UserRole role, bool isActive});
}

/// @nodoc
class __$MemberUpdateCopyWithImpl<$Res>
    implements _$MemberUpdateCopyWith<$Res> {
  __$MemberUpdateCopyWithImpl(this._self, this._then);

  final _MemberUpdate _self;
  final $Res Function(_MemberUpdate) _then;

  /// Create a copy of MemberUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? role = null,
    Object? isActive = null,
  }) {
    return _then(
      _MemberUpdate(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
