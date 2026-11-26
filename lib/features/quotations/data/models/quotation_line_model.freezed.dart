// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_line_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationLineModel {
  String get id;
  String get itemNo;
  String get description;
  @DecimalConverter()
  Decimal get laborAmount;
  @DecimalConverter()
  Decimal get materialAmount;
  @DecimalConverter()
  Decimal get lineTotal;
  int get sortOrder;

  /// Create a copy of QuotationLineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationLineModelCopyWith<QuotationLineModel> get copyWith =>
      _$QuotationLineModelCopyWithImpl<QuotationLineModel>(
        this as QuotationLineModel,
        _$identity,
      );

  /// Serializes this QuotationLineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationLineModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemNo, itemNo) || other.itemNo == itemNo) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.laborAmount, laborAmount) ||
                other.laborAmount == laborAmount) &&
            (identical(other.materialAmount, materialAmount) ||
                other.materialAmount == materialAmount) &&
            (identical(other.lineTotal, lineTotal) ||
                other.lineTotal == lineTotal) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemNo,
    description,
    laborAmount,
    materialAmount,
    lineTotal,
    sortOrder,
  );

  @override
  String toString() {
    return 'QuotationLineModel(id: $id, itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, lineTotal: $lineTotal, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $QuotationLineModelCopyWith<$Res> {
  factory $QuotationLineModelCopyWith(
    QuotationLineModel value,
    $Res Function(QuotationLineModel) _then,
  ) = _$QuotationLineModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String itemNo,
    String description,
    @DecimalConverter() Decimal laborAmount,
    @DecimalConverter() Decimal materialAmount,
    @DecimalConverter() Decimal lineTotal,
    int sortOrder,
  });
}

/// @nodoc
class _$QuotationLineModelCopyWithImpl<$Res>
    implements $QuotationLineModelCopyWith<$Res> {
  _$QuotationLineModelCopyWithImpl(this._self, this._then);

  final QuotationLineModel _self;
  final $Res Function(QuotationLineModel) _then;

  /// Create a copy of QuotationLineModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemNo = null,
    Object? description = null,
    Object? laborAmount = null,
    Object? materialAmount = null,
    Object? lineTotal = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
        lineTotal: null == lineTotal
            ? _self.lineTotal
            : lineTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationLineModel].
extension QuotationLineModelPatterns on QuotationLineModel {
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
    TResult Function(_QuotationLineModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLineModel() when $default != null:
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
    TResult Function(_QuotationLineModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineModel():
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
    TResult? Function(_QuotationLineModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineModel() when $default != null:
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
      String itemNo,
      String description,
      @DecimalConverter() Decimal laborAmount,
      @DecimalConverter() Decimal materialAmount,
      @DecimalConverter() Decimal lineTotal,
      int sortOrder,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLineModel() when $default != null:
        return $default(
          _that.id,
          _that.itemNo,
          _that.description,
          _that.laborAmount,
          _that.materialAmount,
          _that.lineTotal,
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
      String itemNo,
      String description,
      @DecimalConverter() Decimal laborAmount,
      @DecimalConverter() Decimal materialAmount,
      @DecimalConverter() Decimal lineTotal,
      int sortOrder,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineModel():
        return $default(
          _that.id,
          _that.itemNo,
          _that.description,
          _that.laborAmount,
          _that.materialAmount,
          _that.lineTotal,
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
      String itemNo,
      String description,
      @DecimalConverter() Decimal laborAmount,
      @DecimalConverter() Decimal materialAmount,
      @DecimalConverter() Decimal lineTotal,
      int sortOrder,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineModel() when $default != null:
        return $default(
          _that.id,
          _that.itemNo,
          _that.description,
          _that.laborAmount,
          _that.materialAmount,
          _that.lineTotal,
          _that.sortOrder,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QuotationLineModel extends QuotationLineModel {
  const _QuotationLineModel({
    required this.id,
    required this.itemNo,
    required this.description,
    @DecimalConverter() required this.laborAmount,
    @DecimalConverter() required this.materialAmount,
    @DecimalConverter() required this.lineTotal,
    required this.sortOrder,
  }) : super._();
  factory _QuotationLineModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationLineModelFromJson(json);

  @override
  final String id;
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
  @DecimalConverter()
  final Decimal lineTotal;
  @override
  final int sortOrder;

  /// Create a copy of QuotationLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationLineModelCopyWith<_QuotationLineModel> get copyWith =>
      __$QuotationLineModelCopyWithImpl<_QuotationLineModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationLineModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationLineModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemNo, itemNo) || other.itemNo == itemNo) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.laborAmount, laborAmount) ||
                other.laborAmount == laborAmount) &&
            (identical(other.materialAmount, materialAmount) ||
                other.materialAmount == materialAmount) &&
            (identical(other.lineTotal, lineTotal) ||
                other.lineTotal == lineTotal) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemNo,
    description,
    laborAmount,
    materialAmount,
    lineTotal,
    sortOrder,
  );

  @override
  String toString() {
    return 'QuotationLineModel(id: $id, itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, lineTotal: $lineTotal, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$QuotationLineModelCopyWith<$Res>
    implements $QuotationLineModelCopyWith<$Res> {
  factory _$QuotationLineModelCopyWith(
    _QuotationLineModel value,
    $Res Function(_QuotationLineModel) _then,
  ) = __$QuotationLineModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String itemNo,
    String description,
    @DecimalConverter() Decimal laborAmount,
    @DecimalConverter() Decimal materialAmount,
    @DecimalConverter() Decimal lineTotal,
    int sortOrder,
  });
}

/// @nodoc
class __$QuotationLineModelCopyWithImpl<$Res>
    implements _$QuotationLineModelCopyWith<$Res> {
  __$QuotationLineModelCopyWithImpl(this._self, this._then);

  final _QuotationLineModel _self;
  final $Res Function(_QuotationLineModel) _then;

  /// Create a copy of QuotationLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? itemNo = null,
    Object? description = null,
    Object? laborAmount = null,
    Object? materialAmount = null,
    Object? lineTotal = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _QuotationLineModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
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
        lineTotal: null == lineTotal
            ? _self.lineTotal
            : lineTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
