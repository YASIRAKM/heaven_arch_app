// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_capture_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfirmCaptureInput {
  Decimal? get confirmedNetAmount;
  String? get cashAccountId;
  bool get paidFromCashAccount;

  /// Create a copy of ConfirmCaptureInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConfirmCaptureInputCopyWith<ConfirmCaptureInput> get copyWith =>
      _$ConfirmCaptureInputCopyWithImpl<ConfirmCaptureInput>(
        this as ConfirmCaptureInput,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfirmCaptureInput &&
            (identical(other.confirmedNetAmount, confirmedNetAmount) ||
                other.confirmedNetAmount == confirmedNetAmount) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paidFromCashAccount, paidFromCashAccount) ||
                other.paidFromCashAccount == paidFromCashAccount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    confirmedNetAmount,
    cashAccountId,
    paidFromCashAccount,
  );

  @override
  String toString() {
    return 'ConfirmCaptureInput(confirmedNetAmount: $confirmedNetAmount, cashAccountId: $cashAccountId, paidFromCashAccount: $paidFromCashAccount)';
  }
}

/// @nodoc
abstract mixin class $ConfirmCaptureInputCopyWith<$Res> {
  factory $ConfirmCaptureInputCopyWith(
    ConfirmCaptureInput value,
    $Res Function(ConfirmCaptureInput) _then,
  ) = _$ConfirmCaptureInputCopyWithImpl;
  @useResult
  $Res call({
    Decimal? confirmedNetAmount,
    String? cashAccountId,
    bool paidFromCashAccount,
  });
}

/// @nodoc
class _$ConfirmCaptureInputCopyWithImpl<$Res>
    implements $ConfirmCaptureInputCopyWith<$Res> {
  _$ConfirmCaptureInputCopyWithImpl(this._self, this._then);

  final ConfirmCaptureInput _self;
  final $Res Function(ConfirmCaptureInput) _then;

  /// Create a copy of ConfirmCaptureInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? confirmedNetAmount = freezed,
    Object? cashAccountId = freezed,
    Object? paidFromCashAccount = null,
  }) {
    return _then(
      _self.copyWith(
        confirmedNetAmount: freezed == confirmedNetAmount
            ? _self.confirmedNetAmount
            : confirmedNetAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paidFromCashAccount: null == paidFromCashAccount
            ? _self.paidFromCashAccount
            : paidFromCashAccount // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ConfirmCaptureInput].
extension ConfirmCaptureInputPatterns on ConfirmCaptureInput {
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
    TResult Function(_ConfirmCaptureInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ConfirmCaptureInput() when $default != null:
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
    TResult Function(_ConfirmCaptureInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ConfirmCaptureInput():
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
    TResult? Function(_ConfirmCaptureInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ConfirmCaptureInput() when $default != null:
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
      Decimal? confirmedNetAmount,
      String? cashAccountId,
      bool paidFromCashAccount,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ConfirmCaptureInput() when $default != null:
        return $default(
          _that.confirmedNetAmount,
          _that.cashAccountId,
          _that.paidFromCashAccount,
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
      Decimal? confirmedNetAmount,
      String? cashAccountId,
      bool paidFromCashAccount,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ConfirmCaptureInput():
        return $default(
          _that.confirmedNetAmount,
          _that.cashAccountId,
          _that.paidFromCashAccount,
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
      Decimal? confirmedNetAmount,
      String? cashAccountId,
      bool paidFromCashAccount,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ConfirmCaptureInput() when $default != null:
        return $default(
          _that.confirmedNetAmount,
          _that.cashAccountId,
          _that.paidFromCashAccount,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ConfirmCaptureInput implements ConfirmCaptureInput {
  const _ConfirmCaptureInput({
    required this.confirmedNetAmount,
    this.cashAccountId,
    this.paidFromCashAccount = true,
  });

  @override
  final Decimal? confirmedNetAmount;
  @override
  final String? cashAccountId;
  @override
  @JsonKey()
  final bool paidFromCashAccount;

  /// Create a copy of ConfirmCaptureInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ConfirmCaptureInputCopyWith<_ConfirmCaptureInput> get copyWith =>
      __$ConfirmCaptureInputCopyWithImpl<_ConfirmCaptureInput>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ConfirmCaptureInput &&
            (identical(other.confirmedNetAmount, confirmedNetAmount) ||
                other.confirmedNetAmount == confirmedNetAmount) &&
            (identical(other.cashAccountId, cashAccountId) ||
                other.cashAccountId == cashAccountId) &&
            (identical(other.paidFromCashAccount, paidFromCashAccount) ||
                other.paidFromCashAccount == paidFromCashAccount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    confirmedNetAmount,
    cashAccountId,
    paidFromCashAccount,
  );

  @override
  String toString() {
    return 'ConfirmCaptureInput(confirmedNetAmount: $confirmedNetAmount, cashAccountId: $cashAccountId, paidFromCashAccount: $paidFromCashAccount)';
  }
}

/// @nodoc
abstract mixin class _$ConfirmCaptureInputCopyWith<$Res>
    implements $ConfirmCaptureInputCopyWith<$Res> {
  factory _$ConfirmCaptureInputCopyWith(
    _ConfirmCaptureInput value,
    $Res Function(_ConfirmCaptureInput) _then,
  ) = __$ConfirmCaptureInputCopyWithImpl;
  @override
  @useResult
  $Res call({
    Decimal? confirmedNetAmount,
    String? cashAccountId,
    bool paidFromCashAccount,
  });
}

/// @nodoc
class __$ConfirmCaptureInputCopyWithImpl<$Res>
    implements _$ConfirmCaptureInputCopyWith<$Res> {
  __$ConfirmCaptureInputCopyWithImpl(this._self, this._then);

  final _ConfirmCaptureInput _self;
  final $Res Function(_ConfirmCaptureInput) _then;

  /// Create a copy of ConfirmCaptureInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? confirmedNetAmount = freezed,
    Object? cashAccountId = freezed,
    Object? paidFromCashAccount = null,
  }) {
    return _then(
      _ConfirmCaptureInput(
        confirmedNetAmount: freezed == confirmedNetAmount
            ? _self.confirmedNetAmount
            : confirmedNetAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        cashAccountId: freezed == cashAccountId
            ? _self.cashAccountId
            : cashAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paidFromCashAccount: null == paidFromCashAccount
            ? _self.paidFromCashAccount
            : paidFromCashAccount // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
