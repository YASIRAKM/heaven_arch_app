// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_totals_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationTotalsPreview {
  List<QuotationPhaseTotalsPreview> get phases;
  Decimal get constructionLaborSubtotal;
  Decimal get constructionMaterialSubtotal;
  Decimal get designFees;
  Decimal get totalLabor;
  Decimal get totalMaterialsAndDesign;
  Decimal get grandTotal;

  /// Create a copy of QuotationTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationTotalsPreviewCopyWith<QuotationTotalsPreview> get copyWith =>
      _$QuotationTotalsPreviewCopyWithImpl<QuotationTotalsPreview>(
        this as QuotationTotalsPreview,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationTotalsPreview &&
            const DeepCollectionEquality().equals(other.phases, phases) &&
            (identical(
                  other.constructionLaborSubtotal,
                  constructionLaborSubtotal,
                ) ||
                other.constructionLaborSubtotal == constructionLaborSubtotal) &&
            (identical(
                  other.constructionMaterialSubtotal,
                  constructionMaterialSubtotal,
                ) ||
                other.constructionMaterialSubtotal ==
                    constructionMaterialSubtotal) &&
            (identical(other.designFees, designFees) ||
                other.designFees == designFees) &&
            (identical(other.totalLabor, totalLabor) ||
                other.totalLabor == totalLabor) &&
            (identical(
                  other.totalMaterialsAndDesign,
                  totalMaterialsAndDesign,
                ) ||
                other.totalMaterialsAndDesign == totalMaterialsAndDesign) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(phases),
    constructionLaborSubtotal,
    constructionMaterialSubtotal,
    designFees,
    totalLabor,
    totalMaterialsAndDesign,
    grandTotal,
  );

  @override
  String toString() {
    return 'QuotationTotalsPreview(phases: $phases, constructionLaborSubtotal: $constructionLaborSubtotal, constructionMaterialSubtotal: $constructionMaterialSubtotal, designFees: $designFees, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, grandTotal: $grandTotal)';
  }
}

/// @nodoc
abstract mixin class $QuotationTotalsPreviewCopyWith<$Res> {
  factory $QuotationTotalsPreviewCopyWith(
    QuotationTotalsPreview value,
    $Res Function(QuotationTotalsPreview) _then,
  ) = _$QuotationTotalsPreviewCopyWithImpl;
  @useResult
  $Res call({
    List<QuotationPhaseTotalsPreview> phases,
    Decimal constructionLaborSubtotal,
    Decimal constructionMaterialSubtotal,
    Decimal designFees,
    Decimal totalLabor,
    Decimal totalMaterialsAndDesign,
    Decimal grandTotal,
  });
}

/// @nodoc
class _$QuotationTotalsPreviewCopyWithImpl<$Res>
    implements $QuotationTotalsPreviewCopyWith<$Res> {
  _$QuotationTotalsPreviewCopyWithImpl(this._self, this._then);

  final QuotationTotalsPreview _self;
  final $Res Function(QuotationTotalsPreview) _then;

  /// Create a copy of QuotationTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phases = null,
    Object? constructionLaborSubtotal = null,
    Object? constructionMaterialSubtotal = null,
    Object? designFees = null,
    Object? totalLabor = null,
    Object? totalMaterialsAndDesign = null,
    Object? grandTotal = null,
  }) {
    return _then(
      _self.copyWith(
        phases: null == phases
            ? _self.phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseTotalsPreview>,
        constructionLaborSubtotal: null == constructionLaborSubtotal
            ? _self.constructionLaborSubtotal
            : constructionLaborSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        constructionMaterialSubtotal: null == constructionMaterialSubtotal
            ? _self.constructionMaterialSubtotal
            : constructionMaterialSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        designFees: null == designFees
            ? _self.designFees
            : designFees // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalLabor: null == totalLabor
            ? _self.totalLabor
            : totalLabor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMaterialsAndDesign: null == totalMaterialsAndDesign
            ? _self.totalMaterialsAndDesign
            : totalMaterialsAndDesign // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationTotalsPreview].
extension QuotationTotalsPreviewPatterns on QuotationTotalsPreview {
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
    TResult Function(_QuotationTotalsPreview value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationTotalsPreview() when $default != null:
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
    TResult Function(_QuotationTotalsPreview value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTotalsPreview():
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
    TResult? Function(_QuotationTotalsPreview value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTotalsPreview() when $default != null:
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
      List<QuotationPhaseTotalsPreview> phases,
      Decimal constructionLaborSubtotal,
      Decimal constructionMaterialSubtotal,
      Decimal designFees,
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal grandTotal,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationTotalsPreview() when $default != null:
        return $default(
          _that.phases,
          _that.constructionLaborSubtotal,
          _that.constructionMaterialSubtotal,
          _that.designFees,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.grandTotal,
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
      List<QuotationPhaseTotalsPreview> phases,
      Decimal constructionLaborSubtotal,
      Decimal constructionMaterialSubtotal,
      Decimal designFees,
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal grandTotal,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTotalsPreview():
        return $default(
          _that.phases,
          _that.constructionLaborSubtotal,
          _that.constructionMaterialSubtotal,
          _that.designFees,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.grandTotal,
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
      List<QuotationPhaseTotalsPreview> phases,
      Decimal constructionLaborSubtotal,
      Decimal constructionMaterialSubtotal,
      Decimal designFees,
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal grandTotal,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTotalsPreview() when $default != null:
        return $default(
          _that.phases,
          _that.constructionLaborSubtotal,
          _that.constructionMaterialSubtotal,
          _that.designFees,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.grandTotal,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationTotalsPreview implements QuotationTotalsPreview {
  const _QuotationTotalsPreview({
    required final List<QuotationPhaseTotalsPreview> phases,
    required this.constructionLaborSubtotal,
    required this.constructionMaterialSubtotal,
    required this.designFees,
    required this.totalLabor,
    required this.totalMaterialsAndDesign,
    required this.grandTotal,
  }) : _phases = phases;

  final List<QuotationPhaseTotalsPreview> _phases;
  @override
  List<QuotationPhaseTotalsPreview> get phases {
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_phases);
  }

  @override
  final Decimal constructionLaborSubtotal;
  @override
  final Decimal constructionMaterialSubtotal;
  @override
  final Decimal designFees;
  @override
  final Decimal totalLabor;
  @override
  final Decimal totalMaterialsAndDesign;
  @override
  final Decimal grandTotal;

  /// Create a copy of QuotationTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationTotalsPreviewCopyWith<_QuotationTotalsPreview> get copyWith =>
      __$QuotationTotalsPreviewCopyWithImpl<_QuotationTotalsPreview>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationTotalsPreview &&
            const DeepCollectionEquality().equals(other._phases, _phases) &&
            (identical(
                  other.constructionLaborSubtotal,
                  constructionLaborSubtotal,
                ) ||
                other.constructionLaborSubtotal == constructionLaborSubtotal) &&
            (identical(
                  other.constructionMaterialSubtotal,
                  constructionMaterialSubtotal,
                ) ||
                other.constructionMaterialSubtotal ==
                    constructionMaterialSubtotal) &&
            (identical(other.designFees, designFees) ||
                other.designFees == designFees) &&
            (identical(other.totalLabor, totalLabor) ||
                other.totalLabor == totalLabor) &&
            (identical(
                  other.totalMaterialsAndDesign,
                  totalMaterialsAndDesign,
                ) ||
                other.totalMaterialsAndDesign == totalMaterialsAndDesign) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_phases),
    constructionLaborSubtotal,
    constructionMaterialSubtotal,
    designFees,
    totalLabor,
    totalMaterialsAndDesign,
    grandTotal,
  );

  @override
  String toString() {
    return 'QuotationTotalsPreview(phases: $phases, constructionLaborSubtotal: $constructionLaborSubtotal, constructionMaterialSubtotal: $constructionMaterialSubtotal, designFees: $designFees, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, grandTotal: $grandTotal)';
  }
}

/// @nodoc
abstract mixin class _$QuotationTotalsPreviewCopyWith<$Res>
    implements $QuotationTotalsPreviewCopyWith<$Res> {
  factory _$QuotationTotalsPreviewCopyWith(
    _QuotationTotalsPreview value,
    $Res Function(_QuotationTotalsPreview) _then,
  ) = __$QuotationTotalsPreviewCopyWithImpl;
  @override
  @useResult
  $Res call({
    List<QuotationPhaseTotalsPreview> phases,
    Decimal constructionLaborSubtotal,
    Decimal constructionMaterialSubtotal,
    Decimal designFees,
    Decimal totalLabor,
    Decimal totalMaterialsAndDesign,
    Decimal grandTotal,
  });
}

/// @nodoc
class __$QuotationTotalsPreviewCopyWithImpl<$Res>
    implements _$QuotationTotalsPreviewCopyWith<$Res> {
  __$QuotationTotalsPreviewCopyWithImpl(this._self, this._then);

  final _QuotationTotalsPreview _self;
  final $Res Function(_QuotationTotalsPreview) _then;

  /// Create a copy of QuotationTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? phases = null,
    Object? constructionLaborSubtotal = null,
    Object? constructionMaterialSubtotal = null,
    Object? designFees = null,
    Object? totalLabor = null,
    Object? totalMaterialsAndDesign = null,
    Object? grandTotal = null,
  }) {
    return _then(
      _QuotationTotalsPreview(
        phases: null == phases
            ? _self._phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseTotalsPreview>,
        constructionLaborSubtotal: null == constructionLaborSubtotal
            ? _self.constructionLaborSubtotal
            : constructionLaborSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        constructionMaterialSubtotal: null == constructionMaterialSubtotal
            ? _self.constructionMaterialSubtotal
            : constructionMaterialSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        designFees: null == designFees
            ? _self.designFees
            : designFees // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalLabor: null == totalLabor
            ? _self.totalLabor
            : totalLabor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMaterialsAndDesign: null == totalMaterialsAndDesign
            ? _self.totalMaterialsAndDesign
            : totalMaterialsAndDesign // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
