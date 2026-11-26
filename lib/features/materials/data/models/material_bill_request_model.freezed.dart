// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_bill_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialBillRequestModel {
  String? get projectId;
  String get vendorId;
  String get billNumber;
  @DateOnlyConverter()
  DateTime get billDate;
  String? get category;
  String? get siteReference;
  @DecimalConverter()
  Decimal get freight;
  @DecimalConverter()
  Decimal get loading;
  @DecimalConverter()
  Decimal get otherCharges;
  @DecimalConverter()
  Decimal get otherAdjustment;
  @DecimalConverter()
  Decimal get rounding;
  String? get notes;
  List<MaterialBillLineRequestModel> get lines;

  /// Create a copy of MaterialBillRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialBillRequestModelCopyWith<MaterialBillRequestModel> get copyWith =>
      _$MaterialBillRequestModelCopyWithImpl<MaterialBillRequestModel>(
        this as MaterialBillRequestModel,
        _$identity,
      );

  /// Serializes this MaterialBillRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialBillRequestModel &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.siteReference, siteReference) ||
                other.siteReference == siteReference) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other.lines, lines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectId,
    vendorId,
    billNumber,
    billDate,
    category,
    siteReference,
    freight,
    loading,
    otherCharges,
    otherAdjustment,
    rounding,
    notes,
    const DeepCollectionEquality().hash(lines),
  );

  @override
  String toString() {
    return 'MaterialBillRequestModel(projectId: $projectId, vendorId: $vendorId, billNumber: $billNumber, billDate: $billDate, category: $category, siteReference: $siteReference, freight: $freight, loading: $loading, otherCharges: $otherCharges, otherAdjustment: $otherAdjustment, rounding: $rounding, notes: $notes, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $MaterialBillRequestModelCopyWith<$Res> {
  factory $MaterialBillRequestModelCopyWith(
    MaterialBillRequestModel value,
    $Res Function(MaterialBillRequestModel) _then,
  ) = _$MaterialBillRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String? projectId,
    String vendorId,
    String billNumber,
    @DateOnlyConverter() DateTime billDate,
    String? category,
    String? siteReference,
    @DecimalConverter() Decimal freight,
    @DecimalConverter() Decimal loading,
    @DecimalConverter() Decimal otherCharges,
    @DecimalConverter() Decimal otherAdjustment,
    @DecimalConverter() Decimal rounding,
    String? notes,
    List<MaterialBillLineRequestModel> lines,
  });
}

/// @nodoc
class _$MaterialBillRequestModelCopyWithImpl<$Res>
    implements $MaterialBillRequestModelCopyWith<$Res> {
  _$MaterialBillRequestModelCopyWithImpl(this._self, this._then);

  final MaterialBillRequestModel _self;
  final $Res Function(MaterialBillRequestModel) _then;

  /// Create a copy of MaterialBillRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectId = freezed,
    Object? vendorId = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? category = freezed,
    Object? siteReference = freezed,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? notes = freezed,
    Object? lines = null,
  }) {
    return _then(
      _self.copyWith(
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
        billNumber: null == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        billDate: null == billDate
            ? _self.billDate
            : billDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        siteReference: freezed == siteReference
            ? _self.siteReference
            : siteReference // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialBillLineRequestModel>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialBillRequestModel].
extension MaterialBillRequestModelPatterns on MaterialBillRequestModel {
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
    TResult Function(_MaterialBillRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillRequestModel() when $default != null:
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
    TResult Function(_MaterialBillRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillRequestModel():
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
    TResult? Function(_MaterialBillRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillRequestModel() when $default != null:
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
      String? projectId,
      String vendorId,
      String billNumber,
      @DateOnlyConverter() DateTime billDate,
      String? category,
      String? siteReference,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      String? notes,
      List<MaterialBillLineRequestModel> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillRequestModel() when $default != null:
        return $default(
          _that.projectId,
          _that.vendorId,
          _that.billNumber,
          _that.billDate,
          _that.category,
          _that.siteReference,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.notes,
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
      String? projectId,
      String vendorId,
      String billNumber,
      @DateOnlyConverter() DateTime billDate,
      String? category,
      String? siteReference,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      String? notes,
      List<MaterialBillLineRequestModel> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillRequestModel():
        return $default(
          _that.projectId,
          _that.vendorId,
          _that.billNumber,
          _that.billDate,
          _that.category,
          _that.siteReference,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.notes,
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
      String? projectId,
      String vendorId,
      String billNumber,
      @DateOnlyConverter() DateTime billDate,
      String? category,
      String? siteReference,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      String? notes,
      List<MaterialBillLineRequestModel> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillRequestModel() when $default != null:
        return $default(
          _that.projectId,
          _that.vendorId,
          _that.billNumber,
          _that.billDate,
          _that.category,
          _that.siteReference,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.notes,
          _that.lines,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MaterialBillRequestModel implements MaterialBillRequestModel {
  const _MaterialBillRequestModel({
    required this.projectId,
    required this.vendorId,
    required this.billNumber,
    @DateOnlyConverter() required this.billDate,
    required this.category,
    required this.siteReference,
    @DecimalConverter() required this.freight,
    @DecimalConverter() required this.loading,
    @DecimalConverter() required this.otherCharges,
    @DecimalConverter() required this.otherAdjustment,
    @DecimalConverter() required this.rounding,
    required this.notes,
    required final List<MaterialBillLineRequestModel> lines,
  }) : _lines = lines;
  factory _MaterialBillRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillRequestModelFromJson(json);

  @override
  final String? projectId;
  @override
  final String vendorId;
  @override
  final String billNumber;
  @override
  @DateOnlyConverter()
  final DateTime billDate;
  @override
  final String? category;
  @override
  final String? siteReference;
  @override
  @DecimalConverter()
  final Decimal freight;
  @override
  @DecimalConverter()
  final Decimal loading;
  @override
  @DecimalConverter()
  final Decimal otherCharges;
  @override
  @DecimalConverter()
  final Decimal otherAdjustment;
  @override
  @DecimalConverter()
  final Decimal rounding;
  @override
  final String? notes;
  final List<MaterialBillLineRequestModel> _lines;
  @override
  List<MaterialBillLineRequestModel> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of MaterialBillRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialBillRequestModelCopyWith<_MaterialBillRequestModel> get copyWith =>
      __$MaterialBillRequestModelCopyWithImpl<_MaterialBillRequestModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$MaterialBillRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialBillRequestModel &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.siteReference, siteReference) ||
                other.siteReference == siteReference) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectId,
    vendorId,
    billNumber,
    billDate,
    category,
    siteReference,
    freight,
    loading,
    otherCharges,
    otherAdjustment,
    rounding,
    notes,
    const DeepCollectionEquality().hash(_lines),
  );

  @override
  String toString() {
    return 'MaterialBillRequestModel(projectId: $projectId, vendorId: $vendorId, billNumber: $billNumber, billDate: $billDate, category: $category, siteReference: $siteReference, freight: $freight, loading: $loading, otherCharges: $otherCharges, otherAdjustment: $otherAdjustment, rounding: $rounding, notes: $notes, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$MaterialBillRequestModelCopyWith<$Res>
    implements $MaterialBillRequestModelCopyWith<$Res> {
  factory _$MaterialBillRequestModelCopyWith(
    _MaterialBillRequestModel value,
    $Res Function(_MaterialBillRequestModel) _then,
  ) = __$MaterialBillRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String? projectId,
    String vendorId,
    String billNumber,
    @DateOnlyConverter() DateTime billDate,
    String? category,
    String? siteReference,
    @DecimalConverter() Decimal freight,
    @DecimalConverter() Decimal loading,
    @DecimalConverter() Decimal otherCharges,
    @DecimalConverter() Decimal otherAdjustment,
    @DecimalConverter() Decimal rounding,
    String? notes,
    List<MaterialBillLineRequestModel> lines,
  });
}

/// @nodoc
class __$MaterialBillRequestModelCopyWithImpl<$Res>
    implements _$MaterialBillRequestModelCopyWith<$Res> {
  __$MaterialBillRequestModelCopyWithImpl(this._self, this._then);

  final _MaterialBillRequestModel _self;
  final $Res Function(_MaterialBillRequestModel) _then;

  /// Create a copy of MaterialBillRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? projectId = freezed,
    Object? vendorId = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? category = freezed,
    Object? siteReference = freezed,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? notes = freezed,
    Object? lines = null,
  }) {
    return _then(
      _MaterialBillRequestModel(
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
        billNumber: null == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        billDate: null == billDate
            ? _self.billDate
            : billDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        siteReference: freezed == siteReference
            ? _self.siteReference
            : siteReference // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialBillLineRequestModel>,
      ),
    );
  }
}
