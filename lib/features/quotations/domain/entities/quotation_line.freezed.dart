// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationLine {
  String get id;
  String get itemNo;
  String get description;
  Decimal get laborAmount;
  Decimal get materialAmount;
  Decimal get lineTotal;
  int get sortOrder;

  /// Create a copy of QuotationLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationLineCopyWith<QuotationLine> get copyWith =>
      _$QuotationLineCopyWithImpl<QuotationLine>(
        this as QuotationLine,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationLine &&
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
    return 'QuotationLine(id: $id, itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, lineTotal: $lineTotal, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $QuotationLineCopyWith<$Res> {
  factory $QuotationLineCopyWith(
    QuotationLine value,
    $Res Function(QuotationLine) _then,
  ) = _$QuotationLineCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String itemNo,
    String description,
    Decimal laborAmount,
    Decimal materialAmount,
    Decimal lineTotal,
    int sortOrder,
  });
}

/// @nodoc
class _$QuotationLineCopyWithImpl<$Res>
    implements $QuotationLineCopyWith<$Res> {
  _$QuotationLineCopyWithImpl(this._self, this._then);

  final QuotationLine _self;
  final $Res Function(QuotationLine) _then;

  /// Create a copy of QuotationLine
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

/// Adds pattern-matching-related methods to [QuotationLine].
extension QuotationLinePatterns on QuotationLine {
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
    TResult Function(_QuotationLine value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLine() when $default != null:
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
    TResult Function(_QuotationLine value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLine():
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
    TResult? Function(_QuotationLine value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLine() when $default != null:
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
      Decimal laborAmount,
      Decimal materialAmount,
      Decimal lineTotal,
      int sortOrder,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLine() when $default != null:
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
      Decimal laborAmount,
      Decimal materialAmount,
      Decimal lineTotal,
      int sortOrder,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLine():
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
      Decimal laborAmount,
      Decimal materialAmount,
      Decimal lineTotal,
      int sortOrder,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLine() when $default != null:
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

class _QuotationLine implements QuotationLine {
  const _QuotationLine({
    required this.id,
    required this.itemNo,
    required this.description,
    required this.laborAmount,
    required this.materialAmount,
    required this.lineTotal,
    required this.sortOrder,
  });

  @override
  final String id;
  @override
  final String itemNo;
  @override
  final String description;
  @override
  final Decimal laborAmount;
  @override
  final Decimal materialAmount;
  @override
  final Decimal lineTotal;
  @override
  final int sortOrder;

  /// Create a copy of QuotationLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationLineCopyWith<_QuotationLine> get copyWith =>
      __$QuotationLineCopyWithImpl<_QuotationLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationLine &&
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
    return 'QuotationLine(id: $id, itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, lineTotal: $lineTotal, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$QuotationLineCopyWith<$Res>
    implements $QuotationLineCopyWith<$Res> {
  factory _$QuotationLineCopyWith(
    _QuotationLine value,
    $Res Function(_QuotationLine) _then,
  ) = __$QuotationLineCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String itemNo,
    String description,
    Decimal laborAmount,
    Decimal materialAmount,
    Decimal lineTotal,
    int sortOrder,
  });
}

/// @nodoc
class __$QuotationLineCopyWithImpl<$Res>
    implements _$QuotationLineCopyWith<$Res> {
  __$QuotationLineCopyWithImpl(this._self, this._then);

  final _QuotationLine _self;
  final $Res Function(_QuotationLine) _then;

  /// Create a copy of QuotationLine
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
      _QuotationLine(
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
