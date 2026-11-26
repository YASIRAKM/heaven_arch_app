// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_return_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialReturnLineRequestModel {
  String get itemName;
  @DecimalConverter()
  Decimal get quantity;
  String get unit;
  @DecimalConverter()
  Decimal get rate;

  /// Create a copy of MaterialReturnLineRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialReturnLineRequestModelCopyWith<MaterialReturnLineRequestModel>
  get copyWith =>
      _$MaterialReturnLineRequestModelCopyWithImpl<
        MaterialReturnLineRequestModel
      >(this as MaterialReturnLineRequestModel, _$identity);

  /// Serializes this MaterialReturnLineRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialReturnLineRequestModel &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemName, quantity, unit, rate);

  @override
  String toString() {
    return 'MaterialReturnLineRequestModel(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate)';
  }
}

/// @nodoc
abstract mixin class $MaterialReturnLineRequestModelCopyWith<$Res> {
  factory $MaterialReturnLineRequestModelCopyWith(
    MaterialReturnLineRequestModel value,
    $Res Function(MaterialReturnLineRequestModel) _then,
  ) = _$MaterialReturnLineRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
  });
}

/// @nodoc
class _$MaterialReturnLineRequestModelCopyWithImpl<$Res>
    implements $MaterialReturnLineRequestModelCopyWith<$Res> {
  _$MaterialReturnLineRequestModelCopyWithImpl(this._self, this._then);

  final MaterialReturnLineRequestModel _self;
  final $Res Function(MaterialReturnLineRequestModel) _then;

  /// Create a copy of MaterialReturnLineRequestModel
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

/// Adds pattern-matching-related methods to [MaterialReturnLineRequestModel].
extension MaterialReturnLineRequestModelPatterns
    on MaterialReturnLineRequestModel {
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
    TResult Function(_MaterialReturnLineRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineRequestModel() when $default != null:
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
    TResult Function(_MaterialReturnLineRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineRequestModel():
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
    TResult? Function(_MaterialReturnLineRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineRequestModel() when $default != null:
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
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineRequestModel() when $default != null:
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
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineRequestModel():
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
      @DecimalConverter() Decimal quantity,
      String unit,
      @DecimalConverter() Decimal rate,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnLineRequestModel() when $default != null:
        return $default(_that.itemName, _that.quantity, _that.unit, _that.rate);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MaterialReturnLineRequestModel
    implements MaterialReturnLineRequestModel {
  const _MaterialReturnLineRequestModel({
    required this.itemName,
    @DecimalConverter() required this.quantity,
    required this.unit,
    @DecimalConverter() required this.rate,
  });
  factory _MaterialReturnLineRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnLineRequestModelFromJson(json);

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

  /// Create a copy of MaterialReturnLineRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialReturnLineRequestModelCopyWith<_MaterialReturnLineRequestModel>
  get copyWith =>
      __$MaterialReturnLineRequestModelCopyWithImpl<
        _MaterialReturnLineRequestModel
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MaterialReturnLineRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialReturnLineRequestModel &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemName, quantity, unit, rate);

  @override
  String toString() {
    return 'MaterialReturnLineRequestModel(itemName: $itemName, quantity: $quantity, unit: $unit, rate: $rate)';
  }
}

/// @nodoc
abstract mixin class _$MaterialReturnLineRequestModelCopyWith<$Res>
    implements $MaterialReturnLineRequestModelCopyWith<$Res> {
  factory _$MaterialReturnLineRequestModelCopyWith(
    _MaterialReturnLineRequestModel value,
    $Res Function(_MaterialReturnLineRequestModel) _then,
  ) = __$MaterialReturnLineRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String itemName,
    @DecimalConverter() Decimal quantity,
    String unit,
    @DecimalConverter() Decimal rate,
  });
}

/// @nodoc
class __$MaterialReturnLineRequestModelCopyWithImpl<$Res>
    implements _$MaterialReturnLineRequestModelCopyWith<$Res> {
  __$MaterialReturnLineRequestModelCopyWithImpl(this._self, this._then);

  final _MaterialReturnLineRequestModel _self;
  final $Res Function(_MaterialReturnLineRequestModel) _then;

  /// Create a copy of MaterialReturnLineRequestModel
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
      _MaterialReturnLineRequestModel(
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

/// @nodoc
mixin _$MaterialReturnRequestModel {
  @DateOnlyConverter()
  DateTime get returnDate;
  String? get reason;
  List<MaterialReturnLineRequestModel> get lines;

  /// Create a copy of MaterialReturnRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialReturnRequestModelCopyWith<MaterialReturnRequestModel>
  get copyWith =>
      _$MaterialReturnRequestModelCopyWithImpl<MaterialReturnRequestModel>(
        this as MaterialReturnRequestModel,
        _$identity,
      );

  /// Serializes this MaterialReturnRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialReturnRequestModel &&
            (identical(other.returnDate, returnDate) ||
                other.returnDate == returnDate) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other.lines, lines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    returnDate,
    reason,
    const DeepCollectionEquality().hash(lines),
  );

  @override
  String toString() {
    return 'MaterialReturnRequestModel(returnDate: $returnDate, reason: $reason, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $MaterialReturnRequestModelCopyWith<$Res> {
  factory $MaterialReturnRequestModelCopyWith(
    MaterialReturnRequestModel value,
    $Res Function(MaterialReturnRequestModel) _then,
  ) = _$MaterialReturnRequestModelCopyWithImpl;
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime returnDate,
    String? reason,
    List<MaterialReturnLineRequestModel> lines,
  });
}

/// @nodoc
class _$MaterialReturnRequestModelCopyWithImpl<$Res>
    implements $MaterialReturnRequestModelCopyWith<$Res> {
  _$MaterialReturnRequestModelCopyWithImpl(this._self, this._then);

  final MaterialReturnRequestModel _self;
  final $Res Function(MaterialReturnRequestModel) _then;

  /// Create a copy of MaterialReturnRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? returnDate = null,
    Object? reason = freezed,
    Object? lines = null,
  }) {
    return _then(
      _self.copyWith(
        returnDate: null == returnDate
            ? _self.returnDate
            : returnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturnLineRequestModel>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialReturnRequestModel].
extension MaterialReturnRequestModelPatterns on MaterialReturnRequestModel {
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
    TResult Function(_MaterialReturnRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnRequestModel() when $default != null:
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
    TResult Function(_MaterialReturnRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnRequestModel():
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
    TResult? Function(_MaterialReturnRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnRequestModel() when $default != null:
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
      @DateOnlyConverter() DateTime returnDate,
      String? reason,
      List<MaterialReturnLineRequestModel> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnRequestModel() when $default != null:
        return $default(_that.returnDate, _that.reason, _that.lines);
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
      @DateOnlyConverter() DateTime returnDate,
      String? reason,
      List<MaterialReturnLineRequestModel> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnRequestModel():
        return $default(_that.returnDate, _that.reason, _that.lines);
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
      @DateOnlyConverter() DateTime returnDate,
      String? reason,
      List<MaterialReturnLineRequestModel> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnRequestModel() when $default != null:
        return $default(_that.returnDate, _that.reason, _that.lines);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MaterialReturnRequestModel implements MaterialReturnRequestModel {
  const _MaterialReturnRequestModel({
    @DateOnlyConverter() required this.returnDate,
    required this.reason,
    required final List<MaterialReturnLineRequestModel> lines,
  }) : _lines = lines;
  factory _MaterialReturnRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnRequestModelFromJson(json);

  @override
  @DateOnlyConverter()
  final DateTime returnDate;
  @override
  final String? reason;
  final List<MaterialReturnLineRequestModel> _lines;
  @override
  List<MaterialReturnLineRequestModel> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of MaterialReturnRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialReturnRequestModelCopyWith<_MaterialReturnRequestModel>
  get copyWith =>
      __$MaterialReturnRequestModelCopyWithImpl<_MaterialReturnRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$MaterialReturnRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialReturnRequestModel &&
            (identical(other.returnDate, returnDate) ||
                other.returnDate == returnDate) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    returnDate,
    reason,
    const DeepCollectionEquality().hash(_lines),
  );

  @override
  String toString() {
    return 'MaterialReturnRequestModel(returnDate: $returnDate, reason: $reason, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$MaterialReturnRequestModelCopyWith<$Res>
    implements $MaterialReturnRequestModelCopyWith<$Res> {
  factory _$MaterialReturnRequestModelCopyWith(
    _MaterialReturnRequestModel value,
    $Res Function(_MaterialReturnRequestModel) _then,
  ) = __$MaterialReturnRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @DateOnlyConverter() DateTime returnDate,
    String? reason,
    List<MaterialReturnLineRequestModel> lines,
  });
}

/// @nodoc
class __$MaterialReturnRequestModelCopyWithImpl<$Res>
    implements _$MaterialReturnRequestModelCopyWith<$Res> {
  __$MaterialReturnRequestModelCopyWithImpl(this._self, this._then);

  final _MaterialReturnRequestModel _self;
  final $Res Function(_MaterialReturnRequestModel) _then;

  /// Create a copy of MaterialReturnRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnDate = null,
    Object? reason = freezed,
    Object? lines = null,
  }) {
    return _then(
      _MaterialReturnRequestModel(
        returnDate: null == returnDate
            ? _self.returnDate
            : returnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturnLineRequestModel>,
      ),
    );
  }
}
