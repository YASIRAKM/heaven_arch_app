// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_line_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationLineDraft {
  String get itemNo;
  String get description;
  Decimal get laborAmount;
  Decimal get materialAmount;
  int get sortOrder;

  /// Create a copy of QuotationLineDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationLineDraftCopyWith<QuotationLineDraft> get copyWith =>
      _$QuotationLineDraftCopyWithImpl<QuotationLineDraft>(
        this as QuotationLineDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationLineDraft &&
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
    return 'QuotationLineDraft(itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $QuotationLineDraftCopyWith<$Res> {
  factory $QuotationLineDraftCopyWith(
    QuotationLineDraft value,
    $Res Function(QuotationLineDraft) _then,
  ) = _$QuotationLineDraftCopyWithImpl;
  @useResult
  $Res call({
    String itemNo,
    String description,
    Decimal laborAmount,
    Decimal materialAmount,
    int sortOrder,
  });
}

/// @nodoc
class _$QuotationLineDraftCopyWithImpl<$Res>
    implements $QuotationLineDraftCopyWith<$Res> {
  _$QuotationLineDraftCopyWithImpl(this._self, this._then);

  final QuotationLineDraft _self;
  final $Res Function(QuotationLineDraft) _then;

  /// Create a copy of QuotationLineDraft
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

/// Adds pattern-matching-related methods to [QuotationLineDraft].
extension QuotationLineDraftPatterns on QuotationLineDraft {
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
    TResult Function(_QuotationLineDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLineDraft() when $default != null:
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
    TResult Function(_QuotationLineDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineDraft():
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
    TResult? Function(_QuotationLineDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineDraft() when $default != null:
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
      Decimal laborAmount,
      Decimal materialAmount,
      int sortOrder,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationLineDraft() when $default != null:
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
      Decimal laborAmount,
      Decimal materialAmount,
      int sortOrder,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineDraft():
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
      Decimal laborAmount,
      Decimal materialAmount,
      int sortOrder,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationLineDraft() when $default != null:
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

class _QuotationLineDraft implements QuotationLineDraft {
  const _QuotationLineDraft({
    required this.itemNo,
    required this.description,
    required this.laborAmount,
    required this.materialAmount,
    required this.sortOrder,
  });

  @override
  final String itemNo;
  @override
  final String description;
  @override
  final Decimal laborAmount;
  @override
  final Decimal materialAmount;
  @override
  final int sortOrder;

  /// Create a copy of QuotationLineDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationLineDraftCopyWith<_QuotationLineDraft> get copyWith =>
      __$QuotationLineDraftCopyWithImpl<_QuotationLineDraft>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationLineDraft &&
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
    return 'QuotationLineDraft(itemNo: $itemNo, description: $description, laborAmount: $laborAmount, materialAmount: $materialAmount, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$QuotationLineDraftCopyWith<$Res>
    implements $QuotationLineDraftCopyWith<$Res> {
  factory _$QuotationLineDraftCopyWith(
    _QuotationLineDraft value,
    $Res Function(_QuotationLineDraft) _then,
  ) = __$QuotationLineDraftCopyWithImpl;
  @override
  @useResult
  $Res call({
    String itemNo,
    String description,
    Decimal laborAmount,
    Decimal materialAmount,
    int sortOrder,
  });
}

/// @nodoc
class __$QuotationLineDraftCopyWithImpl<$Res>
    implements _$QuotationLineDraftCopyWith<$Res> {
  __$QuotationLineDraftCopyWithImpl(this._self, this._then);

  final _QuotationLineDraft _self;
  final $Res Function(_QuotationLineDraft) _then;

  /// Create a copy of QuotationLineDraft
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
      _QuotationLineDraft(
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
