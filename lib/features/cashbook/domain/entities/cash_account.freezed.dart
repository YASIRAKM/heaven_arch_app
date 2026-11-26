// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashAccount {
  String get id;
  String get name;
  CashAccountType get type;
  Decimal get openingBalance;
  DateTime get openingDate;
  bool get isDefault;
  bool get isActive;
  Decimal get currentBalance;

  /// Create a copy of CashAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashAccountCopyWith<CashAccount> get copyWith =>
      _$CashAccountCopyWithImpl<CashAccount>(this as CashAccount, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.openingDate, openingDate) ||
                other.openingDate == openingDate) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.currentBalance, currentBalance) ||
                other.currentBalance == currentBalance));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    type,
    openingBalance,
    openingDate,
    isDefault,
    isActive,
    currentBalance,
  );

  @override
  String toString() {
    return 'CashAccount(id: $id, name: $name, type: $type, openingBalance: $openingBalance, openingDate: $openingDate, isDefault: $isDefault, isActive: $isActive, currentBalance: $currentBalance)';
  }
}

/// @nodoc
abstract mixin class $CashAccountCopyWith<$Res> {
  factory $CashAccountCopyWith(
    CashAccount value,
    $Res Function(CashAccount) _then,
  ) = _$CashAccountCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    CashAccountType type,
    Decimal openingBalance,
    DateTime openingDate,
    bool isDefault,
    bool isActive,
    Decimal currentBalance,
  });
}

/// @nodoc
class _$CashAccountCopyWithImpl<$Res> implements $CashAccountCopyWith<$Res> {
  _$CashAccountCopyWithImpl(this._self, this._then);

  final CashAccount _self;
  final $Res Function(CashAccount) _then;

  /// Create a copy of CashAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? openingBalance = null,
    Object? openingDate = null,
    Object? isDefault = null,
    Object? isActive = null,
    Object? currentBalance = null,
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
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        openingDate: null == openingDate
            ? _self.openingDate
            : openingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentBalance: null == currentBalance
            ? _self.currentBalance
            : currentBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CashAccount].
extension CashAccountPatterns on CashAccount {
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
    TResult Function(_CashAccount value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashAccount() when $default != null:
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
    TResult Function(_CashAccount value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccount():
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
    TResult? Function(_CashAccount value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccount() when $default != null:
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
      Decimal openingBalance,
      DateTime openingDate,
      bool isDefault,
      bool isActive,
      Decimal currentBalance,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashAccount() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.openingBalance,
          _that.openingDate,
          _that.isDefault,
          _that.isActive,
          _that.currentBalance,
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
      Decimal openingBalance,
      DateTime openingDate,
      bool isDefault,
      bool isActive,
      Decimal currentBalance,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccount():
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.openingBalance,
          _that.openingDate,
          _that.isDefault,
          _that.isActive,
          _that.currentBalance,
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
      Decimal openingBalance,
      DateTime openingDate,
      bool isDefault,
      bool isActive,
      Decimal currentBalance,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccount() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.openingBalance,
          _that.openingDate,
          _that.isDefault,
          _that.isActive,
          _that.currentBalance,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashAccount implements CashAccount {
  const _CashAccount({
    required this.id,
    required this.name,
    required this.type,
    required this.openingBalance,
    required this.openingDate,
    required this.isDefault,
    required this.isActive,
    required this.currentBalance,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final CashAccountType type;
  @override
  final Decimal openingBalance;
  @override
  final DateTime openingDate;
  @override
  final bool isDefault;
  @override
  final bool isActive;
  @override
  final Decimal currentBalance;

  /// Create a copy of CashAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashAccountCopyWith<_CashAccount> get copyWith =>
      __$CashAccountCopyWithImpl<_CashAccount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.openingDate, openingDate) ||
                other.openingDate == openingDate) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.currentBalance, currentBalance) ||
                other.currentBalance == currentBalance));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    type,
    openingBalance,
    openingDate,
    isDefault,
    isActive,
    currentBalance,
  );

  @override
  String toString() {
    return 'CashAccount(id: $id, name: $name, type: $type, openingBalance: $openingBalance, openingDate: $openingDate, isDefault: $isDefault, isActive: $isActive, currentBalance: $currentBalance)';
  }
}

/// @nodoc
abstract mixin class _$CashAccountCopyWith<$Res>
    implements $CashAccountCopyWith<$Res> {
  factory _$CashAccountCopyWith(
    _CashAccount value,
    $Res Function(_CashAccount) _then,
  ) = __$CashAccountCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    CashAccountType type,
    Decimal openingBalance,
    DateTime openingDate,
    bool isDefault,
    bool isActive,
    Decimal currentBalance,
  });
}

/// @nodoc
class __$CashAccountCopyWithImpl<$Res> implements _$CashAccountCopyWith<$Res> {
  __$CashAccountCopyWithImpl(this._self, this._then);

  final _CashAccount _self;
  final $Res Function(_CashAccount) _then;

  /// Create a copy of CashAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? openingBalance = null,
    Object? openingDate = null,
    Object? isDefault = null,
    Object? isActive = null,
    Object? currentBalance = null,
  }) {
    return _then(
      _CashAccount(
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
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        openingDate: null == openingDate
            ? _self.openingDate
            : openingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentBalance: null == currentBalance
            ? _self.currentBalance
            : currentBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// @nodoc
mixin _$CashAccountDraft {
  String get name;
  CashAccountType get type;
  Decimal get openingBalance;
  DateTime get openingDate;
  bool get isDefault;
  bool get isActive;

  /// Create a copy of CashAccountDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashAccountDraftCopyWith<CashAccountDraft> get copyWith =>
      _$CashAccountDraftCopyWithImpl<CashAccountDraft>(
        this as CashAccountDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashAccountDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.openingDate, openingDate) ||
                other.openingDate == openingDate) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    type,
    openingBalance,
    openingDate,
    isDefault,
    isActive,
  );

  @override
  String toString() {
    return 'CashAccountDraft(name: $name, type: $type, openingBalance: $openingBalance, openingDate: $openingDate, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $CashAccountDraftCopyWith<$Res> {
  factory $CashAccountDraftCopyWith(
    CashAccountDraft value,
    $Res Function(CashAccountDraft) _then,
  ) = _$CashAccountDraftCopyWithImpl;
  @useResult
  $Res call({
    String name,
    CashAccountType type,
    Decimal openingBalance,
    DateTime openingDate,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class _$CashAccountDraftCopyWithImpl<$Res>
    implements $CashAccountDraftCopyWith<$Res> {
  _$CashAccountDraftCopyWithImpl(this._self, this._then);

  final CashAccountDraft _self;
  final $Res Function(CashAccountDraft) _then;

  /// Create a copy of CashAccountDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? openingBalance = null,
    Object? openingDate = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _self.copyWith(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CashAccountType,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        openingDate: null == openingDate
            ? _self.openingDate
            : openingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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

/// Adds pattern-matching-related methods to [CashAccountDraft].
extension CashAccountDraftPatterns on CashAccountDraft {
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
    TResult Function(_CashAccountDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashAccountDraft() when $default != null:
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
    TResult Function(_CashAccountDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountDraft():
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
    TResult? Function(_CashAccountDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountDraft() when $default != null:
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
      String name,
      CashAccountType type,
      Decimal openingBalance,
      DateTime openingDate,
      bool isDefault,
      bool isActive,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashAccountDraft() when $default != null:
        return $default(
          _that.name,
          _that.type,
          _that.openingBalance,
          _that.openingDate,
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
      String name,
      CashAccountType type,
      Decimal openingBalance,
      DateTime openingDate,
      bool isDefault,
      bool isActive,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountDraft():
        return $default(
          _that.name,
          _that.type,
          _that.openingBalance,
          _that.openingDate,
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
      String name,
      CashAccountType type,
      Decimal openingBalance,
      DateTime openingDate,
      bool isDefault,
      bool isActive,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashAccountDraft() when $default != null:
        return $default(
          _that.name,
          _that.type,
          _that.openingBalance,
          _that.openingDate,
          _that.isDefault,
          _that.isActive,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashAccountDraft implements CashAccountDraft {
  const _CashAccountDraft({
    required this.name,
    required this.type,
    required this.openingBalance,
    required this.openingDate,
    required this.isDefault,
    required this.isActive,
  });

  @override
  final String name;
  @override
  final CashAccountType type;
  @override
  final Decimal openingBalance;
  @override
  final DateTime openingDate;
  @override
  final bool isDefault;
  @override
  final bool isActive;

  /// Create a copy of CashAccountDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashAccountDraftCopyWith<_CashAccountDraft> get copyWith =>
      __$CashAccountDraftCopyWithImpl<_CashAccountDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashAccountDraft &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.openingDate, openingDate) ||
                other.openingDate == openingDate) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    type,
    openingBalance,
    openingDate,
    isDefault,
    isActive,
  );

  @override
  String toString() {
    return 'CashAccountDraft(name: $name, type: $type, openingBalance: $openingBalance, openingDate: $openingDate, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$CashAccountDraftCopyWith<$Res>
    implements $CashAccountDraftCopyWith<$Res> {
  factory _$CashAccountDraftCopyWith(
    _CashAccountDraft value,
    $Res Function(_CashAccountDraft) _then,
  ) = __$CashAccountDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    CashAccountType type,
    Decimal openingBalance,
    DateTime openingDate,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class __$CashAccountDraftCopyWithImpl<$Res>
    implements _$CashAccountDraftCopyWith<$Res> {
  __$CashAccountDraftCopyWithImpl(this._self, this._then);

  final _CashAccountDraft _self;
  final $Res Function(_CashAccountDraft) _then;

  /// Create a copy of CashAccountDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? openingBalance = null,
    Object? openingDate = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _CashAccountDraft(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CashAccountType,
        openingBalance: null == openingBalance
            ? _self.openingBalance
            : openingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        openingDate: null == openingDate
            ? _self.openingDate
            : openingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
