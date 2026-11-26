// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_bill_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialBillModel {
  String get id;
  String? get projectId;
  String? get projectName;
  String get vendorId;
  String get vendorName;
  String get billNumber;
  @DateOnlyConverter()
  DateTime get billDate;
  String? get category;
  String? get siteReference;
  String get captureMode;
  String get status;
  @DecimalConverter()
  Decimal get grossAmount;
  @DecimalConverter()
  Decimal get freight;
  @DecimalConverter()
  Decimal get loading;
  @DecimalConverter()
  Decimal get otherCharges;
  @DecimalConverter()
  Decimal get returnTotal;
  @DecimalConverter()
  Decimal get otherAdjustment;
  @DecimalConverter()
  Decimal get rounding;
  @DecimalConverter()
  Decimal get netAmount;
  @DecimalConverter()
  Decimal get postedReturnTotal;
  @DecimalConverter()
  Decimal get netAfterReturns;
  String? get notes;
  String? get sourceCaptureId;
  @NullableUtcDateTimeConverter()
  DateTime? get reviewedAtUtc;
  @NullableUtcDateTimeConverter()
  DateTime? get postedAtUtc;
  @NullableUtcDateTimeConverter()
  DateTime? get voidedAtUtc;
  String? get voidReason;
  List<MaterialBillLineModel> get lines;
  List<MaterialReturnModel> get returns;
  List<FileAttachmentModel> get attachments;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  @UtcDateTimeConverter()
  DateTime get updatedAtUtc;

  /// Create a copy of MaterialBillModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialBillModelCopyWith<MaterialBillModel> get copyWith =>
      _$MaterialBillModelCopyWithImpl<MaterialBillModel>(
        this as MaterialBillModel,
        _$identity,
      );

  /// Serializes this MaterialBillModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialBillModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.siteReference, siteReference) ||
                other.siteReference == siteReference) &&
            (identical(other.captureMode, captureMode) ||
                other.captureMode == captureMode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.grossAmount, grossAmount) ||
                other.grossAmount == grossAmount) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.returnTotal, returnTotal) ||
                other.returnTotal == returnTotal) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.postedReturnTotal, postedReturnTotal) ||
                other.postedReturnTotal == postedReturnTotal) &&
            (identical(other.netAfterReturns, netAfterReturns) ||
                other.netAfterReturns == netAfterReturns) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.sourceCaptureId, sourceCaptureId) ||
                other.sourceCaptureId == sourceCaptureId) &&
            (identical(other.reviewedAtUtc, reviewedAtUtc) ||
                other.reviewedAtUtc == reviewedAtUtc) &&
            (identical(other.postedAtUtc, postedAtUtc) ||
                other.postedAtUtc == postedAtUtc) &&
            (identical(other.voidedAtUtc, voidedAtUtc) ||
                other.voidedAtUtc == voidedAtUtc) &&
            (identical(other.voidReason, voidReason) ||
                other.voidReason == voidReason) &&
            const DeepCollectionEquality().equals(other.lines, lines) &&
            const DeepCollectionEquality().equals(other.returns, returns) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    projectId,
    projectName,
    vendorId,
    vendorName,
    billNumber,
    billDate,
    category,
    siteReference,
    captureMode,
    status,
    grossAmount,
    freight,
    loading,
    otherCharges,
    returnTotal,
    otherAdjustment,
    rounding,
    netAmount,
    postedReturnTotal,
    netAfterReturns,
    notes,
    sourceCaptureId,
    reviewedAtUtc,
    postedAtUtc,
    voidedAtUtc,
    voidReason,
    const DeepCollectionEquality().hash(lines),
    const DeepCollectionEquality().hash(returns),
    const DeepCollectionEquality().hash(attachments),
    createdAtUtc,
    updatedAtUtc,
  ]);

  @override
  String toString() {
    return 'MaterialBillModel(id: $id, projectId: $projectId, projectName: $projectName, vendorId: $vendorId, vendorName: $vendorName, billNumber: $billNumber, billDate: $billDate, category: $category, siteReference: $siteReference, captureMode: $captureMode, status: $status, grossAmount: $grossAmount, freight: $freight, loading: $loading, otherCharges: $otherCharges, returnTotal: $returnTotal, otherAdjustment: $otherAdjustment, rounding: $rounding, netAmount: $netAmount, postedReturnTotal: $postedReturnTotal, netAfterReturns: $netAfterReturns, notes: $notes, sourceCaptureId: $sourceCaptureId, reviewedAtUtc: $reviewedAtUtc, postedAtUtc: $postedAtUtc, voidedAtUtc: $voidedAtUtc, voidReason: $voidReason, lines: $lines, returns: $returns, attachments: $attachments, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $MaterialBillModelCopyWith<$Res> {
  factory $MaterialBillModelCopyWith(
    MaterialBillModel value,
    $Res Function(MaterialBillModel) _then,
  ) = _$MaterialBillModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? projectId,
    String? projectName,
    String vendorId,
    String vendorName,
    String billNumber,
    @DateOnlyConverter() DateTime billDate,
    String? category,
    String? siteReference,
    String captureMode,
    String status,
    @DecimalConverter() Decimal grossAmount,
    @DecimalConverter() Decimal freight,
    @DecimalConverter() Decimal loading,
    @DecimalConverter() Decimal otherCharges,
    @DecimalConverter() Decimal returnTotal,
    @DecimalConverter() Decimal otherAdjustment,
    @DecimalConverter() Decimal rounding,
    @DecimalConverter() Decimal netAmount,
    @DecimalConverter() Decimal postedReturnTotal,
    @DecimalConverter() Decimal netAfterReturns,
    String? notes,
    String? sourceCaptureId,
    @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? postedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? voidedAtUtc,
    String? voidReason,
    List<MaterialBillLineModel> lines,
    List<MaterialReturnModel> returns,
    List<FileAttachmentModel> attachments,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$MaterialBillModelCopyWithImpl<$Res>
    implements $MaterialBillModelCopyWith<$Res> {
  _$MaterialBillModelCopyWithImpl(this._self, this._then);

  final MaterialBillModel _self;
  final $Res Function(MaterialBillModel) _then;

  /// Create a copy of MaterialBillModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? vendorId = null,
    Object? vendorName = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? category = freezed,
    Object? siteReference = freezed,
    Object? captureMode = null,
    Object? status = null,
    Object? grossAmount = null,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? returnTotal = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? netAmount = null,
    Object? postedReturnTotal = null,
    Object? netAfterReturns = null,
    Object? notes = freezed,
    Object? sourceCaptureId = freezed,
    Object? reviewedAtUtc = freezed,
    Object? postedAtUtc = freezed,
    Object? voidedAtUtc = freezed,
    Object? voidReason = freezed,
    Object? lines = null,
    Object? returns = null,
    Object? attachments = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectName: freezed == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorName: null == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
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
        captureMode: null == captureMode
            ? _self.captureMode
            : captureMode // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        grossAmount: null == grossAmount
            ? _self.grossAmount
            : grossAmount // ignore: cast_nullable_to_non_nullable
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
        returnTotal: null == returnTotal
            ? _self.returnTotal
            : returnTotal // ignore: cast_nullable_to_non_nullable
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
        postedReturnTotal: null == postedReturnTotal
            ? _self.postedReturnTotal
            : postedReturnTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAfterReturns: null == netAfterReturns
            ? _self.netAfterReturns
            : netAfterReturns // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        sourceCaptureId: freezed == sourceCaptureId
            ? _self.sourceCaptureId
            : sourceCaptureId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedAtUtc: freezed == reviewedAtUtc
            ? _self.reviewedAtUtc
            : reviewedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        postedAtUtc: freezed == postedAtUtc
            ? _self.postedAtUtc
            : postedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voidedAtUtc: freezed == voidedAtUtc
            ? _self.voidedAtUtc
            : voidedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voidReason: freezed == voidReason
            ? _self.voidReason
            : voidReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialBillLineModel>,
        returns: null == returns
            ? _self.returns
            : returns // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturnModel>,
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachmentModel>,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialBillModel].
extension MaterialBillModelPatterns on MaterialBillModel {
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
    TResult Function(_MaterialBillModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillModel() when $default != null:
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
    TResult Function(_MaterialBillModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillModel():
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
    TResult? Function(_MaterialBillModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillModel() when $default != null:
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
      String? projectId,
      String? projectName,
      String vendorId,
      String vendorName,
      String billNumber,
      @DateOnlyConverter() DateTime billDate,
      String? category,
      String? siteReference,
      String captureMode,
      String status,
      @DecimalConverter() Decimal grossAmount,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal returnTotal,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      @DecimalConverter() Decimal netAmount,
      @DecimalConverter() Decimal postedReturnTotal,
      @DecimalConverter() Decimal netAfterReturns,
      String? notes,
      String? sourceCaptureId,
      @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? postedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? voidedAtUtc,
      String? voidReason,
      List<MaterialBillLineModel> lines,
      List<MaterialReturnModel> returns,
      List<FileAttachmentModel> attachments,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBillModel() when $default != null:
        return $default(
          _that.id,
          _that.projectId,
          _that.projectName,
          _that.vendorId,
          _that.vendorName,
          _that.billNumber,
          _that.billDate,
          _that.category,
          _that.siteReference,
          _that.captureMode,
          _that.status,
          _that.grossAmount,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.returnTotal,
          _that.otherAdjustment,
          _that.rounding,
          _that.netAmount,
          _that.postedReturnTotal,
          _that.netAfterReturns,
          _that.notes,
          _that.sourceCaptureId,
          _that.reviewedAtUtc,
          _that.postedAtUtc,
          _that.voidedAtUtc,
          _that.voidReason,
          _that.lines,
          _that.returns,
          _that.attachments,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String? projectId,
      String? projectName,
      String vendorId,
      String vendorName,
      String billNumber,
      @DateOnlyConverter() DateTime billDate,
      String? category,
      String? siteReference,
      String captureMode,
      String status,
      @DecimalConverter() Decimal grossAmount,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal returnTotal,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      @DecimalConverter() Decimal netAmount,
      @DecimalConverter() Decimal postedReturnTotal,
      @DecimalConverter() Decimal netAfterReturns,
      String? notes,
      String? sourceCaptureId,
      @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? postedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? voidedAtUtc,
      String? voidReason,
      List<MaterialBillLineModel> lines,
      List<MaterialReturnModel> returns,
      List<FileAttachmentModel> attachments,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillModel():
        return $default(
          _that.id,
          _that.projectId,
          _that.projectName,
          _that.vendorId,
          _that.vendorName,
          _that.billNumber,
          _that.billDate,
          _that.category,
          _that.siteReference,
          _that.captureMode,
          _that.status,
          _that.grossAmount,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.returnTotal,
          _that.otherAdjustment,
          _that.rounding,
          _that.netAmount,
          _that.postedReturnTotal,
          _that.netAfterReturns,
          _that.notes,
          _that.sourceCaptureId,
          _that.reviewedAtUtc,
          _that.postedAtUtc,
          _that.voidedAtUtc,
          _that.voidReason,
          _that.lines,
          _that.returns,
          _that.attachments,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String? projectId,
      String? projectName,
      String vendorId,
      String vendorName,
      String billNumber,
      @DateOnlyConverter() DateTime billDate,
      String? category,
      String? siteReference,
      String captureMode,
      String status,
      @DecimalConverter() Decimal grossAmount,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal returnTotal,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      @DecimalConverter() Decimal netAmount,
      @DecimalConverter() Decimal postedReturnTotal,
      @DecimalConverter() Decimal netAfterReturns,
      String? notes,
      String? sourceCaptureId,
      @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? postedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? voidedAtUtc,
      String? voidReason,
      List<MaterialBillLineModel> lines,
      List<MaterialReturnModel> returns,
      List<FileAttachmentModel> attachments,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBillModel() when $default != null:
        return $default(
          _that.id,
          _that.projectId,
          _that.projectName,
          _that.vendorId,
          _that.vendorName,
          _that.billNumber,
          _that.billDate,
          _that.category,
          _that.siteReference,
          _that.captureMode,
          _that.status,
          _that.grossAmount,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.returnTotal,
          _that.otherAdjustment,
          _that.rounding,
          _that.netAmount,
          _that.postedReturnTotal,
          _that.netAfterReturns,
          _that.notes,
          _that.sourceCaptureId,
          _that.reviewedAtUtc,
          _that.postedAtUtc,
          _that.voidedAtUtc,
          _that.voidReason,
          _that.lines,
          _that.returns,
          _that.attachments,
          _that.createdAtUtc,
          _that.updatedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MaterialBillModel extends MaterialBillModel {
  const _MaterialBillModel({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.vendorId,
    required this.vendorName,
    required this.billNumber,
    @DateOnlyConverter() required this.billDate,
    required this.category,
    required this.siteReference,
    required this.captureMode,
    required this.status,
    @DecimalConverter() required this.grossAmount,
    @DecimalConverter() required this.freight,
    @DecimalConverter() required this.loading,
    @DecimalConverter() required this.otherCharges,
    @DecimalConverter() required this.returnTotal,
    @DecimalConverter() required this.otherAdjustment,
    @DecimalConverter() required this.rounding,
    @DecimalConverter() required this.netAmount,
    @DecimalConverter() required this.postedReturnTotal,
    @DecimalConverter() required this.netAfterReturns,
    required this.notes,
    required this.sourceCaptureId,
    @NullableUtcDateTimeConverter() required this.reviewedAtUtc,
    @NullableUtcDateTimeConverter() required this.postedAtUtc,
    @NullableUtcDateTimeConverter() required this.voidedAtUtc,
    required this.voidReason,
    required final List<MaterialBillLineModel> lines,
    required final List<MaterialReturnModel> returns,
    required final List<FileAttachmentModel> attachments,
    @UtcDateTimeConverter() required this.createdAtUtc,
    @UtcDateTimeConverter() required this.updatedAtUtc,
  }) : _lines = lines,
       _returns = returns,
       _attachments = attachments,
       super._();
  factory _MaterialBillModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillModelFromJson(json);

  @override
  final String id;
  @override
  final String? projectId;
  @override
  final String? projectName;
  @override
  final String vendorId;
  @override
  final String vendorName;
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
  final String captureMode;
  @override
  final String status;
  @override
  @DecimalConverter()
  final Decimal grossAmount;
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
  final Decimal returnTotal;
  @override
  @DecimalConverter()
  final Decimal otherAdjustment;
  @override
  @DecimalConverter()
  final Decimal rounding;
  @override
  @DecimalConverter()
  final Decimal netAmount;
  @override
  @DecimalConverter()
  final Decimal postedReturnTotal;
  @override
  @DecimalConverter()
  final Decimal netAfterReturns;
  @override
  final String? notes;
  @override
  final String? sourceCaptureId;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? reviewedAtUtc;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? postedAtUtc;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? voidedAtUtc;
  @override
  final String? voidReason;
  final List<MaterialBillLineModel> _lines;
  @override
  List<MaterialBillLineModel> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  final List<MaterialReturnModel> _returns;
  @override
  List<MaterialReturnModel> get returns {
    if (_returns is EqualUnmodifiableListView) return _returns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_returns);
  }

  final List<FileAttachmentModel> _attachments;
  @override
  List<FileAttachmentModel> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  @UtcDateTimeConverter()
  final DateTime updatedAtUtc;

  /// Create a copy of MaterialBillModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialBillModelCopyWith<_MaterialBillModel> get copyWith =>
      __$MaterialBillModelCopyWithImpl<_MaterialBillModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MaterialBillModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialBillModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.billDate, billDate) ||
                other.billDate == billDate) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.siteReference, siteReference) ||
                other.siteReference == siteReference) &&
            (identical(other.captureMode, captureMode) ||
                other.captureMode == captureMode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.grossAmount, grossAmount) ||
                other.grossAmount == grossAmount) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.returnTotal, returnTotal) ||
                other.returnTotal == returnTotal) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.postedReturnTotal, postedReturnTotal) ||
                other.postedReturnTotal == postedReturnTotal) &&
            (identical(other.netAfterReturns, netAfterReturns) ||
                other.netAfterReturns == netAfterReturns) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.sourceCaptureId, sourceCaptureId) ||
                other.sourceCaptureId == sourceCaptureId) &&
            (identical(other.reviewedAtUtc, reviewedAtUtc) ||
                other.reviewedAtUtc == reviewedAtUtc) &&
            (identical(other.postedAtUtc, postedAtUtc) ||
                other.postedAtUtc == postedAtUtc) &&
            (identical(other.voidedAtUtc, voidedAtUtc) ||
                other.voidedAtUtc == voidedAtUtc) &&
            (identical(other.voidReason, voidReason) ||
                other.voidReason == voidReason) &&
            const DeepCollectionEquality().equals(other._lines, _lines) &&
            const DeepCollectionEquality().equals(other._returns, _returns) &&
            const DeepCollectionEquality().equals(
              other._attachments,
              _attachments,
            ) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    projectId,
    projectName,
    vendorId,
    vendorName,
    billNumber,
    billDate,
    category,
    siteReference,
    captureMode,
    status,
    grossAmount,
    freight,
    loading,
    otherCharges,
    returnTotal,
    otherAdjustment,
    rounding,
    netAmount,
    postedReturnTotal,
    netAfterReturns,
    notes,
    sourceCaptureId,
    reviewedAtUtc,
    postedAtUtc,
    voidedAtUtc,
    voidReason,
    const DeepCollectionEquality().hash(_lines),
    const DeepCollectionEquality().hash(_returns),
    const DeepCollectionEquality().hash(_attachments),
    createdAtUtc,
    updatedAtUtc,
  ]);

  @override
  String toString() {
    return 'MaterialBillModel(id: $id, projectId: $projectId, projectName: $projectName, vendorId: $vendorId, vendorName: $vendorName, billNumber: $billNumber, billDate: $billDate, category: $category, siteReference: $siteReference, captureMode: $captureMode, status: $status, grossAmount: $grossAmount, freight: $freight, loading: $loading, otherCharges: $otherCharges, returnTotal: $returnTotal, otherAdjustment: $otherAdjustment, rounding: $rounding, netAmount: $netAmount, postedReturnTotal: $postedReturnTotal, netAfterReturns: $netAfterReturns, notes: $notes, sourceCaptureId: $sourceCaptureId, reviewedAtUtc: $reviewedAtUtc, postedAtUtc: $postedAtUtc, voidedAtUtc: $voidedAtUtc, voidReason: $voidReason, lines: $lines, returns: $returns, attachments: $attachments, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$MaterialBillModelCopyWith<$Res>
    implements $MaterialBillModelCopyWith<$Res> {
  factory _$MaterialBillModelCopyWith(
    _MaterialBillModel value,
    $Res Function(_MaterialBillModel) _then,
  ) = __$MaterialBillModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String? projectId,
    String? projectName,
    String vendorId,
    String vendorName,
    String billNumber,
    @DateOnlyConverter() DateTime billDate,
    String? category,
    String? siteReference,
    String captureMode,
    String status,
    @DecimalConverter() Decimal grossAmount,
    @DecimalConverter() Decimal freight,
    @DecimalConverter() Decimal loading,
    @DecimalConverter() Decimal otherCharges,
    @DecimalConverter() Decimal returnTotal,
    @DecimalConverter() Decimal otherAdjustment,
    @DecimalConverter() Decimal rounding,
    @DecimalConverter() Decimal netAmount,
    @DecimalConverter() Decimal postedReturnTotal,
    @DecimalConverter() Decimal netAfterReturns,
    String? notes,
    String? sourceCaptureId,
    @NullableUtcDateTimeConverter() DateTime? reviewedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? postedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? voidedAtUtc,
    String? voidReason,
    List<MaterialBillLineModel> lines,
    List<MaterialReturnModel> returns,
    List<FileAttachmentModel> attachments,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$MaterialBillModelCopyWithImpl<$Res>
    implements _$MaterialBillModelCopyWith<$Res> {
  __$MaterialBillModelCopyWithImpl(this._self, this._then);

  final _MaterialBillModel _self;
  final $Res Function(_MaterialBillModel) _then;

  /// Create a copy of MaterialBillModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? vendorId = null,
    Object? vendorName = null,
    Object? billNumber = null,
    Object? billDate = null,
    Object? category = freezed,
    Object? siteReference = freezed,
    Object? captureMode = null,
    Object? status = null,
    Object? grossAmount = null,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? returnTotal = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? netAmount = null,
    Object? postedReturnTotal = null,
    Object? netAfterReturns = null,
    Object? notes = freezed,
    Object? sourceCaptureId = freezed,
    Object? reviewedAtUtc = freezed,
    Object? postedAtUtc = freezed,
    Object? voidedAtUtc = freezed,
    Object? voidReason = freezed,
    Object? lines = null,
    Object? returns = null,
    Object? attachments = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _MaterialBillModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectName: freezed == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: null == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String,
        vendorName: null == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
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
        captureMode: null == captureMode
            ? _self.captureMode
            : captureMode // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        grossAmount: null == grossAmount
            ? _self.grossAmount
            : grossAmount // ignore: cast_nullable_to_non_nullable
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
        returnTotal: null == returnTotal
            ? _self.returnTotal
            : returnTotal // ignore: cast_nullable_to_non_nullable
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
        postedReturnTotal: null == postedReturnTotal
            ? _self.postedReturnTotal
            : postedReturnTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAfterReturns: null == netAfterReturns
            ? _self.netAfterReturns
            : netAfterReturns // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        sourceCaptureId: freezed == sourceCaptureId
            ? _self.sourceCaptureId
            : sourceCaptureId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedAtUtc: freezed == reviewedAtUtc
            ? _self.reviewedAtUtc
            : reviewedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        postedAtUtc: freezed == postedAtUtc
            ? _self.postedAtUtc
            : postedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voidedAtUtc: freezed == voidedAtUtc
            ? _self.voidedAtUtc
            : voidedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voidReason: freezed == voidReason
            ? _self.voidReason
            : voidReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialBillLineModel>,
        returns: null == returns
            ? _self._returns
            : returns // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturnModel>,
        attachments: null == attachments
            ? _self._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachmentModel>,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
