// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_phase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationPhase {
  String get id;
  String get name;
  QuotationPhaseKind get kind;
  int get sortOrder;
  Decimal get laborSubtotal;
  Decimal get materialSubtotal;
  Decimal get subtotal;
  List<QuotationLine> get lines;

  /// Create a copy of QuotationPhase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationPhaseCopyWith<QuotationPhase> get copyWith =>
      _$QuotationPhaseCopyWithImpl<QuotationPhase>(
        this as QuotationPhase,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationPhase &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.laborSubtotal, laborSubtotal) ||
                other.laborSubtotal == laborSubtotal) &&
            (identical(other.materialSubtotal, materialSubtotal) ||
                other.materialSubtotal == materialSubtotal) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            const DeepCollectionEquality().equals(other.lines, lines));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    kind,
    sortOrder,
    laborSubtotal,
    materialSubtotal,
    subtotal,
    const DeepCollectionEquality().hash(lines),
  );

  @override
  String toString() {
    return 'QuotationPhase(id: $id, name: $name, kind: $kind, sortOrder: $sortOrder, laborSubtotal: $laborSubtotal, materialSubtotal: $materialSubtotal, subtotal: $subtotal, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $QuotationPhaseCopyWith<$Res> {
  factory $QuotationPhaseCopyWith(
    QuotationPhase value,
    $Res Function(QuotationPhase) _then,
  ) = _$QuotationPhaseCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    QuotationPhaseKind kind,
    int sortOrder,
    Decimal laborSubtotal,
    Decimal materialSubtotal,
    Decimal subtotal,
    List<QuotationLine> lines,
  });
}

/// @nodoc
class _$QuotationPhaseCopyWithImpl<$Res>
    implements $QuotationPhaseCopyWith<$Res> {
  _$QuotationPhaseCopyWithImpl(this._self, this._then);

  final QuotationPhase _self;
  final $Res Function(QuotationPhase) _then;

  /// Create a copy of QuotationPhase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? kind = null,
    Object? sortOrder = null,
    Object? laborSubtotal = null,
    Object? materialSubtotal = null,
    Object? subtotal = null,
    Object? lines = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationPhaseKind,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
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
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<QuotationLine>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationPhase].
extension QuotationPhasePatterns on QuotationPhase {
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
    TResult Function(_QuotationPhase value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhase() when $default != null:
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
    TResult Function(_QuotationPhase value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhase():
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
    TResult? Function(_QuotationPhase value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhase() when $default != null:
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
      String name,
      QuotationPhaseKind kind,
      int sortOrder,
      Decimal laborSubtotal,
      Decimal materialSubtotal,
      Decimal subtotal,
      List<QuotationLine> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhase() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.kind,
          _that.sortOrder,
          _that.laborSubtotal,
          _that.materialSubtotal,
          _that.subtotal,
          _that.lines,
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
      String name,
      QuotationPhaseKind kind,
      int sortOrder,
      Decimal laborSubtotal,
      Decimal materialSubtotal,
      Decimal subtotal,
      List<QuotationLine> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhase():
        return $default(
          _that.id,
          _that.name,
          _that.kind,
          _that.sortOrder,
          _that.laborSubtotal,
          _that.materialSubtotal,
          _that.subtotal,
          _that.lines,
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
      String name,
      QuotationPhaseKind kind,
      int sortOrder,
      Decimal laborSubtotal,
      Decimal materialSubtotal,
      Decimal subtotal,
      List<QuotationLine> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhase() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.kind,
          _that.sortOrder,
          _that.laborSubtotal,
          _that.materialSubtotal,
          _that.subtotal,
          _that.lines,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationPhase implements QuotationPhase {
  const _QuotationPhase({
    required this.id,
    required this.name,
    required this.kind,
    required this.sortOrder,
    required this.laborSubtotal,
    required this.materialSubtotal,
    required this.subtotal,
    required final List<QuotationLine> lines,
  }) : _lines = lines;

  @override
  final String id;
  @override
  final String name;
  @override
  final QuotationPhaseKind kind;
  @override
  final int sortOrder;
  @override
  final Decimal laborSubtotal;
  @override
  final Decimal materialSubtotal;
  @override
  final Decimal subtotal;
  final List<QuotationLine> _lines;
  @override
  List<QuotationLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of QuotationPhase
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationPhaseCopyWith<_QuotationPhase> get copyWith =>
      __$QuotationPhaseCopyWithImpl<_QuotationPhase>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationPhase &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.laborSubtotal, laborSubtotal) ||
                other.laborSubtotal == laborSubtotal) &&
            (identical(other.materialSubtotal, materialSubtotal) ||
                other.materialSubtotal == materialSubtotal) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    kind,
    sortOrder,
    laborSubtotal,
    materialSubtotal,
    subtotal,
    const DeepCollectionEquality().hash(_lines),
  );

  @override
  String toString() {
    return 'QuotationPhase(id: $id, name: $name, kind: $kind, sortOrder: $sortOrder, laborSubtotal: $laborSubtotal, materialSubtotal: $materialSubtotal, subtotal: $subtotal, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$QuotationPhaseCopyWith<$Res>
    implements $QuotationPhaseCopyWith<$Res> {
  factory _$QuotationPhaseCopyWith(
    _QuotationPhase value,
    $Res Function(_QuotationPhase) _then,
  ) = __$QuotationPhaseCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    QuotationPhaseKind kind,
    int sortOrder,
    Decimal laborSubtotal,
    Decimal materialSubtotal,
    Decimal subtotal,
    List<QuotationLine> lines,
  });
}

/// @nodoc
class __$QuotationPhaseCopyWithImpl<$Res>
    implements _$QuotationPhaseCopyWith<$Res> {
  __$QuotationPhaseCopyWithImpl(this._self, this._then);

  final _QuotationPhase _self;
  final $Res Function(_QuotationPhase) _then;

  /// Create a copy of QuotationPhase
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? kind = null,
    Object? sortOrder = null,
    Object? laborSubtotal = null,
    Object? materialSubtotal = null,
    Object? subtotal = null,
    Object? lines = null,
  }) {
    return _then(
      _QuotationPhase(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationPhaseKind,
        sortOrder: null == sortOrder
            ? _self.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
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
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<QuotationLine>,
      ),
    );
  }
}
