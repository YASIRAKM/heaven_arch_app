// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessMember {
  String get userId;
  String get fullName;
  String get email;
  UserRole get role;
  bool get isActive;
  String? get phone;
  DateTime? get lastLoginAtUtc;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BusinessMemberCopyWith<BusinessMember> get copyWith =>
      _$BusinessMemberCopyWithImpl<BusinessMember>(
        this as BusinessMember,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BusinessMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.lastLoginAtUtc, lastLoginAtUtc) ||
                other.lastLoginAtUtc == lastLoginAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    fullName,
    email,
    role,
    isActive,
    phone,
    lastLoginAtUtc,
  );

  @override
  String toString() {
    return 'BusinessMember(userId: $userId, fullName: $fullName, email: $email, role: $role, isActive: $isActive, phone: $phone, lastLoginAtUtc: $lastLoginAtUtc)';
  }
}

/// @nodoc
abstract mixin class $BusinessMemberCopyWith<$Res> {
  factory $BusinessMemberCopyWith(
    BusinessMember value,
    $Res Function(BusinessMember) _then,
  ) = _$BusinessMemberCopyWithImpl;
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    UserRole role,
    bool isActive,
    String? phone,
    DateTime? lastLoginAtUtc,
  });
}

/// @nodoc
class _$BusinessMemberCopyWithImpl<$Res>
    implements $BusinessMemberCopyWith<$Res> {
  _$BusinessMemberCopyWithImpl(this._self, this._then);

  final BusinessMember _self;
  final $Res Function(BusinessMember) _then;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? role = null,
    Object? isActive = null,
    Object? phone = freezed,
    Object? lastLoginAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastLoginAtUtc: freezed == lastLoginAtUtc
            ? _self.lastLoginAtUtc
            : lastLoginAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BusinessMember].
extension BusinessMemberPatterns on BusinessMember {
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
    TResult Function(_BusinessMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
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
    TResult Function(_BusinessMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember():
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
    TResult? Function(_BusinessMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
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
      String userId,
      String fullName,
      String email,
      UserRole role,
      bool isActive,
      String? phone,
      DateTime? lastLoginAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.isActive,
          _that.phone,
          _that.lastLoginAtUtc,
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
      String userId,
      String fullName,
      String email,
      UserRole role,
      bool isActive,
      String? phone,
      DateTime? lastLoginAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember():
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.isActive,
          _that.phone,
          _that.lastLoginAtUtc,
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
      String userId,
      String fullName,
      String email,
      UserRole role,
      bool isActive,
      String? phone,
      DateTime? lastLoginAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.isActive,
          _that.phone,
          _that.lastLoginAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BusinessMember implements BusinessMember {
  const _BusinessMember({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    required this.isActive,
    this.phone,
    this.lastLoginAtUtc,
  });

  @override
  final String userId;
  @override
  final String fullName;
  @override
  final String email;
  @override
  final UserRole role;
  @override
  final bool isActive;
  @override
  final String? phone;
  @override
  final DateTime? lastLoginAtUtc;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BusinessMemberCopyWith<_BusinessMember> get copyWith =>
      __$BusinessMemberCopyWithImpl<_BusinessMember>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BusinessMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.lastLoginAtUtc, lastLoginAtUtc) ||
                other.lastLoginAtUtc == lastLoginAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    fullName,
    email,
    role,
    isActive,
    phone,
    lastLoginAtUtc,
  );

  @override
  String toString() {
    return 'BusinessMember(userId: $userId, fullName: $fullName, email: $email, role: $role, isActive: $isActive, phone: $phone, lastLoginAtUtc: $lastLoginAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$BusinessMemberCopyWith<$Res>
    implements $BusinessMemberCopyWith<$Res> {
  factory _$BusinessMemberCopyWith(
    _BusinessMember value,
    $Res Function(_BusinessMember) _then,
  ) = __$BusinessMemberCopyWithImpl;
  @override
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    UserRole role,
    bool isActive,
    String? phone,
    DateTime? lastLoginAtUtc,
  });
}

/// @nodoc
class __$BusinessMemberCopyWithImpl<$Res>
    implements _$BusinessMemberCopyWith<$Res> {
  __$BusinessMemberCopyWithImpl(this._self, this._then);

  final _BusinessMember _self;
  final $Res Function(_BusinessMember) _then;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? role = null,
    Object? isActive = null,
    Object? phone = freezed,
    Object? lastLoginAtUtc = freezed,
  }) {
    return _then(
      _BusinessMember(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastLoginAtUtc: freezed == lastLoginAtUtc
            ? _self.lastLoginAtUtc
            : lastLoginAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}
