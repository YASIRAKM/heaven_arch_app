// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_totals_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BillTotalsPreview {
  List<Decimal> get lineAmounts;
  Decimal get grossAmount;
  Decimal get returnTotal;
  Decimal get freight;
  Decimal get loading;
  Decimal get otherCharges;
  Decimal get otherAdjustment;
  Decimal get rounding;
  Decimal get netAmount;

  /// Create a copy of BillTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BillTotalsPreviewCopyWith<BillTotalsPreview> get copyWith =>
      _$BillTotalsPreviewCopyWithImpl<BillTotalsPreview>(
        this as BillTotalsPreview,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BillTotalsPreview &&
            const DeepCollectionEquality().equals(
              other.lineAmounts,
              lineAmounts,
            ) &&
            (identical(other.grossAmount, grossAmount) ||
                other.grossAmount == grossAmount) &&
            (identical(other.returnTotal, returnTotal) ||
                other.returnTotal == returnTotal) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(lineAmounts),
    grossAmount,
    returnTotal,
    freight,
    loading,
    otherCharges,
    otherAdjustment,
    rounding,
    netAmount,
  );

  @override
  String toString() {
    return 'BillTotalsPreview(lineAmounts: $lineAmounts, grossAmount: $grossAmount, returnTotal: $returnTotal, freight: $freight, loading: $loading, otherCharges: $otherCharges, otherAdjustment: $otherAdjustment, rounding: $rounding, netAmount: $netAmount)';
  }
}

/// @nodoc
abstract mixin class $BillTotalsPreviewCopyWith<$Res> {
  factory $BillTotalsPreviewCopyWith(
    BillTotalsPreview value,
    $Res Function(BillTotalsPreview) _then,
  ) = _$BillTotalsPreviewCopyWithImpl;
  @useResult
  $Res call({
    List<Decimal> lineAmounts,
    Decimal grossAmount,
    Decimal returnTotal,
    Decimal freight,
    Decimal loading,
    Decimal otherCharges,
    Decimal otherAdjustment,
    Decimal rounding,
    Decimal netAmount,
  });
}

/// @nodoc
class _$BillTotalsPreviewCopyWithImpl<$Res>
    implements $BillTotalsPreviewCopyWith<$Res> {
  _$BillTotalsPreviewCopyWithImpl(this._self, this._then);

  final BillTotalsPreview _self;
  final $Res Function(BillTotalsPreview) _then;

  /// Create a copy of BillTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lineAmounts = null,
    Object? grossAmount = null,
    Object? returnTotal = null,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? netAmount = null,
  }) {
    return _then(
      _self.copyWith(
        lineAmounts: null == lineAmounts
            ? _self.lineAmounts
            : lineAmounts // ignore: cast_nullable_to_non_nullable
                  as List<Decimal>,
        grossAmount: null == grossAmount
            ? _self.grossAmount
            : grossAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        returnTotal: null == returnTotal
            ? _self.returnTotal
            : returnTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        freight: null == freight
            ? _self.freight
            : freight // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        loading: null == loading
            ? _self.loading
            : loading // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otherCharges: null == otherCharges
            ? _self.otherCharges
            : otherCharges // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otherAdjustment: null == otherAdjustment
            ? _self.otherAdjustment
            : otherAdjustment // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rounding: null == rounding
            ? _self.rounding
            : rounding // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BillTotalsPreview].
extension BillTotalsPreviewPatterns on BillTotalsPreview {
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
    TResult Function(_BillTotalsPreview value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BillTotalsPreview() when $default != null:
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
    TResult Function(_BillTotalsPreview value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillTotalsPreview():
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
    TResult? Function(_BillTotalsPreview value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillTotalsPreview() when $default != null:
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
      List<Decimal> lineAmounts,
      Decimal grossAmount,
      Decimal returnTotal,
      Decimal freight,
      Decimal loading,
      Decimal otherCharges,
      Decimal otherAdjustment,
      Decimal rounding,
      Decimal netAmount,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BillTotalsPreview() when $default != null:
        return $default(
          _that.lineAmounts,
          _that.grossAmount,
          _that.returnTotal,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.netAmount,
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
      List<Decimal> lineAmounts,
      Decimal grossAmount,
      Decimal returnTotal,
      Decimal freight,
      Decimal loading,
      Decimal otherCharges,
      Decimal otherAdjustment,
      Decimal rounding,
      Decimal netAmount,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillTotalsPreview():
        return $default(
          _that.lineAmounts,
          _that.grossAmount,
          _that.returnTotal,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.netAmount,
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
      List<Decimal> lineAmounts,
      Decimal grossAmount,
      Decimal returnTotal,
      Decimal freight,
      Decimal loading,
      Decimal otherCharges,
      Decimal otherAdjustment,
      Decimal rounding,
      Decimal netAmount,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillTotalsPreview() when $default != null:
        return $default(
          _that.lineAmounts,
          _that.grossAmount,
          _that.returnTotal,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.netAmount,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BillTotalsPreview implements BillTotalsPreview {
  const _BillTotalsPreview({
    required final List<Decimal> lineAmounts,
    required this.grossAmount,
    required this.returnTotal,
    required this.freight,
    required this.loading,
    required this.otherCharges,
    required this.otherAdjustment,
    required this.rounding,
    required this.netAmount,
  }) : _lineAmounts = lineAmounts;

  final List<Decimal> _lineAmounts;
  @override
  List<Decimal> get lineAmounts {
    if (_lineAmounts is EqualUnmodifiableListView) return _lineAmounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lineAmounts);
  }

  @override
  final Decimal grossAmount;
  @override
  final Decimal returnTotal;
  @override
  final Decimal freight;
  @override
  final Decimal loading;
  @override
  final Decimal otherCharges;
  @override
  final Decimal otherAdjustment;
  @override
  final Decimal rounding;
  @override
  final Decimal netAmount;

  /// Create a copy of BillTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BillTotalsPreviewCopyWith<_BillTotalsPreview> get copyWith =>
      __$BillTotalsPreviewCopyWithImpl<_BillTotalsPreview>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BillTotalsPreview &&
            const DeepCollectionEquality().equals(
              other._lineAmounts,
              _lineAmounts,
            ) &&
            (identical(other.grossAmount, grossAmount) ||
                other.grossAmount == grossAmount) &&
            (identical(other.returnTotal, returnTotal) ||
                other.returnTotal == returnTotal) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_lineAmounts),
    grossAmount,
    returnTotal,
    freight,
    loading,
    otherCharges,
    otherAdjustment,
    rounding,
    netAmount,
  );

  @override
  String toString() {
    return 'BillTotalsPreview(lineAmounts: $lineAmounts, grossAmount: $grossAmount, returnTotal: $returnTotal, freight: $freight, loading: $loading, otherCharges: $otherCharges, otherAdjustment: $otherAdjustment, rounding: $rounding, netAmount: $netAmount)';
  }
}

/// @nodoc
abstract mixin class _$BillTotalsPreviewCopyWith<$Res>
    implements $BillTotalsPreviewCopyWith<$Res> {
  factory _$BillTotalsPreviewCopyWith(
    _BillTotalsPreview value,
    $Res Function(_BillTotalsPreview) _then,
  ) = __$BillTotalsPreviewCopyWithImpl;
  @override
  @useResult
  $Res call({
    List<Decimal> lineAmounts,
    Decimal grossAmount,
    Decimal returnTotal,
    Decimal freight,
    Decimal loading,
    Decimal otherCharges,
    Decimal otherAdjustment,
    Decimal rounding,
    Decimal netAmount,
  });
}

/// @nodoc
class __$BillTotalsPreviewCopyWithImpl<$Res>
    implements _$BillTotalsPreviewCopyWith<$Res> {
  __$BillTotalsPreviewCopyWithImpl(this._self, this._then);

  final _BillTotalsPreview _self;
  final $Res Function(_BillTotalsPreview) _then;

  /// Create a copy of BillTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lineAmounts = null,
    Object? grossAmount = null,
    Object? returnTotal = null,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? netAmount = null,
  }) {
    return _then(
      _BillTotalsPreview(
        lineAmounts: null == lineAmounts
            ? _self._lineAmounts
            : lineAmounts // ignore: cast_nullable_to_non_nullable
                  as List<Decimal>,
        grossAmount: null == grossAmount
            ? _self.grossAmount
            : grossAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        returnTotal: null == returnTotal
            ? _self.returnTotal
            : returnTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        freight: null == freight
            ? _self.freight
            : freight // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        loading: null == loading
            ? _self.loading
            : loading // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otherCharges: null == otherCharges
            ? _self.otherCharges
            : otherCharges // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        otherAdjustment: null == otherAdjustment
            ? _self.otherAdjustment
            : otherAdjustment // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rounding: null == rounding
            ? _self.rounding
            : rounding // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
