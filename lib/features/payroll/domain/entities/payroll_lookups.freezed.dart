// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_lookups.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollEmployeeOption {
  String get id;
  String get fullName;
  String? get role;

  /// Create a copy of PayrollEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollEmployeeOptionCopyWith<PayrollEmployeeOption> get copyWith =>
      _$PayrollEmployeeOptionCopyWithImpl<PayrollEmployeeOption>(
        this as PayrollEmployeeOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollEmployeeOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role);

  @override
  String toString() {
    return 'PayrollEmployeeOption(id: $id, fullName: $fullName, role: $role)';
  }
}

/// @nodoc
abstract mixin class $PayrollEmployeeOptionCopyWith<$Res> {
  factory $PayrollEmployeeOptionCopyWith(
    PayrollEmployeeOption value,
    $Res Function(PayrollEmployeeOption) _then,
  ) = _$PayrollEmployeeOptionCopyWithImpl;
  @useResult
  $Res call({String id, String fullName, String? role});
}

/// @nodoc
class _$PayrollEmployeeOptionCopyWithImpl<$Res>
    implements $PayrollEmployeeOptionCopyWith<$Res> {
  _$PayrollEmployeeOptionCopyWithImpl(this._self, this._then);

  final PayrollEmployeeOption _self;
  final $Res Function(PayrollEmployeeOption) _then;

  /// Create a copy of PayrollEmployeeOption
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

/// Adds pattern-matching-related methods to [PayrollEmployeeOption].
extension PayrollEmployeeOptionPatterns on PayrollEmployeeOption {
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
    TResult Function(_PayrollEmployeeOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOption() when $default != null:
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
    TResult Function(_PayrollEmployeeOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOption():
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
    TResult? Function(_PayrollEmployeeOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOption() when $default != null:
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
      case _PayrollEmployeeOption() when $default != null:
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
      case _PayrollEmployeeOption():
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
      case _PayrollEmployeeOption() when $default != null:
        return $default(_that.id, _that.fullName, _that.role);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollEmployeeOption implements PayrollEmployeeOption {
  const _PayrollEmployeeOption({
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

  /// Create a copy of PayrollEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollEmployeeOptionCopyWith<_PayrollEmployeeOption> get copyWith =>
      __$PayrollEmployeeOptionCopyWithImpl<_PayrollEmployeeOption>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollEmployeeOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role);

  @override
  String toString() {
    return 'PayrollEmployeeOption(id: $id, fullName: $fullName, role: $role)';
  }
}

/// @nodoc
abstract mixin class _$PayrollEmployeeOptionCopyWith<$Res>
    implements $PayrollEmployeeOptionCopyWith<$Res> {
  factory _$PayrollEmployeeOptionCopyWith(
    _PayrollEmployeeOption value,
    $Res Function(_PayrollEmployeeOption) _then,
  ) = __$PayrollEmployeeOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String fullName, String? role});
}

/// @nodoc
class __$PayrollEmployeeOptionCopyWithImpl<$Res>
    implements _$PayrollEmployeeOptionCopyWith<$Res> {
  __$PayrollEmployeeOptionCopyWithImpl(this._self, this._then);

  final _PayrollEmployeeOption _self;
  final $Res Function(_PayrollEmployeeOption) _then;

  /// Create a copy of PayrollEmployeeOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
  }) {
    return _then(
      _PayrollEmployeeOption(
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

/// @nodoc
mixin _$PayrollCashAccount {
  String get id;
  String get name;
  bool get isDefault;
  bool get isActive;

  /// Create a copy of PayrollCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollCashAccountCopyWith<PayrollCashAccount> get copyWith =>
      _$PayrollCashAccountCopyWithImpl<PayrollCashAccount>(
        this as PayrollCashAccount,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollCashAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isDefault, isActive);

  @override
  String toString() {
    return 'PayrollCashAccount(id: $id, name: $name, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $PayrollCashAccountCopyWith<$Res> {
  factory $PayrollCashAccountCopyWith(
    PayrollCashAccount value,
    $Res Function(PayrollCashAccount) _then,
  ) = _$PayrollCashAccountCopyWithImpl;
  @useResult
  $Res call({String id, String name, bool isDefault, bool isActive});
}

/// @nodoc
class _$PayrollCashAccountCopyWithImpl<$Res>
    implements $PayrollCashAccountCopyWith<$Res> {
  _$PayrollCashAccountCopyWithImpl(this._self, this._then);

  final PayrollCashAccount _self;
  final $Res Function(PayrollCashAccount) _then;

  /// Create a copy of PayrollCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollCashAccount].
extension PayrollCashAccountPatterns on PayrollCashAccount {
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
    TResult Function(_PayrollCashAccount value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccount() when $default != null:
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
    TResult Function(_PayrollCashAccount value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccount():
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
    TResult? Function(_PayrollCashAccount value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccount() when $default != null:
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
    TResult Function(String id, String name, bool isDefault, bool isActive)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccount() when $default != null:
        return $default(_that.id, _that.name, _that.isDefault, _that.isActive);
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
    TResult Function(String id, String name, bool isDefault, bool isActive)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccount():
        return $default(_that.id, _that.name, _that.isDefault, _that.isActive);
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
    TResult? Function(String id, String name, bool isDefault, bool isActive)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccount() when $default != null:
        return $default(_that.id, _that.name, _that.isDefault, _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollCashAccount implements PayrollCashAccount {
  const _PayrollCashAccount({
    required this.id,
    required this.name,
    required this.isDefault,
    required this.isActive,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final bool isDefault;
  @override
  final bool isActive;

  /// Create a copy of PayrollCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollCashAccountCopyWith<_PayrollCashAccount> get copyWith =>
      __$PayrollCashAccountCopyWithImpl<_PayrollCashAccount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollCashAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isDefault, isActive);

  @override
  String toString() {
    return 'PayrollCashAccount(id: $id, name: $name, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$PayrollCashAccountCopyWith<$Res>
    implements $PayrollCashAccountCopyWith<$Res> {
  factory _$PayrollCashAccountCopyWith(
    _PayrollCashAccount value,
    $Res Function(_PayrollCashAccount) _then,
  ) = __$PayrollCashAccountCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, bool isDefault, bool isActive});
}

/// @nodoc
class __$PayrollCashAccountCopyWithImpl<$Res>
    implements _$PayrollCashAccountCopyWith<$Res> {
  __$PayrollCashAccountCopyWithImpl(this._self, this._then);

  final _PayrollCashAccount _self;
  final $Res Function(_PayrollCashAccount) _then;

  /// Create a copy of PayrollCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _PayrollCashAccount(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
