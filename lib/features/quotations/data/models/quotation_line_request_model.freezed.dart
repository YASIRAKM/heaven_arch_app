// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_line_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationLineRequestModel {
  String get itemNo;
  String get description;
  @DecimalConverter()
  Decimal get laborAmount;
  @DecimalConverter()
  Decimal get materialAmount;
  int get sortOrder;

  /// Create a copy of QuotationLineRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationLineRequestModelCopyWith<QuotationLineRequestModel> get copyWith =>
      _$QuotationLineRequestModelCopyWithImpl<QuotationLineRequestModel>(
        this as QuotationLineRequestModel,
        _$identity,
      );

  /// Serializes this QuotationLineRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationLineRequestModel &&
            (identical(other.itemNo, itemNo) || other.itemNo == itemNo) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.laborAmount, laborAmount) ||
                other.laborAmount == laborAmount) &&
            (identical(other.materialAmount, materialAmount) ||
                other.materialAmount == materialAmount) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemNo,
    description,
    laborAmount,
    materialAmount,
    sortOrder,
  );

  @override
  String toString() {
    return 'QuotationLineRequestModel(itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $QuotationLineRequestModelCopyWith<$Res> {
  factory $QuotationLineRequestModelCopyWith(
    QuotationLineRequestModel value,
    $Res Function(QuotationLineRequestModel) _then,
  ) = _$QuotationLineRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String itemNo,
    String description,
    @DecimalConverter() Decimal laborAmount,
    @DecimalConverter() Decimal materialAmount,
    int sortOrder,
  });
}

/// @nodoc
class _$QuotationLineRequestModelCopyWithImpl<$Res>
    implements $QuotationLineRequestModelCopyWith<$Res> {
  _$QuotationLineRequestModelCopyWithImpl(this._self, this._then);

  final QuotationLineRequestModel _self;
  final $Res Function(QuotationLineRequestModel) _then;

  /// Create a copy of QuotationLineRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemNo = null,
    Object? description = null,
    Object? laborAmount = null,
    Object? materialAmount = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _self.copyWith(
        itemNo: null == itemNo
            ? _self.itemNo
            : itemNo // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        laborAmount: null == laborAmount
            ? _self.laborAmount
            : laborAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialAmount: null == materialAmount
            ? _self.materialAmount
            : materialAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationLineRequestModel].
extension QuotationLineRequestModelPatterns on QuotationLineRequestModel {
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
    TResult Function(_QuotationLineRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLineRequestModel() when $default != null:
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
    TResult Function(_QuotationLineRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineRequestModel():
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
    TResult? Function(_QuotationLineRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineRequestModel() when $default != null:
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
      String itemNo,
      String description,
      @DecimalConverter() Decimal laborAmount,
      @DecimalConverter() Decimal materialAmount,
      int sortOrder,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLineRequestModel() when $default != null:
        return $default(
          _that.itemNo,
          _that.description,
          _that.laborAmount,
          _that.materialAmount,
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
      String itemNo,
      String description,
      @DecimalConverter() Decimal laborAmount,
      @DecimalConverter() Decimal materialAmount,
      int sortOrder,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineRequestModel():
        return $default(
          _that.itemNo,
          _that.description,
          _that.laborAmount,
          _that.materialAmount,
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
      String itemNo,
      String description,
      @DecimalConverter() Decimal laborAmount,
      @DecimalConverter() Decimal materialAmount,
      int sortOrder,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineRequestModel() when $default != null:
        return $default(
          _that.itemNo,
          _that.description,
          _that.laborAmount,
          _that.materialAmount,
          _that.sortOrder,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QuotationLineRequestModel extends QuotationLineRequestModel {
  const _QuotationLineRequestModel({
    required this.itemNo,
    required this.description,
    @DecimalConverter() required this.laborAmount,
    @DecimalConverter() required this.materialAmount,
    required this.sortOrder,
  }) : super._();
  factory _QuotationLineRequestModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationLineRequestModelFromJson(json);

  @override
  final String itemNo;
  @override
  final String description;
  @override
  @DecimalConverter()
  final Decimal laborAmount;
  @override
  @DecimalConverter()
  final Decimal materialAmount;
  @override
  final int sortOrder;

  /// Create a copy of QuotationLineRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationLineRequestModelCopyWith<_QuotationLineRequestModel>
  get copyWith =>
      __$QuotationLineRequestModelCopyWithImpl<_QuotationLineRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationLineRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationLineRequestModel &&
            (identical(other.itemNo, itemNo) || other.itemNo == itemNo) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.laborAmount, laborAmount) ||
                other.laborAmount == laborAmount) &&
            (identical(other.materialAmount, materialAmount) ||
                other.materialAmount == materialAmount) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemNo,
    description,
    laborAmount,
    materialAmount,
    sortOrder,
  );

  @override
  String toString() {
    return 'QuotationLineRequestModel(itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$QuotationLineRequestModelCopyWith<$Res>
    implements $QuotationLineRequestModelCopyWith<$Res> {
  factory _$QuotationLineRequestModelCopyWith(
    _QuotationLineRequestModel value,
    $Res Function(_QuotationLineRequestModel) _then,
  ) = __$QuotationLineRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String itemNo,
    String description,
    @DecimalConverter() Decimal laborAmount,
    @DecimalConverter() Decimal materialAmount,
    int sortOrder,
  });
}

/// @nodoc
class __$QuotationLineRequestModelCopyWithImpl<$Res>
    implements _$QuotationLineRequestModelCopyWith<$Res> {
  __$QuotationLineRequestModelCopyWithImpl(this._self, this._then);

  final _QuotationLineRequestModel _self;
  final $Res Function(_QuotationLineRequestModel) _then;

  /// Create a copy of QuotationLineRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemNo = null,
    Object? description = null,
    Object? laborAmount = null,
    Object? materialAmount = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _QuotationLineRequestModel(
        itemNo: null == itemNo
            ? _self.itemNo
            : itemNo // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        laborAmount: null == laborAmount
            ? _self.laborAmount
            : laborAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialAmount: null == materialAmount
            ? _self.materialAmount
            : materialAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
