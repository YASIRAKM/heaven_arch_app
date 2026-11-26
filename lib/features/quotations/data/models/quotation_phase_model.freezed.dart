// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_phase_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationPhaseModel {
  String get id;
  String get name;
  @QuotationPhaseKindConverter()
  QuotationPhaseKind get kind;
  int get sortOrder;
  @DecimalConverter()
  Decimal get laborSubtotal;
  @DecimalConverter()
  Decimal get materialSubtotal;
  @DecimalConverter()
  Decimal get subtotal;
  List<QuotationLineModel> get lines;

  /// Create a copy of QuotationPhaseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationPhaseModelCopyWith<QuotationPhaseModel> get copyWith =>
      _$QuotationPhaseModelCopyWithImpl<QuotationPhaseModel>(
        this as QuotationPhaseModel,
        _$identity,
      );

  /// Serializes this QuotationPhaseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationPhaseModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'QuotationPhaseModel(id: $id, name: $name, kind: $kind, sortOrder: $sortOrder, laborSubtotal: $laborSubtotal, materialSubtotal: $materialSubtotal, subtotal: $subtotal, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $QuotationPhaseModelCopyWith<$Res> {
  factory $QuotationPhaseModelCopyWith(
    QuotationPhaseModel value,
    $Res Function(QuotationPhaseModel) _then,
  ) = _$QuotationPhaseModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    @QuotationPhaseKindConverter() QuotationPhaseKind kind,
    int sortOrder,
    @DecimalConverter() Decimal laborSubtotal,
    @DecimalConverter() Decimal materialSubtotal,
    @DecimalConverter() Decimal subtotal,
    List<QuotationLineModel> lines,
  });
}

/// @nodoc
class _$QuotationPhaseModelCopyWithImpl<$Res>
    implements $QuotationPhaseModelCopyWith<$Res> {
  _$QuotationPhaseModelCopyWithImpl(this._self, this._then);

  final QuotationPhaseModel _self;
  final $Res Function(QuotationPhaseModel) _then;

  /// Create a copy of QuotationPhaseModel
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
                  as List<QuotationLineModel>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationPhaseModel].
extension QuotationPhaseModelPatterns on QuotationPhaseModel {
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
    TResult Function(_QuotationPhaseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseModel() when $default != null:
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
    TResult Function(_QuotationPhaseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseModel():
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
    TResult? Function(_QuotationPhaseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseModel() when $default != null:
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
      @QuotationPhaseKindConverter() QuotationPhaseKind kind,
      int sortOrder,
      @DecimalConverter() Decimal laborSubtotal,
      @DecimalConverter() Decimal materialSubtotal,
      @DecimalConverter() Decimal subtotal,
      List<QuotationLineModel> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseModel() when $default != null:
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
      @QuotationPhaseKindConverter() QuotationPhaseKind kind,
      int sortOrder,
      @DecimalConverter() Decimal laborSubtotal,
      @DecimalConverter() Decimal materialSubtotal,
      @DecimalConverter() Decimal subtotal,
      List<QuotationLineModel> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseModel():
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
      @QuotationPhaseKindConverter() QuotationPhaseKind kind,
      int sortOrder,
      @DecimalConverter() Decimal laborSubtotal,
      @DecimalConverter() Decimal materialSubtotal,
      @DecimalConverter() Decimal subtotal,
      List<QuotationLineModel> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseModel() when $default != null:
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
@JsonSerializable()
class _QuotationPhaseModel extends QuotationPhaseModel {
  const _QuotationPhaseModel({
    required this.id,
    required this.name,
    @QuotationPhaseKindConverter() required this.kind,
    required this.sortOrder,
    @DecimalConverter() required this.laborSubtotal,
    @DecimalConverter() required this.materialSubtotal,
    @DecimalConverter() required this.subtotal,
    required final List<QuotationLineModel> lines,
  }) : _lines = lines,
       super._();
  factory _QuotationPhaseModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationPhaseModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @QuotationPhaseKindConverter()
  final QuotationPhaseKind kind;
  @override
  final int sortOrder;
  @override
  @DecimalConverter()
  final Decimal laborSubtotal;
  @override
  @DecimalConverter()
  final Decimal materialSubtotal;
  @override
  @DecimalConverter()
  final Decimal subtotal;
  final List<QuotationLineModel> _lines;
  @override
  List<QuotationLineModel> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of QuotationPhaseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationPhaseModelCopyWith<_QuotationPhaseModel> get copyWith =>
      __$QuotationPhaseModelCopyWithImpl<_QuotationPhaseModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationPhaseModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationPhaseModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'QuotationPhaseModel(id: $id, name: $name, kind: $kind, sortOrder: $sortOrder, laborSubtotal: $laborSubtotal, materialSubtotal: $materialSubtotal, subtotal: $subtotal, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$QuotationPhaseModelCopyWith<$Res>
    implements $QuotationPhaseModelCopyWith<$Res> {
  factory _$QuotationPhaseModelCopyWith(
    _QuotationPhaseModel value,
    $Res Function(_QuotationPhaseModel) _then,
  ) = __$QuotationPhaseModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @QuotationPhaseKindConverter() QuotationPhaseKind kind,
    int sortOrder,
    @DecimalConverter() Decimal laborSubtotal,
    @DecimalConverter() Decimal materialSubtotal,
    @DecimalConverter() Decimal subtotal,
    List<QuotationLineModel> lines,
  });
}

/// @nodoc
class __$QuotationPhaseModelCopyWithImpl<$Res>
    implements _$QuotationPhaseModelCopyWith<$Res> {
  __$QuotationPhaseModelCopyWithImpl(this._self, this._then);

  final _QuotationPhaseModel _self;
  final $Res Function(_QuotationPhaseModel) _then;

  /// Create a copy of QuotationPhaseModel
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
      _QuotationPhaseModel(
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
                  as List<QuotationLineModel>,
      ),
    );
  }
}
