// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_bill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialBill {
  String get id;
  String? get projectId;
  String? get projectName;
  String get vendorId;
  String get vendorName;
  String get billNumber;
  DateTime get billDate;
  String? get category;
  String? get siteReference;
  CaptureMode get captureMode;
  MaterialBillStatus get status;
  Decimal get grossAmount;
  Decimal get freight;
  Decimal get loading;
  Decimal get otherCharges;
  Decimal get returnTotal;
  Decimal get otherAdjustment;
  Decimal get rounding;
  Decimal get netAmount;
  Decimal get postedReturnTotal;
  Decimal get netAfterReturns;
  String? get notes;
  String? get sourceCaptureId;
  DateTime? get reviewedAtUtc;
  DateTime? get postedAtUtc;
  DateTime? get voidedAtUtc;
  String? get voidReason;
  List<MaterialBillLine> get lines;
  List<MaterialReturn> get returns;
  List<FileAttachment> get attachments;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;

  /// Create a copy of MaterialBill
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialBillCopyWith<MaterialBill> get copyWith =>
      _$MaterialBillCopyWithImpl<MaterialBill>(
        this as MaterialBill,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialBill &&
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
    return 'MaterialBill(id: $id, projectId: $projectId, projectName: $projectName, vendorId: $vendorId, vendorName: $vendorName, billNumber: $billNumber, billDate: $billDate, category: $category, siteReference: $siteReference, captureMode: $captureMode, status: $status, grossAmount: $grossAmount, freight: $freight, loading: $loading, otherCharges: $otherCharges, returnTotal: $returnTotal, otherAdjustment: $otherAdjustment, rounding: $rounding, netAmount: $netAmount, postedReturnTotal: $postedReturnTotal, netAfterReturns: $netAfterReturns, notes: $notes, sourceCaptureId: $sourceCaptureId, reviewedAtUtc: $reviewedAtUtc, postedAtUtc: $postedAtUtc, voidedAtUtc: $voidedAtUtc, voidReason: $voidReason, lines: $lines, returns: $returns, attachments: $attachments, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $MaterialBillCopyWith<$Res> {
  factory $MaterialBillCopyWith(
    MaterialBill value,
    $Res Function(MaterialBill) _then,
  ) = _$MaterialBillCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? projectId,
    String? projectName,
    String vendorId,
    String vendorName,
    String billNumber,
    DateTime billDate,
    String? category,
    String? siteReference,
    CaptureMode captureMode,
    MaterialBillStatus status,
    Decimal grossAmount,
    Decimal freight,
    Decimal loading,
    Decimal otherCharges,
    Decimal returnTotal,
    Decimal otherAdjustment,
    Decimal rounding,
    Decimal netAmount,
    Decimal postedReturnTotal,
    Decimal netAfterReturns,
    String? notes,
    String? sourceCaptureId,
    DateTime? reviewedAtUtc,
    DateTime? postedAtUtc,
    DateTime? voidedAtUtc,
    String? voidReason,
    List<MaterialBillLine> lines,
    List<MaterialReturn> returns,
    List<FileAttachment> attachments,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$MaterialBillCopyWithImpl<$Res> implements $MaterialBillCopyWith<$Res> {
  _$MaterialBillCopyWithImpl(this._self, this._then);

  final MaterialBill _self;
  final $Res Function(MaterialBill) _then;

  /// Create a copy of MaterialBill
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
                  as CaptureMode,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MaterialBillStatus,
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
                  as List<MaterialBillLine>,
        returns: null == returns
            ? _self.returns
            : returns // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturn>,
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachment>,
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

/// Adds pattern-matching-related methods to [MaterialBill].
extension MaterialBillPatterns on MaterialBill {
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
    TResult Function(_MaterialBill value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBill() when $default != null:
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
    TResult Function(_MaterialBill value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBill():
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
    TResult? Function(_MaterialBill value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBill() when $default != null:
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
      DateTime billDate,
      String? category,
      String? siteReference,
      CaptureMode captureMode,
      MaterialBillStatus status,
      Decimal grossAmount,
      Decimal freight,
      Decimal loading,
      Decimal otherCharges,
      Decimal returnTotal,
      Decimal otherAdjustment,
      Decimal rounding,
      Decimal netAmount,
      Decimal postedReturnTotal,
      Decimal netAfterReturns,
      String? notes,
      String? sourceCaptureId,
      DateTime? reviewedAtUtc,
      DateTime? postedAtUtc,
      DateTime? voidedAtUtc,
      String? voidReason,
      List<MaterialBillLine> lines,
      List<MaterialReturn> returns,
      List<FileAttachment> attachments,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialBill() when $default != null:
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
      DateTime billDate,
      String? category,
      String? siteReference,
      CaptureMode captureMode,
      MaterialBillStatus status,
      Decimal grossAmount,
      Decimal freight,
      Decimal loading,
      Decimal otherCharges,
      Decimal returnTotal,
      Decimal otherAdjustment,
      Decimal rounding,
      Decimal netAmount,
      Decimal postedReturnTotal,
      Decimal netAfterReturns,
      String? notes,
      String? sourceCaptureId,
      DateTime? reviewedAtUtc,
      DateTime? postedAtUtc,
      DateTime? voidedAtUtc,
      String? voidReason,
      List<MaterialBillLine> lines,
      List<MaterialReturn> returns,
      List<FileAttachment> attachments,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBill():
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
      DateTime billDate,
      String? category,
      String? siteReference,
      CaptureMode captureMode,
      MaterialBillStatus status,
      Decimal grossAmount,
      Decimal freight,
      Decimal loading,
      Decimal otherCharges,
      Decimal returnTotal,
      Decimal otherAdjustment,
      Decimal rounding,
      Decimal netAmount,
      Decimal postedReturnTotal,
      Decimal netAfterReturns,
      String? notes,
      String? sourceCaptureId,
      DateTime? reviewedAtUtc,
      DateTime? postedAtUtc,
      DateTime? voidedAtUtc,
      String? voidReason,
      List<MaterialBillLine> lines,
      List<MaterialReturn> returns,
      List<FileAttachment> attachments,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialBill() when $default != null:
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

class _MaterialBill implements MaterialBill {
  const _MaterialBill({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.vendorId,
    required this.vendorName,
    required this.billNumber,
    required this.billDate,
    required this.category,
    required this.siteReference,
    required this.captureMode,
    required this.status,
    required this.grossAmount,
    required this.freight,
    required this.loading,
    required this.otherCharges,
    required this.returnTotal,
    required this.otherAdjustment,
    required this.rounding,
    required this.netAmount,
    required this.postedReturnTotal,
    required this.netAfterReturns,
    required this.notes,
    required this.sourceCaptureId,
    required this.reviewedAtUtc,
    required this.postedAtUtc,
    required this.voidedAtUtc,
    required this.voidReason,
    required final List<MaterialBillLine> lines,
    required final List<MaterialReturn> returns,
    required final List<FileAttachment> attachments,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  }) : _lines = lines,
       _returns = returns,
       _attachments = attachments;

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
  final DateTime billDate;
  @override
  final String? category;
  @override
  final String? siteReference;
  @override
  final CaptureMode captureMode;
  @override
  final MaterialBillStatus status;
  @override
  final Decimal grossAmount;
  @override
  final Decimal freight;
  @override
  final Decimal loading;
  @override
  final Decimal otherCharges;
  @override
  final Decimal returnTotal;
  @override
  final Decimal otherAdjustment;
  @override
  final Decimal rounding;
  @override
  final Decimal netAmount;
  @override
  final Decimal postedReturnTotal;
  @override
  final Decimal netAfterReturns;
  @override
  final String? notes;
  @override
  final String? sourceCaptureId;
  @override
  final DateTime? reviewedAtUtc;
  @override
  final DateTime? postedAtUtc;
  @override
  final DateTime? voidedAtUtc;
  @override
  final String? voidReason;
  final List<MaterialBillLine> _lines;
  @override
  List<MaterialBillLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  final List<MaterialReturn> _returns;
  @override
  List<MaterialReturn> get returns {
    if (_returns is EqualUnmodifiableListView) return _returns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_returns);
  }

  final List<FileAttachment> _attachments;
  @override
  List<FileAttachment> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;

  /// Create a copy of MaterialBill
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialBillCopyWith<_MaterialBill> get copyWith =>
      __$MaterialBillCopyWithImpl<_MaterialBill>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialBill &&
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
    return 'MaterialBill(id: $id, projectId: $projectId, projectName: $projectName, vendorId: $vendorId, vendorName: $vendorName, billNumber: $billNumber, billDate: $billDate, category: $category, siteReference: $siteReference, captureMode: $captureMode, status: $status, grossAmount: $grossAmount, freight: $freight, loading: $loading, otherCharges: $otherCharges, returnTotal: $returnTotal, otherAdjustment: $otherAdjustment, rounding: $rounding, netAmount: $netAmount, postedReturnTotal: $postedReturnTotal, netAfterReturns: $netAfterReturns, notes: $notes, sourceCaptureId: $sourceCaptureId, reviewedAtUtc: $reviewedAtUtc, postedAtUtc: $postedAtUtc, voidedAtUtc: $voidedAtUtc, voidReason: $voidReason, lines: $lines, returns: $returns, attachments: $attachments, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$MaterialBillCopyWith<$Res>
    implements $MaterialBillCopyWith<$Res> {
  factory _$MaterialBillCopyWith(
    _MaterialBill value,
    $Res Function(_MaterialBill) _then,
  ) = __$MaterialBillCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String? projectId,
    String? projectName,
    String vendorId,
    String vendorName,
    String billNumber,
    DateTime billDate,
    String? category,
    String? siteReference,
    CaptureMode captureMode,
    MaterialBillStatus status,
    Decimal grossAmount,
    Decimal freight,
    Decimal loading,
    Decimal otherCharges,
    Decimal returnTotal,
    Decimal otherAdjustment,
    Decimal rounding,
    Decimal netAmount,
    Decimal postedReturnTotal,
    Decimal netAfterReturns,
    String? notes,
    String? sourceCaptureId,
    DateTime? reviewedAtUtc,
    DateTime? postedAtUtc,
    DateTime? voidedAtUtc,
    String? voidReason,
    List<MaterialBillLine> lines,
    List<MaterialReturn> returns,
    List<FileAttachment> attachments,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$MaterialBillCopyWithImpl<$Res>
    implements _$MaterialBillCopyWith<$Res> {
  __$MaterialBillCopyWithImpl(this._self, this._then);

  final _MaterialBill _self;
  final $Res Function(_MaterialBill) _then;

  /// Create a copy of MaterialBill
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
      _MaterialBill(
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
                  as CaptureMode,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MaterialBillStatus,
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
                  as List<MaterialBillLine>,
        returns: null == returns
            ? _self._returns
            : returns // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturn>,
        attachments: null == attachments
            ? _self._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<FileAttachment>,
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
