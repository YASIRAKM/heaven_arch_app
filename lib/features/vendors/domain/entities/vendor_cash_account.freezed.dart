// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_cash_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorCashAccount {
  String get id;
  String get name;
  CashAccountType get type;

  /// The server pays from this account when none is chosen.
  bool get isDefault;

  /// Only active accounts are accepted (`BusinessContext.ResolveAccountAsync`).
  bool get isActive;

  /// Create a copy of VendorCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorCashAccountCopyWith<VendorCashAccount> get copyWith =>
      _$VendorCashAccountCopyWithImpl<VendorCashAccount>(
        this as VendorCashAccount,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorCashAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, isDefault, isActive);

  @override
  String toString() {
    return 'VendorCashAccount(id: $id, name: $name, type: $type, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $VendorCashAccountCopyWith<$Res> {
  factory $VendorCashAccountCopyWith(
    VendorCashAccount value,
    $Res Function(VendorCashAccount) _then,
  ) = _$VendorCashAccountCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    CashAccountType type,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class _$VendorCashAccountCopyWithImpl<$Res>
    implements $VendorCashAccountCopyWith<$Res> {
  _$VendorCashAccountCopyWithImpl(this._self, this._then);

  final VendorCashAccount _self;
  final $Res Function(VendorCashAccount) _then;

  /// Create a copy of VendorCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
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
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CashAccountType,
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

/// Adds pattern-matching-related methods to [VendorCashAccount].
extension VendorCashAccountPatterns on VendorCashAccount {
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
    TResult Function(_VendorCashAccount value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccount() when $default != null:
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
    TResult Function(_VendorCashAccount value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccount():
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
    TResult? Function(_VendorCashAccount value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccount() when $default != null:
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
      String name,
      CashAccountType type,
      bool isDefault,
      bool isActive,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccount() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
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
      String name,
      CashAccountType type,
      bool isDefault,
      bool isActive,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccount():
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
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
      String name,
      CashAccountType type,
      bool isDefault,
      bool isActive,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccount() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorCashAccount implements VendorCashAccount {
  const _VendorCashAccount({
    required this.id,
    required this.name,
    required this.type,
    required this.isDefault,
    required this.isActive,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final CashAccountType type;

  /// The server pays from this account when none is chosen.
  @override
  final bool isDefault;

  /// Only active accounts are accepted (`BusinessContext.ResolveAccountAsync`).
  @override
  final bool isActive;

  /// Create a copy of VendorCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorCashAccountCopyWith<_VendorCashAccount> get copyWith =>
      __$VendorCashAccountCopyWithImpl<_VendorCashAccount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorCashAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, isDefault, isActive);

  @override
  String toString() {
    return 'VendorCashAccount(id: $id, name: $name, type: $type, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$VendorCashAccountCopyWith<$Res>
    implements $VendorCashAccountCopyWith<$Res> {
  factory _$VendorCashAccountCopyWith(
    _VendorCashAccount value,
    $Res Function(_VendorCashAccount) _then,
  ) = __$VendorCashAccountCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    CashAccountType type,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class __$VendorCashAccountCopyWithImpl<$Res>
    implements _$VendorCashAccountCopyWith<$Res> {
  __$VendorCashAccountCopyWithImpl(this._self, this._then);

  final _VendorCashAccount _self;
  final $Res Function(_VendorCashAccount) _then;

  /// Create a copy of VendorCashAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _VendorCashAccount(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CashAccountType,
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
