// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationModel {
  String get id;
  String get projectId;
  String get projectName;
  String get quotationNumber;
  int get version;
  String get rootQuotationId;
  String? get previousVersionId;
  @QuotationKindConverter()
  QuotationKind get kind;
  String get title;
  @DateOnlyConverter()
  DateTime get quotationDate;
  @NullableDateOnlyConverter()
  DateTime? get validUntil;
  @QuotationStatusConverter()
  QuotationStatus get status;
  @DecimalConverter()
  Decimal get constructionLaborSubtotal;
  @DecimalConverter()
  Decimal get constructionMaterialSubtotal;
  @DecimalConverter()
  Decimal get designFees;
  @DecimalConverter()
  Decimal get totalLabor;
  @DecimalConverter()
  Decimal get totalMaterialsAndDesign;
  @DecimalConverter()
  Decimal get grandTotal;
  String? get notes;
  @NullableUtcDateTimeConverter()
  DateTime? get submittedAtUtc;
  String? get approvedByUserId;
  @NullableUtcDateTimeConverter()
  DateTime? get approvedAtUtc;
  @NullableUtcDateTimeConverter()
  DateTime? get rejectedAtUtc;
  String? get rejectReason;
  List<QuotationPhaseModel> get phases;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  @UtcDateTimeConverter()
  DateTime get updatedAtUtc;

  /// Create a copy of QuotationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationModelCopyWith<QuotationModel> get copyWith =>
      _$QuotationModelCopyWithImpl<QuotationModel>(
        this as QuotationModel,
        _$identity,
      );

  /// Serializes this QuotationModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.quotationNumber, quotationNumber) ||
                other.quotationNumber == quotationNumber) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.rootQuotationId, rootQuotationId) ||
                other.rootQuotationId == rootQuotationId) &&
            (identical(other.previousVersionId, previousVersionId) ||
                other.previousVersionId == previousVersionId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(
                  other.constructionLaborSubtotal,
                  constructionLaborSubtotal,
                ) ||
                other.constructionLaborSubtotal == constructionLaborSubtotal) &&
            (identical(
                  other.constructionMaterialSubtotal,
                  constructionMaterialSubtotal,
                ) ||
                other.constructionMaterialSubtotal ==
                    constructionMaterialSubtotal) &&
            (identical(other.designFees, designFees) ||
                other.designFees == designFees) &&
            (identical(other.totalLabor, totalLabor) ||
                other.totalLabor == totalLabor) &&
            (identical(
                  other.totalMaterialsAndDesign,
                  totalMaterialsAndDesign,
                ) ||
                other.totalMaterialsAndDesign == totalMaterialsAndDesign) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.submittedAtUtc, submittedAtUtc) ||
                other.submittedAtUtc == submittedAtUtc) &&
            (identical(other.approvedByUserId, approvedByUserId) ||
                other.approvedByUserId == approvedByUserId) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc) &&
            (identical(other.rejectedAtUtc, rejectedAtUtc) ||
                other.rejectedAtUtc == rejectedAtUtc) &&
            (identical(other.rejectReason, rejectReason) ||
                other.rejectReason == rejectReason) &&
            const DeepCollectionEquality().equals(other.phases, phases) &&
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
    quotationNumber,
    version,
    rootQuotationId,
    previousVersionId,
    kind,
    title,
    quotationDate,
    validUntil,
    status,
    constructionLaborSubtotal,
    constructionMaterialSubtotal,
    designFees,
    totalLabor,
    totalMaterialsAndDesign,
    grandTotal,
    notes,
    submittedAtUtc,
    approvedByUserId,
    approvedAtUtc,
    rejectedAtUtc,
    rejectReason,
    const DeepCollectionEquality().hash(phases),
    createdAtUtc,
    updatedAtUtc,
  ]);

  @override
  String toString() {
    return 'QuotationModel(id: $id, projectId: $projectId, projectName: $projectName, quotationNumber: $quotationNumber, version: $version, rootQuotationId: $rootQuotationId, previousVersionId: $previousVersionId, kind: $kind, title: $title, quotationDate: $quotationDate, validUntil: $validUntil, status: $status, constructionLaborSubtotal: $constructionLaborSubtotal, constructionMaterialSubtotal: $constructionMaterialSubtotal, designFees: $designFees, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, grandTotal: $grandTotal, notes: $notes, submittedAtUtc: $submittedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, phases: $phases, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $QuotationModelCopyWith<$Res> {
  factory $QuotationModelCopyWith(
    QuotationModel value,
    $Res Function(QuotationModel) _then,
  ) = _$QuotationModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String projectId,
    String projectName,
    String quotationNumber,
    int version,
    String rootQuotationId,
    String? previousVersionId,
    @QuotationKindConverter() QuotationKind kind,
    String title,
    @DateOnlyConverter() DateTime quotationDate,
    @NullableDateOnlyConverter() DateTime? validUntil,
    @QuotationStatusConverter() QuotationStatus status,
    @DecimalConverter() Decimal constructionLaborSubtotal,
    @DecimalConverter() Decimal constructionMaterialSubtotal,
    @DecimalConverter() Decimal designFees,
    @DecimalConverter() Decimal totalLabor,
    @DecimalConverter() Decimal totalMaterialsAndDesign,
    @DecimalConverter() Decimal grandTotal,
    String? notes,
    @NullableUtcDateTimeConverter() DateTime? submittedAtUtc,
    String? approvedByUserId,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
    String? rejectReason,
    List<QuotationPhaseModel> phases,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$QuotationModelCopyWithImpl<$Res>
    implements $QuotationModelCopyWith<$Res> {
  _$QuotationModelCopyWithImpl(this._self, this._then);

  final QuotationModel _self;
  final $Res Function(QuotationModel) _then;

  /// Create a copy of QuotationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? projectName = null,
    Object? quotationNumber = null,
    Object? version = null,
    Object? rootQuotationId = null,
    Object? previousVersionId = freezed,
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? validUntil = freezed,
    Object? status = null,
    Object? constructionLaborSubtotal = null,
    Object? constructionMaterialSubtotal = null,
    Object? designFees = null,
    Object? totalLabor = null,
    Object? totalMaterialsAndDesign = null,
    Object? grandTotal = null,
    Object? notes = freezed,
    Object? submittedAtUtc = freezed,
    Object? approvedByUserId = freezed,
    Object? approvedAtUtc = freezed,
    Object? rejectedAtUtc = freezed,
    Object? rejectReason = freezed,
    Object? phases = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationNumber: null == quotationNumber
            ? _self.quotationNumber
            : quotationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        rootQuotationId: null == rootQuotationId
            ? _self.rootQuotationId
            : rootQuotationId // ignore: cast_nullable_to_non_nullable
                  as String,
        previousVersionId: freezed == previousVersionId
            ? _self.previousVersionId
            : previousVersionId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuotationStatus,
        constructionLaborSubtotal: null == constructionLaborSubtotal
            ? _self.constructionLaborSubtotal
            : constructionLaborSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        constructionMaterialSubtotal: null == constructionMaterialSubtotal
            ? _self.constructionMaterialSubtotal
            : constructionMaterialSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        designFees: null == designFees
            ? _self.designFees
            : designFees // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalLabor: null == totalLabor
            ? _self.totalLabor
            : totalLabor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMaterialsAndDesign: null == totalMaterialsAndDesign
            ? _self.totalMaterialsAndDesign
            : totalMaterialsAndDesign // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        submittedAtUtc: freezed == submittedAtUtc
            ? _self.submittedAtUtc
            : submittedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        approvedByUserId: freezed == approvedByUserId
            ? _self.approvedByUserId
            : approvedByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectedAtUtc: freezed == rejectedAtUtc
            ? _self.rejectedAtUtc
            : rejectedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectReason: freezed == rejectReason
            ? _self.rejectReason
            : rejectReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        phases: null == phases
            ? _self.phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseModel>,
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

/// Adds pattern-matching-related methods to [QuotationModel].
extension QuotationModelPatterns on QuotationModel {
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
    TResult Function(_QuotationModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationModel() when $default != null:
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
    TResult Function(_QuotationModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationModel():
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
    TResult? Function(_QuotationModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationModel() when $default != null:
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
      String projectId,
      String projectName,
      String quotationNumber,
      int version,
      String rootQuotationId,
      String? previousVersionId,
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @NullableDateOnlyConverter() DateTime? validUntil,
      @QuotationStatusConverter() QuotationStatus status,
      @DecimalConverter() Decimal constructionLaborSubtotal,
      @DecimalConverter() Decimal constructionMaterialSubtotal,
      @DecimalConverter() Decimal designFees,
      @DecimalConverter() Decimal totalLabor,
      @DecimalConverter() Decimal totalMaterialsAndDesign,
      @DecimalConverter() Decimal grandTotal,
      String? notes,
      @NullableUtcDateTimeConverter() DateTime? submittedAtUtc,
      String? approvedByUserId,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
      String? rejectReason,
      List<QuotationPhaseModel> phases,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationModel() when $default != null:
        return $default(
          _that.id,
          _that.projectId,
          _that.projectName,
          _that.quotationNumber,
          _that.version,
          _that.rootQuotationId,
          _that.previousVersionId,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.validUntil,
          _that.status,
          _that.constructionLaborSubtotal,
          _that.constructionMaterialSubtotal,
          _that.designFees,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.grandTotal,
          _that.notes,
          _that.submittedAtUtc,
          _that.approvedByUserId,
          _that.approvedAtUtc,
          _that.rejectedAtUtc,
          _that.rejectReason,
          _that.phases,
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
      String projectId,
      String projectName,
      String quotationNumber,
      int version,
      String rootQuotationId,
      String? previousVersionId,
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @NullableDateOnlyConverter() DateTime? validUntil,
      @QuotationStatusConverter() QuotationStatus status,
      @DecimalConverter() Decimal constructionLaborSubtotal,
      @DecimalConverter() Decimal constructionMaterialSubtotal,
      @DecimalConverter() Decimal designFees,
      @DecimalConverter() Decimal totalLabor,
      @DecimalConverter() Decimal totalMaterialsAndDesign,
      @DecimalConverter() Decimal grandTotal,
      String? notes,
      @NullableUtcDateTimeConverter() DateTime? submittedAtUtc,
      String? approvedByUserId,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
      String? rejectReason,
      List<QuotationPhaseModel> phases,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationModel():
        return $default(
          _that.id,
          _that.projectId,
          _that.projectName,
          _that.quotationNumber,
          _that.version,
          _that.rootQuotationId,
          _that.previousVersionId,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.validUntil,
          _that.status,
          _that.constructionLaborSubtotal,
          _that.constructionMaterialSubtotal,
          _that.designFees,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.grandTotal,
          _that.notes,
          _that.submittedAtUtc,
          _that.approvedByUserId,
          _that.approvedAtUtc,
          _that.rejectedAtUtc,
          _that.rejectReason,
          _that.phases,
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
      String projectId,
      String projectName,
      String quotationNumber,
      int version,
      String rootQuotationId,
      String? previousVersionId,
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @NullableDateOnlyConverter() DateTime? validUntil,
      @QuotationStatusConverter() QuotationStatus status,
      @DecimalConverter() Decimal constructionLaborSubtotal,
      @DecimalConverter() Decimal constructionMaterialSubtotal,
      @DecimalConverter() Decimal designFees,
      @DecimalConverter() Decimal totalLabor,
      @DecimalConverter() Decimal totalMaterialsAndDesign,
      @DecimalConverter() Decimal grandTotal,
      String? notes,
      @NullableUtcDateTimeConverter() DateTime? submittedAtUtc,
      String? approvedByUserId,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
      @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
      String? rejectReason,
      List<QuotationPhaseModel> phases,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      @UtcDateTimeConverter() DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationModel() when $default != null:
        return $default(
          _that.id,
          _that.projectId,
          _that.projectName,
          _that.quotationNumber,
          _that.version,
          _that.rootQuotationId,
          _that.previousVersionId,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.validUntil,
          _that.status,
          _that.constructionLaborSubtotal,
          _that.constructionMaterialSubtotal,
          _that.designFees,
          _that.totalLabor,
          _that.totalMaterialsAndDesign,
          _that.grandTotal,
          _that.notes,
          _that.submittedAtUtc,
          _that.approvedByUserId,
          _that.approvedAtUtc,
          _that.rejectedAtUtc,
          _that.rejectReason,
          _that.phases,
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
class _QuotationModel extends QuotationModel {
  const _QuotationModel({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.quotationNumber,
    required this.version,
    required this.rootQuotationId,
    required this.previousVersionId,
    @QuotationKindConverter() required this.kind,
    required this.title,
    @DateOnlyConverter() required this.quotationDate,
    @NullableDateOnlyConverter() required this.validUntil,
    @QuotationStatusConverter() required this.status,
    @DecimalConverter() required this.constructionLaborSubtotal,
    @DecimalConverter() required this.constructionMaterialSubtotal,
    @DecimalConverter() required this.designFees,
    @DecimalConverter() required this.totalLabor,
    @DecimalConverter() required this.totalMaterialsAndDesign,
    @DecimalConverter() required this.grandTotal,
    required this.notes,
    @NullableUtcDateTimeConverter() required this.submittedAtUtc,
    required this.approvedByUserId,
    @NullableUtcDateTimeConverter() required this.approvedAtUtc,
    @NullableUtcDateTimeConverter() required this.rejectedAtUtc,
    required this.rejectReason,
    required final List<QuotationPhaseModel> phases,
    @UtcDateTimeConverter() required this.createdAtUtc,
    @UtcDateTimeConverter() required this.updatedAtUtc,
  }) : _phases = phases,
       super._();
  factory _QuotationModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationModelFromJson(json);

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String projectName;
  @override
  final String quotationNumber;
  @override
  final int version;
  @override
  final String rootQuotationId;
  @override
  final String? previousVersionId;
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
  @QuotationStatusConverter()
  final QuotationStatus status;
  @override
  @DecimalConverter()
  final Decimal constructionLaborSubtotal;
  @override
  @DecimalConverter()
  final Decimal constructionMaterialSubtotal;
  @override
  @DecimalConverter()
  final Decimal designFees;
  @override
  @DecimalConverter()
  final Decimal totalLabor;
  @override
  @DecimalConverter()
  final Decimal totalMaterialsAndDesign;
  @override
  @DecimalConverter()
  final Decimal grandTotal;
  @override
  final String? notes;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? submittedAtUtc;
  @override
  final String? approvedByUserId;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? approvedAtUtc;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? rejectedAtUtc;
  @override
  final String? rejectReason;
  final List<QuotationPhaseModel> _phases;
  @override
  List<QuotationPhaseModel> get phases {
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_phases);
  }

  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  @UtcDateTimeConverter()
  final DateTime updatedAtUtc;

  /// Create a copy of QuotationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationModelCopyWith<_QuotationModel> get copyWith =>
      __$QuotationModelCopyWithImpl<_QuotationModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.quotationNumber, quotationNumber) ||
                other.quotationNumber == quotationNumber) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.rootQuotationId, rootQuotationId) ||
                other.rootQuotationId == rootQuotationId) &&
            (identical(other.previousVersionId, previousVersionId) ||
                other.previousVersionId == previousVersionId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(
                  other.constructionLaborSubtotal,
                  constructionLaborSubtotal,
                ) ||
                other.constructionLaborSubtotal == constructionLaborSubtotal) &&
            (identical(
                  other.constructionMaterialSubtotal,
                  constructionMaterialSubtotal,
                ) ||
                other.constructionMaterialSubtotal ==
                    constructionMaterialSubtotal) &&
            (identical(other.designFees, designFees) ||
                other.designFees == designFees) &&
            (identical(other.totalLabor, totalLabor) ||
                other.totalLabor == totalLabor) &&
            (identical(
                  other.totalMaterialsAndDesign,
                  totalMaterialsAndDesign,
                ) ||
                other.totalMaterialsAndDesign == totalMaterialsAndDesign) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.submittedAtUtc, submittedAtUtc) ||
                other.submittedAtUtc == submittedAtUtc) &&
            (identical(other.approvedByUserId, approvedByUserId) ||
                other.approvedByUserId == approvedByUserId) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc) &&
            (identical(other.rejectedAtUtc, rejectedAtUtc) ||
                other.rejectedAtUtc == rejectedAtUtc) &&
            (identical(other.rejectReason, rejectReason) ||
                other.rejectReason == rejectReason) &&
            const DeepCollectionEquality().equals(other._phases, _phases) &&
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
    quotationNumber,
    version,
    rootQuotationId,
    previousVersionId,
    kind,
    title,
    quotationDate,
    validUntil,
    status,
    constructionLaborSubtotal,
    constructionMaterialSubtotal,
    designFees,
    totalLabor,
    totalMaterialsAndDesign,
    grandTotal,
    notes,
    submittedAtUtc,
    approvedByUserId,
    approvedAtUtc,
    rejectedAtUtc,
    rejectReason,
    const DeepCollectionEquality().hash(_phases),
    createdAtUtc,
    updatedAtUtc,
  ]);

  @override
  String toString() {
    return 'QuotationModel(id: $id, projectId: $projectId, projectName: $projectName, quotationNumber: $quotationNumber, version: $version, rootQuotationId: $rootQuotationId, previousVersionId: $previousVersionId, kind: $kind, title: $title, quotationDate: $quotationDate, validUntil: $validUntil, status: $status, constructionLaborSubtotal: $constructionLaborSubtotal, constructionMaterialSubtotal: $constructionMaterialSubtotal, designFees: $designFees, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, grandTotal: $grandTotal, notes: $notes, submittedAtUtc: $submittedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, phases: $phases, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$QuotationModelCopyWith<$Res>
    implements $QuotationModelCopyWith<$Res> {
  factory _$QuotationModelCopyWith(
    _QuotationModel value,
    $Res Function(_QuotationModel) _then,
  ) = __$QuotationModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String projectId,
    String projectName,
    String quotationNumber,
    int version,
    String rootQuotationId,
    String? previousVersionId,
    @QuotationKindConverter() QuotationKind kind,
    String title,
    @DateOnlyConverter() DateTime quotationDate,
    @NullableDateOnlyConverter() DateTime? validUntil,
    @QuotationStatusConverter() QuotationStatus status,
    @DecimalConverter() Decimal constructionLaborSubtotal,
    @DecimalConverter() Decimal constructionMaterialSubtotal,
    @DecimalConverter() Decimal designFees,
    @DecimalConverter() Decimal totalLabor,
    @DecimalConverter() Decimal totalMaterialsAndDesign,
    @DecimalConverter() Decimal grandTotal,
    String? notes,
    @NullableUtcDateTimeConverter() DateTime? submittedAtUtc,
    String? approvedByUserId,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    @NullableUtcDateTimeConverter() DateTime? rejectedAtUtc,
    String? rejectReason,
    List<QuotationPhaseModel> phases,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    @UtcDateTimeConverter() DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$QuotationModelCopyWithImpl<$Res>
    implements _$QuotationModelCopyWith<$Res> {
  __$QuotationModelCopyWithImpl(this._self, this._then);

  final _QuotationModel _self;
  final $Res Function(_QuotationModel) _then;

  /// Create a copy of QuotationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? projectName = null,
    Object? quotationNumber = null,
    Object? version = null,
    Object? rootQuotationId = null,
    Object? previousVersionId = freezed,
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? validUntil = freezed,
    Object? status = null,
    Object? constructionLaborSubtotal = null,
    Object? constructionMaterialSubtotal = null,
    Object? designFees = null,
    Object? totalLabor = null,
    Object? totalMaterialsAndDesign = null,
    Object? grandTotal = null,
    Object? notes = freezed,
    Object? submittedAtUtc = freezed,
    Object? approvedByUserId = freezed,
    Object? approvedAtUtc = freezed,
    Object? rejectedAtUtc = freezed,
    Object? rejectReason = freezed,
    Object? phases = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
  }) {
    return _then(
      _QuotationModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationNumber: null == quotationNumber
            ? _self.quotationNumber
            : quotationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        rootQuotationId: null == rootQuotationId
            ? _self.rootQuotationId
            : rootQuotationId // ignore: cast_nullable_to_non_nullable
                  as String,
        previousVersionId: freezed == previousVersionId
            ? _self.previousVersionId
            : previousVersionId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuotationStatus,
        constructionLaborSubtotal: null == constructionLaborSubtotal
            ? _self.constructionLaborSubtotal
            : constructionLaborSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        constructionMaterialSubtotal: null == constructionMaterialSubtotal
            ? _self.constructionMaterialSubtotal
            : constructionMaterialSubtotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        designFees: null == designFees
            ? _self.designFees
            : designFees // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalLabor: null == totalLabor
            ? _self.totalLabor
            : totalLabor // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMaterialsAndDesign: null == totalMaterialsAndDesign
            ? _self.totalMaterialsAndDesign
            : totalMaterialsAndDesign // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        submittedAtUtc: freezed == submittedAtUtc
            ? _self.submittedAtUtc
            : submittedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        approvedByUserId: freezed == approvedByUserId
            ? _self.approvedByUserId
            : approvedByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectedAtUtc: freezed == rejectedAtUtc
            ? _self.rejectedAtUtc
            : rejectedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rejectReason: freezed == rejectReason
            ? _self.rejectReason
            : rejectReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        phases: null == phases
            ? _self._phases
            : phases // ignore: cast_nullable_to_non_nullable
                  as List<QuotationPhaseModel>,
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
