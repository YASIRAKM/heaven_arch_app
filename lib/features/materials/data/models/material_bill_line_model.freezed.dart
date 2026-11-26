// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_bill_line_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialBillLineModel {
  String get id;
  String get itemName;
  @DecimalConverter()
  Decimal get quantity;
  String get unit;
  @DecimalConverter()
  Decimal get rate;
  @DecimalConverter()
  Decimal get amount;
  bool get isReturn;
  int get sortOrder;

  /// Create a copy of MaterialBillLineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialBillLineModelCopyWith<MaterialBillLineModel> get copyWith =>
      _$MaterialBillLineModelCopyWithImpl<MaterialBillLineModel>(
        this as MaterialBillLineModel,
        _$identity,
      );

  /// Serializes this MaterialBillLineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialBillLineModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemName,
    quantity,
    unit,
    rate,
    amount,
    isReturn,
    sortOrder,
  );

  @override
  String toString() {
    return 'MaterialBillLineModel(id: $id, itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount, isReturn: $isReturn, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $MaterialBillLineModelCopyWith<$Res> {
  factory $MaterialBillLineModelCopyWith(
    MaterialBillLineModel value,
    $Res Function(MaterialBillLineModel) _then,
  ) = _$MaterialBillLineModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
    @DecimalConverter() Decimal amount,
    bool isReturn,
    int sortOrder,
  });
}

/// @nodoc
class _$MaterialBillLineModelCopyWithImpl<$Res>
    implements $MaterialBillLineModelCopyWith<$Res> {
  _$MaterialBillLineModelCopyWithImpl(this._self, this._then);

  final MaterialBillLineModel _self;
  final $Res Function(MaterialBillLineModel) _then;

  /// Create a copy of MaterialBillLineModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
    Object? amount = null,
    Object? isReturn = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
        isReturn: null == isReturn
            ? _self.isReturn
            : isReturn // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialBillLineModel].
extension MaterialBillLineModelPatterns on MaterialBillLineModel {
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
    TResult Function(_MaterialBillLineModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLineModel() when $default != null:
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
    TResult Function(_MaterialBillLineModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLineModel():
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
    TResult? Function(_MaterialBillLineModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLineModel() when $default != null:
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
      String itemName,
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
      @DecimalConverter() Decimal amount,
      bool isReturn,
      int sortOrder,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLineModel() when $default != null:
        return $default(
          _that.id,
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.amount,
          _that.isReturn,
          _that.sortOrder,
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
      String itemName,
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
      @DecimalConverter() Decimal amount,
      bool isReturn,
      int sortOrder,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLineModel():
        return $default(
          _that.id,
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.amount,
          _that.isReturn,
          _that.sortOrder,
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
      String itemName,
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
      @DecimalConverter() Decimal amount,
      bool isReturn,
      int sortOrder,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLineModel() when $default != null:
        return $default(
          _that.id,
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.amount,
          _that.isReturn,
          _that.sortOrder,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MaterialBillLineModel extends MaterialBillLineModel {
  const _MaterialBillLineModel({
    required this.id,
    required this.itemName,
    @DecimalConverter() required this.quantity,
    required this.unit,
    @DecimalConverter() required this.rate,
    @DecimalConverter() required this.amount,
    required this.isReturn,
    required this.sortOrder,
  }) : super._();
  factory _MaterialBillLineModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillLineModelFromJson(json);

  @override
  final String id;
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
  @override
  final bool isReturn;
  @override
  final int sortOrder;

  /// Create a copy of MaterialBillLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialBillLineModelCopyWith<_MaterialBillLineModel> get copyWith =>
      __$MaterialBillLineModelCopyWithImpl<_MaterialBillLineModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$MaterialBillLineModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialBillLineModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemName,
    quantity,
    unit,
    rate,
    amount,
    isReturn,
    sortOrder,
  );

  @override
  String toString() {
    return 'MaterialBillLineModel(id: $id, itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount, isReturn: $isReturn, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$MaterialBillLineModelCopyWith<$Res>
    implements $MaterialBillLineModelCopyWith<$Res> {
  factory _$MaterialBillLineModelCopyWith(
    _MaterialBillLineModel value,
    $Res Function(_MaterialBillLineModel) _then,
  ) = __$MaterialBillLineModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
    @DecimalConverter() Decimal amount,
    bool isReturn,
    int sortOrder,
  });
}

/// @nodoc
class __$MaterialBillLineModelCopyWithImpl<$Res>
    implements _$MaterialBillLineModelCopyWith<$Res> {
  __$MaterialBillLineModelCopyWithImpl(this._self, this._then);

  final _MaterialBillLineModel _self;
  final $Res Function(_MaterialBillLineModel) _then;

  /// Create a copy of MaterialBillLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
    Object? amount = null,
    Object? isReturn = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _MaterialBillLineModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
        isReturn: null == isReturn
            ? _self.isReturn
            : isReturn // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
