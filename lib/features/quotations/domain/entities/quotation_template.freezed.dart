// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationTemplate {
  String get id;
  String get name;
  Decimal get totalLabor;
  Decimal get totalMaterialsAndDesign;
  Decimal get designFees;
  Decimal get grandTotal;
  List<QuotationPhaseDraft> get phases;

  /// Create a copy of QuotationTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationTemplateCopyWith<QuotationTemplate> get copyWith =>
      _$QuotationTemplateCopyWithImpl<QuotationTemplate>(
        this as QuotationTemplate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationTemplate &&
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
    return 'QuotationTemplate(id: $id, name: $name, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, designFees: $designFees, grandTotal: $grandTotal, phases: $phases)';
  }
}

/// @nodoc
abstract mixin class $QuotationTemplateCopyWith<$Res> {
  factory $QuotationTemplateCopyWith(
    QuotationTemplate value,
    $Res Function(QuotationTemplate) _then,
  ) = _$QuotationTemplateCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    Decimal totalLabor,
    Decimal totalMaterialsAndDesign,
    Decimal designFees,
    Decimal grandTotal,
    List<QuotationPhaseDraft> phases,
  });
}

/// @nodoc
class _$QuotationTemplateCopyWithImpl<$Res>
    implements $QuotationTemplateCopyWith<$Res> {
  _$QuotationTemplateCopyWithImpl(this._self, this._then);

  final QuotationTemplate _self;
  final $Res Function(QuotationTemplate) _then;

  /// Create a copy of QuotationTemplate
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
                  as List<QuotationPhaseDraft>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationTemplate].
extension QuotationTemplatePatterns on QuotationTemplate {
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
    TResult Function(_QuotationTemplate value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplate() when $default != null:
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
    TResult Function(_QuotationTemplate value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplate():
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
    TResult? Function(_QuotationTemplate value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplate() when $default != null:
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
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal designFees,
      Decimal grandTotal,
      List<QuotationPhaseDraft> phases,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplate() when $default != null:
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
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal designFees,
      Decimal grandTotal,
      List<QuotationPhaseDraft> phases,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplate():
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
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal designFees,
      Decimal grandTotal,
      List<QuotationPhaseDraft> phases,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationTemplate() when $default != null:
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

class _QuotationTemplate implements QuotationTemplate {
  const _QuotationTemplate({
    required this.id,
    required this.name,
    required this.totalLabor,
    required this.totalMaterialsAndDesign,
    required this.designFees,
    required this.grandTotal,
    required final List<QuotationPhaseDraft> phases,
  }) : _phases = phases;

  @override
  final String id;
  @override
  final String name;
  @override
  final Decimal totalLabor;
  @override
  final Decimal totalMaterialsAndDesign;
  @override
  final Decimal designFees;
  @override
  final Decimal grandTotal;
  final List<QuotationPhaseDraft> _phases;
  @override
  List<QuotationPhaseDraft> get phases {
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_phases);
  }

  /// Create a copy of QuotationTemplate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationTemplateCopyWith<_QuotationTemplate> get copyWith =>
      __$QuotationTemplateCopyWithImpl<_QuotationTemplate>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationTemplate &&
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
    return 'QuotationTemplate(id: $id, name: $name, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, designFees: $designFees, grandTotal: $grandTotal, phases: $phases)';
  }
}

/// @nodoc
abstract mixin class _$QuotationTemplateCopyWith<$Res>
    implements $QuotationTemplateCopyWith<$Res> {
  factory _$QuotationTemplateCopyWith(
    _QuotationTemplate value,
    $Res Function(_QuotationTemplate) _then,
  ) = __$QuotationTemplateCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    Decimal totalLabor,
    Decimal totalMaterialsAndDesign,
    Decimal designFees,
    Decimal grandTotal,
    List<QuotationPhaseDraft> phases,
  });
}

/// @nodoc
class __$QuotationTemplateCopyWithImpl<$Res>
    implements _$QuotationTemplateCopyWith<$Res> {
  __$QuotationTemplateCopyWithImpl(this._self, this._then);

  final _QuotationTemplate _self;
  final $Res Function(_QuotationTemplate) _then;

  /// Create a copy of QuotationTemplate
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
      _QuotationTemplate(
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
                  as List<QuotationPhaseDraft>,
      ),
    );
  }
}
