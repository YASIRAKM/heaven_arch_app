// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_return_line_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialReturnLineModel {
  String get itemName;
  @DecimalConverter()
  Decimal get quantity;
  String get unit;
  @DecimalConverter()
  Decimal get rate;
  @DecimalConverter()
  Decimal get amount;

  /// Create a copy of MaterialReturnLineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialReturnLineModelCopyWith<MaterialReturnLineModel> get copyWith =>
      _$MaterialReturnLineModelCopyWithImpl<MaterialReturnLineModel>(
        this as MaterialReturnLineModel,
        _$identity,
      );

  /// Serializes this MaterialReturnLineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialReturnLineModel &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, quantity, unit, rate, amount);

  @override
  String toString() {
    return 'MaterialReturnLineModel(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $MaterialReturnLineModelCopyWith<$Res> {
  factory $MaterialReturnLineModelCopyWith(
    MaterialReturnLineModel value,
    $Res Function(MaterialReturnLineModel) _then,
  ) = _$MaterialReturnLineModelCopyWithImpl;
  @useResult
  $Res call({
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
    @DecimalConverter() Decimal amount,
  });
}

/// @nodoc
class _$MaterialReturnLineModelCopyWithImpl<$Res>
    implements $MaterialReturnLineModelCopyWith<$Res> {
  _$MaterialReturnLineModelCopyWithImpl(this._self, this._then);

  final MaterialReturnLineModel _self;
  final $Res Function(MaterialReturnLineModel) _then;

  /// Create a copy of MaterialReturnLineModel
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

/// Adds pattern-matching-related methods to [MaterialReturnLineModel].
extension MaterialReturnLineModelPatterns on MaterialReturnLineModel {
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
    TResult Function(_MaterialReturnLineModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineModel() when $default != null:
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
    TResult Function(_MaterialReturnLineModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineModel():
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
    TResult? Function(_MaterialReturnLineModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineModel() when $default != null:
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
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
      @DecimalConverter() Decimal amount,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineModel() when $default != null:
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
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
      @DecimalConverter() Decimal amount,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineModel():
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
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
      @DecimalConverter() Decimal amount,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineModel() when $default != null:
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
@JsonSerializable()
class _MaterialReturnLineModel extends MaterialReturnLineModel {
  const _MaterialReturnLineModel({
    required this.itemName,
    @DecimalConverter() required this.quantity,
    required this.unit,
    @DecimalConverter() required this.rate,
    @DecimalConverter() required this.amount,
  }) : super._();
  factory _MaterialReturnLineModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnLineModelFromJson(json);

  @override
  final String itemName;
  @override
  @DecimalConverter()
  final Decimal quantity;
  @override
  final String unit;
  @override
  @DecimalConverter()
  final Decimal rate;
  @override
  @DecimalConverter()
  final Decimal amount;

  /// Create a copy of MaterialReturnLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialReturnLineModelCopyWith<_MaterialReturnLineModel> get copyWith =>
      __$MaterialReturnLineModelCopyWithImpl<_MaterialReturnLineModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$MaterialReturnLineModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialReturnLineModel &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, quantity, unit, rate, amount);

  @override
  String toString() {
    return 'MaterialReturnLineModel(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class _$MaterialReturnLineModelCopyWith<$Res>
    implements $MaterialReturnLineModelCopyWith<$Res> {
  factory _$MaterialReturnLineModelCopyWith(
    _MaterialReturnLineModel value,
    $Res Function(_MaterialReturnLineModel) _then,
  ) = __$MaterialReturnLineModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
    @DecimalConverter() Decimal amount,
  });
}

/// @nodoc
class __$MaterialReturnLineModelCopyWithImpl<$Res>
    implements _$MaterialReturnLineModelCopyWith<$Res> {
  __$MaterialReturnLineModelCopyWithImpl(this._self, this._then);

  final _MaterialReturnLineModel _self;
  final $Res Function(_MaterialReturnLineModel) _then;

  /// Create a copy of MaterialReturnLineModel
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
      _MaterialReturnLineModel(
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
