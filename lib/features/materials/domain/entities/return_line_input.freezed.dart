// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_line_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnLineInput {
  String get itemName;
  Decimal get quantity;
  String get unit;
  Decimal get rate;

  /// Create a copy of ReturnLineInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnLineInputCopyWith<ReturnLineInput> get copyWith =>
      _$ReturnLineInputCopyWithImpl<ReturnLineInput>(
        this as ReturnLineInput,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnLineInput &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemName, quantity, unit, rate);

  @override
  String toString() {
    return 'ReturnLineInput(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate)';
  }
}

/// @nodoc
abstract mixin class $ReturnLineInputCopyWith<$Res> {
  factory $ReturnLineInputCopyWith(
    ReturnLineInput value,
    $Res Function(ReturnLineInput) _then,
  ) = _$ReturnLineInputCopyWithImpl;
  @useResult
  $Res call({String itemName, Decimal quantity, String unit, Decimal rate});
}

/// @nodoc
class _$ReturnLineInputCopyWithImpl<$Res>
    implements $ReturnLineInputCopyWith<$Res> {
  _$ReturnLineInputCopyWithImpl(this._self, this._then);

  final ReturnLineInput _self;
  final $Res Function(ReturnLineInput) _then;

  /// Create a copy of ReturnLineInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
  }) {
    return _then(
      _self.copyWith(
        itemName: null == itemName
            ? _self.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _self.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        unit: null == unit
            ? _self.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _self.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReturnLineInput].
extension ReturnLineInputPatterns on ReturnLineInput {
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
    TResult Function(_ReturnLineInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnLineInput() when $default != null:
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
    TResult Function(_ReturnLineInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnLineInput():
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
    TResult? Function(_ReturnLineInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnLineInput() when $default != null:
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
      String itemName,
      Decimal quantity,
      String unit,
      Decimal rate,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnLineInput() when $default != null:
        return $default(_that.itemName, _that.quantity, _that.unit, _that.rate);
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
      String itemName,
      Decimal quantity,
      String unit,
      Decimal rate,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnLineInput():
        return $default(_that.itemName, _that.quantity, _that.unit, _that.rate);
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
      String itemName,
      Decimal quantity,
      String unit,
      Decimal rate,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnLineInput() when $default != null:
        return $default(_that.itemName, _that.quantity, _that.unit, _that.rate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReturnLineInput implements ReturnLineInput {
  const _ReturnLineInput({
    required this.itemName,
    required this.quantity,
    required this.unit,
    required this.rate,
  });

  @override
  final String itemName;
  @override
  final Decimal quantity;
  @override
  final String unit;
  @override
  final Decimal rate;

  /// Create a copy of ReturnLineInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReturnLineInputCopyWith<_ReturnLineInput> get copyWith =>
      __$ReturnLineInputCopyWithImpl<_ReturnLineInput>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReturnLineInput &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemName, quantity, unit, rate);

  @override
  String toString() {
    return 'ReturnLineInput(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate)';
  }
}

/// @nodoc
abstract mixin class _$ReturnLineInputCopyWith<$Res>
    implements $ReturnLineInputCopyWith<$Res> {
  factory _$ReturnLineInputCopyWith(
    _ReturnLineInput value,
    $Res Function(_ReturnLineInput) _then,
  ) = __$ReturnLineInputCopyWithImpl;
  @override
  @useResult
  $Res call({String itemName, Decimal quantity, String unit, Decimal rate});
}

/// @nodoc
class __$ReturnLineInputCopyWithImpl<$Res>
    implements _$ReturnLineInputCopyWith<$Res> {
  __$ReturnLineInputCopyWithImpl(this._self, this._then);

  final _ReturnLineInput _self;
  final $Res Function(_ReturnLineInput) _then;

  /// Create a copy of ReturnLineInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
  }) {
    return _then(
      _ReturnLineInput(
        itemName: null == itemName
            ? _self.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _self.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        unit: null == unit
            ? _self.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _self.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
