// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_phase_totals_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationPhaseTotalsPreview {
  Decimal get laborSubtotal;
  Decimal get materialSubtotal;
  Decimal get subtotal;

  /// Create a copy of QuotationPhaseTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationPhaseTotalsPreviewCopyWith<QuotationPhaseTotalsPreview>
  get copyWith =>
      _$QuotationPhaseTotalsPreviewCopyWithImpl<QuotationPhaseTotalsPreview>(
        this as QuotationPhaseTotalsPreview,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationPhaseTotalsPreview &&
            (identical(other.laborSubtotal, laborSubtotal) ||
                other.laborSubtotal == laborSubtotal) &&
            (identical(other.materialSubtotal, materialSubtotal) ||
                other.materialSubtotal == materialSubtotal) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, laborSubtotal, materialSubtotal, subtotal);

  @override
  String toString() {
    return 'QuotationPhaseTotalsPreview(laborSubtotal: $laborSubtotal, materialSubtotal: $materialSubtotal, subtotal: $subtotal)';
  }
}

/// @nodoc
abstract mixin class $QuotationPhaseTotalsPreviewCopyWith<$Res> {
  factory $QuotationPhaseTotalsPreviewCopyWith(
    QuotationPhaseTotalsPreview value,
    $Res Function(QuotationPhaseTotalsPreview) _then,
  ) = _$QuotationPhaseTotalsPreviewCopyWithImpl;
  @useResult
  $Res call({
    Decimal laborSubtotal,
    Decimal materialSubtotal,
    Decimal subtotal,
  });
}

/// @nodoc
class _$QuotationPhaseTotalsPreviewCopyWithImpl<$Res>
    implements $QuotationPhaseTotalsPreviewCopyWith<$Res> {
  _$QuotationPhaseTotalsPreviewCopyWithImpl(this._self, this._then);

  final QuotationPhaseTotalsPreview _self;
  final $Res Function(QuotationPhaseTotalsPreview) _then;

  /// Create a copy of QuotationPhaseTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? laborSubtotal = null,
    Object? materialSubtotal = null,
    Object? subtotal = null,
  }) {
    return _then(
      _self.copyWith(
        laborSubtotal: null == laborSubtotal
            ? _self.laborSubtotal
            : laborSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialSubtotal: null == materialSubtotal
            ? _self.materialSubtotal
            : materialSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        subtotal: null == subtotal
            ? _self.subtotal
            : subtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationPhaseTotalsPreview].
extension QuotationPhaseTotalsPreviewPatterns on QuotationPhaseTotalsPreview {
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
    TResult Function(_QuotationPhaseTotalsPreview value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseTotalsPreview() when $default != null:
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
    TResult Function(_QuotationPhaseTotalsPreview value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseTotalsPreview():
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
    TResult? Function(_QuotationPhaseTotalsPreview value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseTotalsPreview() when $default != null:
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
      Decimal laborSubtotal,
      Decimal materialSubtotal,
      Decimal subtotal,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseTotalsPreview() when $default != null:
        return $default(
          _that.laborSubtotal,
          _that.materialSubtotal,
          _that.subtotal,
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
      Decimal laborSubtotal,
      Decimal materialSubtotal,
      Decimal subtotal,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseTotalsPreview():
        return $default(
          _that.laborSubtotal,
          _that.materialSubtotal,
          _that.subtotal,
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
      Decimal laborSubtotal,
      Decimal materialSubtotal,
      Decimal subtotal,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseTotalsPreview() when $default != null:
        return $default(
          _that.laborSubtotal,
          _that.materialSubtotal,
          _that.subtotal,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationPhaseTotalsPreview implements QuotationPhaseTotalsPreview {
  const _QuotationPhaseTotalsPreview({
    required this.laborSubtotal,
    required this.materialSubtotal,
    required this.subtotal,
  });

  @override
  final Decimal laborSubtotal;
  @override
  final Decimal materialSubtotal;
  @override
  final Decimal subtotal;

  /// Create a copy of QuotationPhaseTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationPhaseTotalsPreviewCopyWith<_QuotationPhaseTotalsPreview>
  get copyWith =>
      __$QuotationPhaseTotalsPreviewCopyWithImpl<_QuotationPhaseTotalsPreview>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationPhaseTotalsPreview &&
            (identical(other.laborSubtotal, laborSubtotal) ||
                other.laborSubtotal == laborSubtotal) &&
            (identical(other.materialSubtotal, materialSubtotal) ||
                other.materialSubtotal == materialSubtotal) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, laborSubtotal, materialSubtotal, subtotal);

  @override
  String toString() {
    return 'QuotationPhaseTotalsPreview(laborSubtotal: $laborSubtotal, materialSubtotal: $materialSubtotal, subtotal: $subtotal)';
  }
}

/// @nodoc
abstract mixin class _$QuotationPhaseTotalsPreviewCopyWith<$Res>
    implements $QuotationPhaseTotalsPreviewCopyWith<$Res> {
  factory _$QuotationPhaseTotalsPreviewCopyWith(
    _QuotationPhaseTotalsPreview value,
    $Res Function(_QuotationPhaseTotalsPreview) _then,
  ) = __$QuotationPhaseTotalsPreviewCopyWithImpl;
  @override
  @useResult
  $Res call({
    Decimal laborSubtotal,
    Decimal materialSubtotal,
    Decimal subtotal,
  });
}

/// @nodoc
class __$QuotationPhaseTotalsPreviewCopyWithImpl<$Res>
    implements _$QuotationPhaseTotalsPreviewCopyWith<$Res> {
  __$QuotationPhaseTotalsPreviewCopyWithImpl(this._self, this._then);

  final _QuotationPhaseTotalsPreview _self;
  final $Res Function(_QuotationPhaseTotalsPreview) _then;

  /// Create a copy of QuotationPhaseTotalsPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? laborSubtotal = null,
    Object? materialSubtotal = null,
    Object? subtotal = null,
  }) {
    return _then(
      _QuotationPhaseTotalsPreview(
        laborSubtotal: null == laborSubtotal
            ? _self.laborSubtotal
            : laborSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialSubtotal: null == materialSubtotal
            ? _self.materialSubtotal
            : materialSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        subtotal: null == subtotal
            ? _self.subtotal
            : subtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
