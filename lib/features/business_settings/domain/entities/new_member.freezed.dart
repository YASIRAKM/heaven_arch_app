// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NewMember {
  String get email;
  String get fullName;
  UserRole get role;
  String? get phone;

  /// Create a copy of NewMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NewMemberCopyWith<NewMember> get copyWith =>
      _$NewMemberCopyWithImpl<NewMember>(this as NewMember, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NewMember &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, fullName, role, phone);

  @override
  String toString() {
    return 'NewMember(email: $email, fullName: $fullName, role: $role, phone: $phone)';
  }
}

/// @nodoc
abstract mixin class $NewMemberCopyWith<$Res> {
  factory $NewMemberCopyWith(NewMember value, $Res Function(NewMember) _then) =
      _$NewMemberCopyWithImpl;
  @useResult
  $Res call({String email, String fullName, UserRole role, String? phone});
}

/// @nodoc
class _$NewMemberCopyWithImpl<$Res> implements $NewMemberCopyWith<$Res> {
  _$NewMemberCopyWithImpl(this._self, this._then);

  final NewMember _self;
  final $Res Function(NewMember) _then;

  /// Create a copy of NewMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? fullName = null,
    Object? role = null,
    Object? phone = freezed,
  }) {
    return _then(
      _self.copyWith(
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NewMember].
extension NewMemberPatterns on NewMember {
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
    TResult Function(_NewMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NewMember() when $default != null:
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
    TResult Function(_NewMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NewMember():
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
    TResult? Function(_NewMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NewMember() when $default != null:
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
      String email,
      String fullName,
      UserRole role,
      String? phone,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NewMember() when $default != null:
        return $default(_that.email, _that.fullName, _that.role, _that.phone);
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
      String email,
      String fullName,
      UserRole role,
      String? phone,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NewMember():
        return $default(_that.email, _that.fullName, _that.role, _that.phone);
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
      String email,
      String fullName,
      UserRole role,
      String? phone,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NewMember() when $default != null:
        return $default(_that.email, _that.fullName, _that.role, _that.phone);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NewMember implements NewMember {
  const _NewMember({
    required this.email,
    required this.fullName,
    required this.role,
    this.phone,
  });

  @override
  final String email;
  @override
  final String fullName;
  @override
  final UserRole role;
  @override
  final String? phone;

  /// Create a copy of NewMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NewMemberCopyWith<_NewMember> get copyWith =>
      __$NewMemberCopyWithImpl<_NewMember>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NewMember &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, fullName, role, phone);

  @override
  String toString() {
    return 'NewMember(email: $email, fullName: $fullName, role: $role, phone: $phone)';
  }
}

/// @nodoc
abstract mixin class _$NewMemberCopyWith<$Res>
    implements $NewMemberCopyWith<$Res> {
  factory _$NewMemberCopyWith(
    _NewMember value,
    $Res Function(_NewMember) _then,
  ) = __$NewMemberCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String fullName, UserRole role, String? phone});
}

/// @nodoc
class __$NewMemberCopyWithImpl<$Res> implements _$NewMemberCopyWith<$Res> {
  __$NewMemberCopyWithImpl(this._self, this._then);

  final _NewMember _self;
  final $Res Function(_NewMember) _then;

  /// Create a copy of NewMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? fullName = null,
    Object? role = null,
    Object? phone = freezed,
  }) {
    return _then(
      _NewMember(
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
