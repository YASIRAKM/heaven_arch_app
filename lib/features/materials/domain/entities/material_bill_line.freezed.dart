// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_bill_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialBillLine {
  String get id;
  String get itemName;
  Decimal get quantity;
  String get unit;
  Decimal get rate;
  Decimal get amount;
  bool get isReturn;
  int get sortOrder;

  /// Create a copy of MaterialBillLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialBillLineCopyWith<MaterialBillLine> get copyWith =>
      _$MaterialBillLineCopyWithImpl<MaterialBillLine>(
        this as MaterialBillLine,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialBillLine &&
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
    return 'MaterialBillLine(id: $id, itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount, isReturn: $isReturn, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $MaterialBillLineCopyWith<$Res> {
  factory $MaterialBillLineCopyWith(
    MaterialBillLine value,
    $Res Function(MaterialBillLine) _then,
  ) = _$MaterialBillLineCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String itemName,
    Decimal quantity,
    String unit,
    Decimal rate,
    Decimal amount,
    bool isReturn,
    int sortOrder,
  });
}

/// @nodoc
class _$MaterialBillLineCopyWithImpl<$Res>
    implements $MaterialBillLineCopyWith<$Res> {
  _$MaterialBillLineCopyWithImpl(this._self, this._then);

  final MaterialBillLine _self;
  final $Res Function(MaterialBillLine) _then;

  /// Create a copy of MaterialBillLine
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

/// Adds pattern-matching-related methods to [MaterialBillLine].
extension MaterialBillLinePatterns on MaterialBillLine {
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
    TResult Function(_MaterialBillLine value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLine() when $default != null:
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
    TResult Function(_MaterialBillLine value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLine():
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
    TResult? Function(_MaterialBillLine value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLine() when $default != null:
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
      Decimal quantity,
      String unit,
      Decimal rate,
      Decimal amount,
      bool isReturn,
      int sortOrder,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLine() when $default != null:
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
      Decimal quantity,
      String unit,
      Decimal rate,
      Decimal amount,
      bool isReturn,
      int sortOrder,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLine():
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
      Decimal quantity,
      String unit,
      Decimal rate,
      Decimal amount,
      bool isReturn,
      int sortOrder,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillLine() when $default != null:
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

class _MaterialBillLine implements MaterialBillLine {
  const _MaterialBillLine({
    required this.id,
    required this.itemName,
    required this.quantity,
    required this.unit,
    required this.rate,
    required this.amount,
    required this.isReturn,
    required this.sortOrder,
  });

  @override
  final String id;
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
  @override
  final bool isReturn;
  @override
  final int sortOrder;

  /// Create a copy of MaterialBillLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialBillLineCopyWith<_MaterialBillLine> get copyWith =>
      __$MaterialBillLineCopyWithImpl<_MaterialBillLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialBillLine &&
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
    return 'MaterialBillLine(id: $id, itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, amount: $amount, isReturn: $isReturn, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$MaterialBillLineCopyWith<$Res>
    implements $MaterialBillLineCopyWith<$Res> {
  factory _$MaterialBillLineCopyWith(
    _MaterialBillLine value,
    $Res Function(_MaterialBillLine) _then,
  ) = __$MaterialBillLineCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String itemName,
    Decimal quantity,
    String unit,
    Decimal rate,
    Decimal amount,
    bool isReturn,
    int sortOrder,
  });
}

/// @nodoc
class __$MaterialBillLineCopyWithImpl<$Res>
    implements _$MaterialBillLineCopyWith<$Res> {
  __$MaterialBillLineCopyWithImpl(this._self, this._then);

  final _MaterialBillLine _self;
  final $Res Function(_MaterialBillLine) _then;

  /// Create a copy of MaterialBillLine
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
      _MaterialBillLine(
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
