// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_phase_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationPhaseRequestModel {
  String get name;
  @QuotationPhaseKindConverter()
  QuotationPhaseKind get kind;
  int get sortOrder;
  List<QuotationLineRequestModel> get lines;

  /// Create a copy of QuotationPhaseRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationPhaseRequestModelCopyWith<QuotationPhaseRequestModel>
  get copyWith =>
      _$QuotationPhaseRequestModelCopyWithImpl<QuotationPhaseRequestModel>(
        this as QuotationPhaseRequestModel,
        _$identity,
      );

  /// Serializes this QuotationPhaseRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationPhaseRequestModel &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            const DeepCollectionEquality().equals(other.lines, lines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    kind,
    sortOrder,
    const DeepCollectionEquality().hash(lines),
  );

  @override
  String toString() {
    return 'QuotationPhaseRequestModel(name: $name, kind: $kind, sortOrder: $sortOrder, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $QuotationPhaseRequestModelCopyWith<$Res> {
  factory $QuotationPhaseRequestModelCopyWith(
    QuotationPhaseRequestModel value,
    $Res Function(QuotationPhaseRequestModel) _then,
  ) = _$QuotationPhaseRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String name,
    @QuotationPhaseKindConverter() QuotationPhaseKind kind,
    int sortOrder,
    List<QuotationLineRequestModel> lines,
  });
}

/// @nodoc
class _$QuotationPhaseRequestModelCopyWithImpl<$Res>
    implements $QuotationPhaseRequestModelCopyWith<$Res> {
  _$QuotationPhaseRequestModelCopyWithImpl(this._self, this._then);

  final QuotationPhaseRequestModel _self;
  final $Res Function(QuotationPhaseRequestModel) _then;

  /// Create a copy of QuotationPhaseRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? sortOrder = null,
    Object? lines = null,
  }) {
    return _then(
      _self.copyWith(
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
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<QuotationLineRequestModel>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationPhaseRequestModel].
extension QuotationPhaseRequestModelPatterns on QuotationPhaseRequestModel {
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
    TResult Function(_QuotationPhaseRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseRequestModel() when $default != null:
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
    TResult Function(_QuotationPhaseRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseRequestModel():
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
    TResult? Function(_QuotationPhaseRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseRequestModel() when $default != null:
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
      String name,
      @QuotationPhaseKindConverter() QuotationPhaseKind kind,
      int sortOrder,
      List<QuotationLineRequestModel> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseRequestModel() when $default != null:
        return $default(_that.name, _that.kind, _that.sortOrder, _that.lines);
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
      String name,
      @QuotationPhaseKindConverter() QuotationPhaseKind kind,
      int sortOrder,
      List<QuotationLineRequestModel> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseRequestModel():
        return $default(_that.name, _that.kind, _that.sortOrder, _that.lines);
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
      String name,
      @QuotationPhaseKindConverter() QuotationPhaseKind kind,
      int sortOrder,
      List<QuotationLineRequestModel> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationPhaseRequestModel() when $default != null:
        return $default(_that.name, _that.kind, _that.sortOrder, _that.lines);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QuotationPhaseRequestModel extends QuotationPhaseRequestModel {
  const _QuotationPhaseRequestModel({
    required this.name,
    @QuotationPhaseKindConverter() required this.kind,
    required this.sortOrder,
    required final List<QuotationLineRequestModel> lines,
  }) : _lines = lines,
       super._();
  factory _QuotationPhaseRequestModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationPhaseRequestModelFromJson(json);

  @override
  final String name;
  @override
  @QuotationPhaseKindConverter()
  final QuotationPhaseKind kind;
  @override
  final int sortOrder;
  final List<QuotationLineRequestModel> _lines;
  @override
  List<QuotationLineRequestModel> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of QuotationPhaseRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationPhaseRequestModelCopyWith<_QuotationPhaseRequestModel>
  get copyWith =>
      __$QuotationPhaseRequestModelCopyWithImpl<_QuotationPhaseRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationPhaseRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationPhaseRequestModel &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    kind,
    sortOrder,
    const DeepCollectionEquality().hash(_lines),
  );

  @override
  String toString() {
    return 'QuotationPhaseRequestModel(name: $name, kind: $kind, sortOrder: $sortOrder, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$QuotationPhaseRequestModelCopyWith<$Res>
    implements $QuotationPhaseRequestModelCopyWith<$Res> {
  factory _$QuotationPhaseRequestModelCopyWith(
    _QuotationPhaseRequestModel value,
    $Res Function(_QuotationPhaseRequestModel) _then,
  ) = __$QuotationPhaseRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    @QuotationPhaseKindConverter() QuotationPhaseKind kind,
    int sortOrder,
    List<QuotationLineRequestModel> lines,
  });
}

/// @nodoc
class __$QuotationPhaseRequestModelCopyWithImpl<$Res>
    implements _$QuotationPhaseRequestModelCopyWith<$Res> {
  __$QuotationPhaseRequestModelCopyWithImpl(this._self, this._then);

  final _QuotationPhaseRequestModel _self;
  final $Res Function(_QuotationPhaseRequestModel) _then;

  /// Create a copy of QuotationPhaseRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? sortOrder = null,
    Object? lines = null,
  }) {
    return _then(
      _QuotationPhaseRequestModel(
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
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<QuotationLineRequestModel>,
      ),
    );
  }
}
