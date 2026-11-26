// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_draft_line_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CaptureDraftLineModel {
  String get itemName;
  @DecimalConverter()
  Decimal get quantity;
  String get unit;
  @DecimalConverter()
  Decimal get rate;
  bool get isReturn;

  /// Create a copy of CaptureDraftLineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CaptureDraftLineModelCopyWith<CaptureDraftLineModel> get copyWith =>
      _$CaptureDraftLineModelCopyWithImpl<CaptureDraftLineModel>(
        this as CaptureDraftLineModel,
        _$identity,
      );

  /// Serializes this CaptureDraftLineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CaptureDraftLineModel &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, quantity, unit, rate, isReturn);

  @override
  String toString() {
    return 'CaptureDraftLineModel(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, isReturn: $isReturn)';
  }
}

/// @nodoc
abstract mixin class $CaptureDraftLineModelCopyWith<$Res> {
  factory $CaptureDraftLineModelCopyWith(
    CaptureDraftLineModel value,
    $Res Function(CaptureDraftLineModel) _then,
  ) = _$CaptureDraftLineModelCopyWithImpl;
  @useResult
  $Res call({
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
    bool isReturn,
  });
}

/// @nodoc
class _$CaptureDraftLineModelCopyWithImpl<$Res>
    implements $CaptureDraftLineModelCopyWith<$Res> {
  _$CaptureDraftLineModelCopyWithImpl(this._self, this._then);

  final CaptureDraftLineModel _self;
  final $Res Function(CaptureDraftLineModel) _then;

  /// Create a copy of CaptureDraftLineModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
    Object? isReturn = null,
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
        isReturn: null == isReturn
            ? _self.isReturn
            : isReturn // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CaptureDraftLineModel].
extension CaptureDraftLineModelPatterns on CaptureDraftLineModel {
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
    TResult Function(_CaptureDraftLineModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftLineModel() when $default != null:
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
    TResult Function(_CaptureDraftLineModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftLineModel():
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
    TResult? Function(_CaptureDraftLineModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftLineModel() when $default != null:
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
      bool isReturn,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftLineModel() when $default != null:
        return $default(
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.isReturn,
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
      bool isReturn,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftLineModel():
        return $default(
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.isReturn,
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
      bool isReturn,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftLineModel() when $default != null:
        return $default(
          _that.itemName,
          _that.quantity,
          _that.unit,
          _that.rate,
          _that.isReturn,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CaptureDraftLineModel extends CaptureDraftLineModel {
  const _CaptureDraftLineModel({
    required this.itemName,
    @DecimalConverter() required this.quantity,
    required this.unit,
    @DecimalConverter() required this.rate,
    required this.isReturn,
  }) : super._();
  factory _CaptureDraftLineModel.fromJson(Map<String, dynamic> json) =>
      _$CaptureDraftLineModelFromJson(json);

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
  final bool isReturn;

  /// Create a copy of CaptureDraftLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CaptureDraftLineModelCopyWith<_CaptureDraftLineModel> get copyWith =>
      __$CaptureDraftLineModelCopyWithImpl<_CaptureDraftLineModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$CaptureDraftLineModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CaptureDraftLineModel &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, quantity, unit, rate, isReturn);

  @override
  String toString() {
    return 'CaptureDraftLineModel(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate, isReturn: $isReturn)';
  }
}

/// @nodoc
abstract mixin class _$CaptureDraftLineModelCopyWith<$Res>
    implements $CaptureDraftLineModelCopyWith<$Res> {
  factory _$CaptureDraftLineModelCopyWith(
    _CaptureDraftLineModel value,
    $Res Function(_CaptureDraftLineModel) _then,
  ) = __$CaptureDraftLineModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
    bool isReturn,
  });
}

/// @nodoc
class __$CaptureDraftLineModelCopyWithImpl<$Res>
    implements _$CaptureDraftLineModelCopyWith<$Res> {
  __$CaptureDraftLineModelCopyWithImpl(this._self, this._then);

  final _CaptureDraftLineModel _self;
  final $Res Function(_CaptureDraftLineModel) _then;

  /// Create a copy of CaptureDraftLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? rate = null,
    Object? isReturn = null,
  }) {
    return _then(
      _CaptureDraftLineModel(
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
        isReturn: null == isReturn
            ? _self.isReturn
            : isReturn // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
