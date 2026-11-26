// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_template_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationTemplateModel {
  String get id;
  String get name;
  @DecimalConverter()
  Decimal get totalLabor;
  @DecimalConverter()
  Decimal get totalMaterialsAndDesign;
  @DecimalConverter()
  Decimal get designFees;
  @DecimalConverter()
  Decimal get grandTotal;
  List<QuotationPhaseRequestModel> get phases;

  /// Create a copy of QuotationTemplateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationTemplateModelCopyWith<QuotationTemplateModel> get copyWith =>
      _$QuotationTemplateModelCopyWithImpl<QuotationTemplateModel>(
        this as QuotationTemplateModel,
        _$identity,
      );

  /// Serializes this QuotationTemplateModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationTemplateModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.totalLabor, totalLabor) ||
                other.totalLabor == totalLabor) &&
            (identical(
                  other.totalMaterialsAndDesign,
                  totalMaterialsAndDesign,
                ) ||
                other.totalMaterialsAndDesign == totalMaterialsAndDesign) &&
            (identical(other.designFees, designFees) ||
                other.designFees == designFees) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            const DeepCollectionEquality().equals(other.phases, phases));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    totalLabor,
    totalMaterialsAndDesign,
    designFees,
    grandTotal,
    const DeepCollectionEquality().hash(phases),
  );

  @override
  String toString() {
    return 'QuotationTemplateModel(id: $id, name: $name, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, designFees: $designFees, grandTotal: $grandTotal, phases: $phases)';
  }
}

/// @nodoc
abstract mixin class $QuotationTemplateModelCopyWith<$Res> {
  factory $QuotationTemplateModelCopyWith(
    QuotationTemplateModel value,
    $Res Function(QuotationTemplateModel) _then,
  ) = _$QuotationTemplateModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    @DecimalConverter() Decimal totalLabor,
    @DecimalConverter() Decimal totalMaterialsAndDesign,
    @DecimalConverter() Decimal designFees,
    @DecimalConverter() Decimal grandTotal,
    List<QuotationPhaseRequestModel> phases,
  });
}

/// @nodoc
class _$QuotationTemplateModelCopyWithImpl<$Res>
    implements $QuotationTemplateModelCopyWith<$Res> {
  _$QuotationTemplateModelCopyWithImpl(this._self, this._then);

  final QuotationTemplateModel _self;
  final $Res Function(QuotationTemplateModel) _then;

  /// Create a copy of QuotationTemplateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? totalLabor = null,
    Object? totalMaterialsAndDesign = null,
    Object? designFees = null,
    Object? grandTotal = null,
    Object? phases = null,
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
        totalLabor: null == totalLabor
            ? _self.totalLabor
            : totalLabor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMaterialsAndDesign: null == totalMaterialsAndDesign
            ? _self.totalMaterialsAndDesign
            : totalMaterialsAndDesign // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        designFees: null == designFees
            ? _self.designFees
            : designFees // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        phases: null == phases
            ? _self.phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseRequestModel>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationTemplateModel].
extension QuotationTemplateModelPatterns on QuotationTemplateModel {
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
    TResult Function(_QuotationTemplateModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplateModel() when $default != null:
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
    TResult Function(_QuotationTemplateModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplateModel():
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
    TResult? Function(_QuotationTemplateModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplateModel() when $default != null:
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
      @DecimalConverter() Decimal totalLabor,
      @DecimalConverter() Decimal totalMaterialsAndDesign,
      @DecimalConverter() Decimal designFees,
      @DecimalConverter() Decimal grandTotal,
      List<QuotationPhaseRequestModel> phases,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplateModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.designFees,
          _that.grandTotal,
          _that.phases,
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
      @DecimalConverter() Decimal totalLabor,
      @DecimalConverter() Decimal totalMaterialsAndDesign,
      @DecimalConverter() Decimal designFees,
      @DecimalConverter() Decimal grandTotal,
      List<QuotationPhaseRequestModel> phases,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplateModel():
        return $default(
          _that.id,
          _that.name,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.designFees,
          _that.grandTotal,
          _that.phases,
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
      @DecimalConverter() Decimal totalLabor,
      @DecimalConverter() Decimal totalMaterialsAndDesign,
      @DecimalConverter() Decimal designFees,
      @DecimalConverter() Decimal grandTotal,
      List<QuotationPhaseRequestModel> phases,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplateModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.designFees,
          _that.grandTotal,
          _that.phases,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QuotationTemplateModel extends QuotationTemplateModel {
  const _QuotationTemplateModel({
    required this.id,
    required this.name,
    @DecimalConverter() required this.totalLabor,
    @DecimalConverter() required this.totalMaterialsAndDesign,
    @DecimalConverter() required this.designFees,
    @DecimalConverter() required this.grandTotal,
    required final List<QuotationPhaseRequestModel> phases,
  }) : _phases = phases,
       super._();
  factory _QuotationTemplateModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationTemplateModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @DecimalConverter()
  final Decimal totalLabor;
  @override
  @DecimalConverter()
  final Decimal totalMaterialsAndDesign;
  @override
  @DecimalConverter()
  final Decimal designFees;
  @override
  @DecimalConverter()
  final Decimal grandTotal;
  final List<QuotationPhaseRequestModel> _phases;
  @override
  List<QuotationPhaseRequestModel> get phases {
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_phases);
  }

  /// Create a copy of QuotationTemplateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationTemplateModelCopyWith<_QuotationTemplateModel> get copyWith =>
      __$QuotationTemplateModelCopyWithImpl<_QuotationTemplateModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationTemplateModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationTemplateModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.totalLabor, totalLabor) ||
                other.totalLabor == totalLabor) &&
            (identical(
                  other.totalMaterialsAndDesign,
                  totalMaterialsAndDesign,
                ) ||
                other.totalMaterialsAndDesign == totalMaterialsAndDesign) &&
            (identical(other.designFees, designFees) ||
                other.designFees == designFees) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            const DeepCollectionEquality().equals(other._phases, _phases));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    totalLabor,
    totalMaterialsAndDesign,
    designFees,
    grandTotal,
    const DeepCollectionEquality().hash(_phases),
  );

  @override
  String toString() {
    return 'QuotationTemplateModel(id: $id, name: $name, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, designFees: $designFees, grandTotal: $grandTotal, phases: $phases)';
  }
}

/// @nodoc
abstract mixin class _$QuotationTemplateModelCopyWith<$Res>
    implements $QuotationTemplateModelCopyWith<$Res> {
  factory _$QuotationTemplateModelCopyWith(
    _QuotationTemplateModel value,
    $Res Function(_QuotationTemplateModel) _then,
  ) = __$QuotationTemplateModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @DecimalConverter() Decimal totalLabor,
    @DecimalConverter() Decimal totalMaterialsAndDesign,
    @DecimalConverter() Decimal designFees,
    @DecimalConverter() Decimal grandTotal,
    List<QuotationPhaseRequestModel> phases,
  });
}

/// @nodoc
class __$QuotationTemplateModelCopyWithImpl<$Res>
    implements _$QuotationTemplateModelCopyWith<$Res> {
  __$QuotationTemplateModelCopyWithImpl(this._self, this._then);

  final _QuotationTemplateModel _self;
  final $Res Function(_QuotationTemplateModel) _then;

  /// Create a copy of QuotationTemplateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? totalLabor = null,
    Object? totalMaterialsAndDesign = null,
    Object? designFees = null,
    Object? grandTotal = null,
    Object? phases = null,
  }) {
    return _then(
      _QuotationTemplateModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        totalLabor: null == totalLabor
            ? _self.totalLabor
            : totalLabor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMaterialsAndDesign: null == totalMaterialsAndDesign
            ? _self.totalMaterialsAndDesign
            : totalMaterialsAndDesign // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        designFees: null == designFees
            ? _self.designFees
            : designFees // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        phases: null == phases
            ? _self._phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseRequestModel>,
      ),
    );
  }
}
