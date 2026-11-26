// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Quotation {
  String get id;
  String get projectId;
  String get projectName;
  String get quotationNumber;
  int get version;
  String get rootQuotationId;
  String? get previousVersionId;
  QuotationKind get kind;
  String get title;
  DateTime get quotationDate;
  DateTime? get validUntil;
  QuotationStatus get status;
  Decimal get constructionLaborSubtotal;
  Decimal get constructionMaterialSubtotal;
  Decimal get designFees;
  Decimal get totalLabor;
  Decimal get totalMaterialsAndDesign;
  Decimal get grandTotal;
  String? get notes;
  DateTime? get submittedAtUtc;
  String? get approvedByUserId;
  DateTime? get approvedAtUtc;
  DateTime? get rejectedAtUtc;
  String? get rejectReason;
  List<QuotationPhase> get phases;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;

  /// Create a copy of Quotation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationCopyWith<Quotation> get copyWith =>
      _$QuotationCopyWithImpl<Quotation>(this as Quotation, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Quotation &&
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
    return 'Quotation(id: $id, projectId: $projectId, projectName: $projectName, quotationNumber: $quotationNumber, version: $version, rootQuotationId: $rootQuotationId, previousVersionId: $previousVersionId, kind: $kind, title: $title, quotationDate: $quotationDate, validUntil: $validUntil, status: $status, constructionLaborSubtotal: $constructionLaborSubtotal, constructionMaterialSubtotal: $constructionMaterialSubtotal, designFees: $designFees, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, grandTotal: $grandTotal, notes: $notes, submittedAtUtc: $submittedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, phases: $phases, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $QuotationCopyWith<$Res> {
  factory $QuotationCopyWith(Quotation value, $Res Function(Quotation) _then) =
      _$QuotationCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String projectId,
    String projectName,
    String quotationNumber,
    int version,
    String rootQuotationId,
    String? previousVersionId,
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    DateTime? validUntil,
    QuotationStatus status,
    Decimal constructionLaborSubtotal,
    Decimal constructionMaterialSubtotal,
    Decimal designFees,
    Decimal totalLabor,
    Decimal totalMaterialsAndDesign,
    Decimal grandTotal,
    String? notes,
    DateTime? submittedAtUtc,
    String? approvedByUserId,
    DateTime? approvedAtUtc,
    DateTime? rejectedAtUtc,
    String? rejectReason,
    List<QuotationPhase> phases,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
  });
}

/// @nodoc
class _$QuotationCopyWithImpl<$Res> implements $QuotationCopyWith<$Res> {
  _$QuotationCopyWithImpl(this._self, this._then);

  final Quotation _self;
  final $Res Function(Quotation) _then;

  /// Create a copy of Quotation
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
                  as List<QuotationPhase>,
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

/// Adds pattern-matching-related methods to [Quotation].
extension QuotationPatterns on Quotation {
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
    TResult Function(_Quotation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Quotation() when $default != null:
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
    TResult Function(_Quotation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Quotation():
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
    TResult? Function(_Quotation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Quotation() when $default != null:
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
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      DateTime? validUntil,
      QuotationStatus status,
      Decimal constructionLaborSubtotal,
      Decimal constructionMaterialSubtotal,
      Decimal designFees,
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal grandTotal,
      String? notes,
      DateTime? submittedAtUtc,
      String? approvedByUserId,
      DateTime? approvedAtUtc,
      DateTime? rejectedAtUtc,
      String? rejectReason,
      List<QuotationPhase> phases,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Quotation() when $default != null:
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
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      DateTime? validUntil,
      QuotationStatus status,
      Decimal constructionLaborSubtotal,
      Decimal constructionMaterialSubtotal,
      Decimal designFees,
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal grandTotal,
      String? notes,
      DateTime? submittedAtUtc,
      String? approvedByUserId,
      DateTime? approvedAtUtc,
      DateTime? rejectedAtUtc,
      String? rejectReason,
      List<QuotationPhase> phases,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Quotation():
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
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      DateTime? validUntil,
      QuotationStatus status,
      Decimal constructionLaborSubtotal,
      Decimal constructionMaterialSubtotal,
      Decimal designFees,
      Decimal totalLabor,
      Decimal totalMaterialsAndDesign,
      Decimal grandTotal,
      String? notes,
      DateTime? submittedAtUtc,
      String? approvedByUserId,
      DateTime? approvedAtUtc,
      DateTime? rejectedAtUtc,
      String? rejectReason,
      List<QuotationPhase> phases,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Quotation() when $default != null:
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

class _Quotation implements Quotation {
  const _Quotation({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.quotationNumber,
    required this.version,
    required this.rootQuotationId,
    required this.previousVersionId,
    required this.kind,
    required this.title,
    required this.quotationDate,
    required this.validUntil,
    required this.status,
    required this.constructionLaborSubtotal,
    required this.constructionMaterialSubtotal,
    required this.designFees,
    required this.totalLabor,
    required this.totalMaterialsAndDesign,
    required this.grandTotal,
    required this.notes,
    required this.submittedAtUtc,
    required this.approvedByUserId,
    required this.approvedAtUtc,
    required this.rejectedAtUtc,
    required this.rejectReason,
    required final List<QuotationPhase> phases,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  }) : _phases = phases;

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
  final QuotationKind kind;
  @override
  final String title;
  @override
  final DateTime quotationDate;
  @override
  final DateTime? validUntil;
  @override
  final QuotationStatus status;
  @override
  final Decimal constructionLaborSubtotal;
  @override
  final Decimal constructionMaterialSubtotal;
  @override
  final Decimal designFees;
  @override
  final Decimal totalLabor;
  @override
  final Decimal totalMaterialsAndDesign;
  @override
  final Decimal grandTotal;
  @override
  final String? notes;
  @override
  final DateTime? submittedAtUtc;
  @override
  final String? approvedByUserId;
  @override
  final DateTime? approvedAtUtc;
  @override
  final DateTime? rejectedAtUtc;
  @override
  final String? rejectReason;
  final List<QuotationPhase> _phases;
  @override
  List<QuotationPhase> get phases {
    if (_phases is EqualUnmodifiableListView) return _phases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_phases);
  }

  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;

  /// Create a copy of Quotation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationCopyWith<_Quotation> get copyWith =>
      __$QuotationCopyWithImpl<_Quotation>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Quotation &&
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
    return 'Quotation(id: $id, projectId: $projectId, projectName: $projectName, quotationNumber: $quotationNumber, version: $version, rootQuotationId: $rootQuotationId, previousVersionId: $previousVersionId, kind: $kind, title: $title, quotationDate: $quotationDate, validUntil: $validUntil, status: $status, constructionLaborSubtotal: $constructionLaborSubtotal, constructionMaterialSubtotal: $constructionMaterialSubtotal, designFees: $designFees, totalLabor: $totalLabor, totalMaterialsAndDesign: $totalMaterialsAndDesign, grandTotal: $grandTotal, notes: $notes, submittedAtUtc: $submittedAtUtc, approvedByUserId: $approvedByUserId, approvedAtUtc: $approvedAtUtc, rejectedAtUtc: $rejectedAtUtc, rejectReason: $rejectReason, phases: $phases, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$QuotationCopyWith<$Res>
    implements $QuotationCopyWith<$Res> {
  factory _$QuotationCopyWith(
    _Quotation value,
    $Res Function(_Quotation) _then,
  ) = __$QuotationCopyWithImpl;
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
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    DateTime? validUntil,
    QuotationStatus status,
    Decimal constructionLaborSubtotal,
    Decimal constructionMaterialSubtotal,
    Decimal designFees,
    Decimal totalLabor,
    Decimal totalMaterialsAndDesign,
    Decimal grandTotal,
    String? notes,
    DateTime? submittedAtUtc,
    String? approvedByUserId,
    DateTime? approvedAtUtc,
    DateTime? rejectedAtUtc,
    String? rejectReason,
    List<QuotationPhase> phases,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
  });
}

/// @nodoc
class __$QuotationCopyWithImpl<$Res> implements _$QuotationCopyWith<$Res> {
  __$QuotationCopyWithImpl(this._self, this._then);

  final _Quotation _self;
  final $Res Function(_Quotation) _then;

  /// Create a copy of Quotation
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
      _Quotation(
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
                  as List<QuotationPhase>,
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
