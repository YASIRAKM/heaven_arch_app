// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'membership.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Membership {
  String get businessId;
  String get businessName;
  UserRole get role;
  bool get isDefault;

  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MembershipCopyWith<Membership> get copyWith =>
      _$MembershipCopyWithImpl<Membership>(this as Membership, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Membership &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, businessId, businessName, role, isDefault);

  @override
  String toString() {
    return 'Membership(businessId: $businessId, businessName: $businessName, role: $role, isDefault: $isDefault)';
  }
}

/// @nodoc
abstract mixin class $MembershipCopyWith<$Res> {
  factory $MembershipCopyWith(
    Membership value,
    $Res Function(Membership) _then,
  ) = _$MembershipCopyWithImpl;
  @useResult
  $Res call({
    String businessId,
    String businessName,
    UserRole role,
    bool isDefault,
  });
}

/// @nodoc
class _$MembershipCopyWithImpl<$Res> implements $MembershipCopyWith<$Res> {
  _$MembershipCopyWithImpl(this._self, this._then);

  final Membership _self;
  final $Res Function(Membership) _then;

  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? businessId = null,
    Object? businessName = null,
    Object? role = null,
    Object? isDefault = null,
  }) {
    return _then(
      _self.copyWith(
        businessId: null == businessId
            ? _self.businessId
            : businessId // ignore: cast_nullable_to_non_nullable
                  as String,
        businessName: null == businessName
            ? _self.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Membership].
extension MembershipPatterns on Membership {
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
    TResult Function(_Membership value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Membership() when $default != null:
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
    TResult Function(_Membership value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Membership():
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
    TResult? Function(_Membership value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Membership() when $default != null:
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
      String businessId,
      String businessName,
      UserRole role,
      bool isDefault,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Membership() when $default != null:
        return $default(
          _that.businessId,
          _that.businessName,
          _that.role,
          _that.isDefault,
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
      String businessId,
      String businessName,
      UserRole role,
      bool isDefault,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Membership():
        return $default(
          _that.businessId,
          _that.businessName,
          _that.role,
          _that.isDefault,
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
      String businessId,
      String businessName,
      UserRole role,
      bool isDefault,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Membership() when $default != null:
        return $default(
          _that.businessId,
          _that.businessName,
          _that.role,
          _that.isDefault,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Membership implements Membership {
  const _Membership({
    required this.businessId,
    required this.businessName,
    required this.role,
    required this.isDefault,
  });

  @override
  final String businessId;
  @override
  final String businessName;
  @override
  final UserRole role;
  @override
  final bool isDefault;

  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MembershipCopyWith<_Membership> get copyWith =>
      __$MembershipCopyWithImpl<_Membership>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Membership &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, businessId, businessName, role, isDefault);

  @override
  String toString() {
    return 'Membership(businessId: $businessId, businessName: $businessName, role: $role, isDefault: $isDefault)';
  }
}

/// @nodoc
abstract mixin class _$MembershipCopyWith<$Res>
    implements $MembershipCopyWith<$Res> {
  factory _$MembershipCopyWith(
    _Membership value,
    $Res Function(_Membership) _then,
  ) = __$MembershipCopyWithImpl;
  @override
  @useResult
  $Res call({
    String businessId,
    String businessName,
    UserRole role,
    bool isDefault,
  });
}

/// @nodoc
class __$MembershipCopyWithImpl<$Res> implements _$MembershipCopyWith<$Res> {
  __$MembershipCopyWithImpl(this._self, this._then);

  final _Membership _self;
  final $Res Function(_Membership) _then;

  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? businessId = null,
    Object? businessName = null,
    Object? role = null,
    Object? isDefault = null,
  }) {
    return _then(
      _Membership(
        businessId: null == businessId
            ? _self.businessId
            : businessId // ignore: cast_nullable_to_non_nullable
                  as String,
        businessName: null == businessName
            ? _self.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
