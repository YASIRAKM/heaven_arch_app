// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_return_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialReturnLine {
  String get itemName;
  Decimal get quantity;
  String get unit;
  Decimal get rate;
  Decimal get amount;

  /// Create a copy of MaterialReturnLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialReturnLineCopyWith<MaterialReturnLine> get copyWith =>
      _$MaterialReturnLineCopyWithImpl<MaterialReturnLine>(
        this as MaterialReturnLine,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialReturnLine &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, quantity, unit, rate, amount);

  @override
  String toString() {
    return 'MaterialReturnLine(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $MaterialReturnLineCopyWith<$Res> {
  factory $MaterialReturnLineCopyWith(
    MaterialReturnLine value,
    $Res Function(MaterialReturnLine) _then,
  ) = _$MaterialReturnLineCopyWithImpl;
  @useResult
  $Res call({
    String itemName,
    Decimal quantity,
    String unit,
    Decimal rate,
    Decimal amount,
  });
}

/// @nodoc
class _$MaterialReturnLineCopyWithImpl<$Res>
    implements $MaterialReturnLineCopyWith<$Res> {
  _$MaterialReturnLineCopyWithImpl(this._self, this._then);

  final MaterialReturnLine _self;
  final $Res Function(MaterialReturnLine) _then;

  /// Create a copy of MaterialReturnLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
    Object? amount = null,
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
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialReturnLine].
extension MaterialReturnLinePatterns on MaterialReturnLine {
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
    TResult Function(_MaterialReturnLine value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLine() when $default != null:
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
    TResult Function(_MaterialReturnLine value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLine():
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
    TResult? Function(_MaterialReturnLine value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLine() when $default != null:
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
      Decimal amount,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLine() when $default != null:
        return $default(
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.amount,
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
      String itemName,
      Decimal quantity,
      String unit,
      Decimal rate,
      Decimal amount,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLine():
        return $default(
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.amount,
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
      String itemName,
      Decimal quantity,
      String unit,
      Decimal rate,
      Decimal amount,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLine() when $default != null:
        return $default(
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.amount,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MaterialReturnLine implements MaterialReturnLine {
  const _MaterialReturnLine({
    required this.itemName,
    required this.quantity,
    required this.unit,
    required this.rate,
    required this.amount,
  });

  @override
  final String itemName;
  @override
  final Decimal quantity;
  @override
  final String unit;
  @override
  final Decimal rate;
  @override
  final Decimal amount;

  /// Create a copy of MaterialReturnLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialReturnLineCopyWith<_MaterialReturnLine> get copyWith =>
      __$MaterialReturnLineCopyWithImpl<_MaterialReturnLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialReturnLine &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, quantity, unit, rate, amount);

  @override
  String toString() {
    return 'MaterialReturnLine(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class _$MaterialReturnLineCopyWith<$Res>
    implements $MaterialReturnLineCopyWith<$Res> {
  factory _$MaterialReturnLineCopyWith(
    _MaterialReturnLine value,
    $Res Function(_MaterialReturnLine) _then,
  ) = __$MaterialReturnLineCopyWithImpl;
  @override
  @useResult
  $Res call({
    String itemName,
    Decimal quantity,
    String unit,
    Decimal rate,
    Decimal amount,
  });
}

/// @nodoc
class __$MaterialReturnLineCopyWithImpl<$Res>
    implements _$MaterialReturnLineCopyWith<$Res> {
  __$MaterialReturnLineCopyWithImpl(this._self, this._then);

  final _MaterialReturnLine _self;
  final $Res Function(_MaterialReturnLine) _then;

  /// Create a copy of MaterialReturnLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
    Object? amount = null,
  }) {
    return _then(
      _MaterialReturnLine(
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
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
