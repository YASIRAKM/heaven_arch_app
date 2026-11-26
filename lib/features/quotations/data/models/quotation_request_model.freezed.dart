// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationRequestModel {
  @QuotationKindConverter()
  QuotationKind get kind;
  String get title;
  @DateOnlyConverter()
  DateTime get quotationDate;
  @NullableDateOnlyConverter()
  DateTime? get validUntil;
  String? get notes;
  List<QuotationPhaseRequestModel>? get phases;
  bool get useDefaultTemplate;

  /// Create a copy of QuotationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationRequestModelCopyWith<QuotationRequestModel> get copyWith =>
      _$QuotationRequestModelCopyWithImpl<QuotationRequestModel>(
        this as QuotationRequestModel,
        _$identity,
      );

  /// Serializes this QuotationRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationRequestModel &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other.phases, phases) &&
            (identical(other.useDefaultTemplate, useDefaultTemplate) ||
                other.useDefaultTemplate == useDefaultTemplate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    title,
    quotationDate,
    validUntil,
    notes,
    const DeepCollectionEquality().hash(phases),
    useDefaultTemplate,
  );

  @override
  String toString() {
    return 'QuotationRequestModel(kind: $kind, title: $title, quotationDate: $quotationDate, validUntil: $validUntil, notes: $notes, phases: $phases, useDefaultTemplate: $useDefaultTemplate)';
  }
}

/// @nodoc
abstract mixin class $QuotationRequestModelCopyWith<$Res> {
  factory $QuotationRequestModelCopyWith(
    QuotationRequestModel value,
    $Res Function(QuotationRequestModel) _then,
  ) = _$QuotationRequestModelCopyWithImpl;
  @useResult
  $Res call({
    @QuotationKindConverter() QuotationKind kind,
    String title,
    @DateOnlyConverter() DateTime quotationDate,
    @NullableDateOnlyConverter() DateTime? validUntil,
    String? notes,
    List<QuotationPhaseRequestModel>? phases,
    bool useDefaultTemplate,
  });
}

/// @nodoc
class _$QuotationRequestModelCopyWithImpl<$Res>
    implements $QuotationRequestModelCopyWith<$Res> {
  _$QuotationRequestModelCopyWithImpl(this._self, this._then);

  final QuotationRequestModel _self;
  final $Res Function(QuotationRequestModel) _then;

  /// Create a copy of QuotationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? validUntil = freezed,
    Object? notes = freezed,
    Object? phases = freezed,
    Object? useDefaultTemplate = null,
  }) {
    return _then(
      _self.copyWith(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationDate: null == quotationDate
            ? _self.quotationDate
            : quotationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        validUntil: freezed == validUntil
            ? _self.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        phases: freezed == phases
            ? _self.phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseRequestModel>?,
        useDefaultTemplate: null == useDefaultTemplate
            ? _self.useDefaultTemplate
            : useDefaultTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationRequestModel].
extension QuotationRequestModelPatterns on QuotationRequestModel {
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
    TResult Function(_QuotationRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationRequestModel() when $default != null:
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
    TResult Function(_QuotationRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationRequestModel():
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
    TResult? Function(_QuotationRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationRequestModel() when $default != null:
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
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @NullableDateOnlyConverter() DateTime? validUntil,
      String? notes,
      List<QuotationPhaseRequestModel>? phases,
      bool useDefaultTemplate,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationRequestModel() when $default != null:
        return $default(
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.validUntil,
          _that.notes,
          _that.phases,
          _that.useDefaultTemplate,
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
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @NullableDateOnlyConverter() DateTime? validUntil,
      String? notes,
      List<QuotationPhaseRequestModel>? phases,
      bool useDefaultTemplate,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationRequestModel():
        return $default(
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.validUntil,
          _that.notes,
          _that.phases,
          _that.useDefaultTemplate,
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
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @NullableDateOnlyConverter() DateTime? validUntil,
      String? notes,
      List<QuotationPhaseRequestModel>? phases,
      bool useDefaultTemplate,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationRequestModel() when $default != null:
        return $default(
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.validUntil,
          _that.notes,
          _that.phases,
          _that.useDefaultTemplate,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QuotationRequestModel extends QuotationRequestModel {
  const _QuotationRequestModel({
    @QuotationKindConverter() required this.kind,
    required this.title,
    @DateOnlyConverter() required this.quotationDate,
    @NullableDateOnlyConverter() required this.validUntil,
    required this.notes,
    required final List<QuotationPhaseRequestModel>? phases,
    required this.useDefaultTemplate,
  }) : _phases = phases,
       super._();
  factory _QuotationRequestModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationRequestModelFromJson(json);

  @override
  @QuotationKindConverter()
  final QuotationKind kind;
  @override
  final String title;
  @override
  @DateOnlyConverter()
  final DateTime quotationDate;
  @override
  @NullableDateOnlyConverter()
  final DateTime? validUntil;
  @override
  final String? notes;
  final List<QuotationPhaseRequestModel>? _phases;
  @override
  List<QuotationPhaseRequestModel>? get phases {
    final value = _phases;
    if (value == null) return null;
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool useDefaultTemplate;

  /// Create a copy of QuotationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationRequestModelCopyWith<_QuotationRequestModel> get copyWith =>
      __$QuotationRequestModelCopyWithImpl<_QuotationRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationRequestModel &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._phases, _phases) &&
            (identical(other.useDefaultTemplate, useDefaultTemplate) ||
                other.useDefaultTemplate == useDefaultTemplate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    title,
    quotationDate,
    validUntil,
    notes,
    const DeepCollectionEquality().hash(_phases),
    useDefaultTemplate,
  );

  @override
  String toString() {
    return 'QuotationRequestModel(kind: $kind, title: $title, quotationDate: $quotationDate, validUntil: $validUntil, notes: $notes, phases: $phases, useDefaultTemplate: $useDefaultTemplate)';
  }
}

/// @nodoc
abstract mixin class _$QuotationRequestModelCopyWith<$Res>
    implements $QuotationRequestModelCopyWith<$Res> {
  factory _$QuotationRequestModelCopyWith(
    _QuotationRequestModel value,
    $Res Function(_QuotationRequestModel) _then,
  ) = __$QuotationRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @QuotationKindConverter() QuotationKind kind,
    String title,
    @DateOnlyConverter() DateTime quotationDate,
    @NullableDateOnlyConverter() DateTime? validUntil,
    String? notes,
    List<QuotationPhaseRequestModel>? phases,
    bool useDefaultTemplate,
  });
}

/// @nodoc
class __$QuotationRequestModelCopyWithImpl<$Res>
    implements _$QuotationRequestModelCopyWith<$Res> {
  __$QuotationRequestModelCopyWithImpl(this._self, this._then);

  final _QuotationRequestModel _self;
  final $Res Function(_QuotationRequestModel) _then;

  /// Create a copy of QuotationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? validUntil = freezed,
    Object? notes = freezed,
    Object? phases = freezed,
    Object? useDefaultTemplate = null,
  }) {
    return _then(
      _QuotationRequestModel(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as QuotationKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationDate: null == quotationDate
            ? _self.quotationDate
            : quotationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        validUntil: freezed == validUntil
            ? _self.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        phases: freezed == phases
            ? _self._phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseRequestModel>?,
        useDefaultTemplate: null == useDefaultTemplate
            ? _self.useDefaultTemplate
            : useDefaultTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
