// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settlement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Settlement {
  String get projectId;
  String get projectName;
  String get clientName;
  int get version;
  SettlementStatus get status;
  DateTime get settlementDate;
  Decimal get approvedQuotations;
  Decimal get approvedVariations;
  Decimal get contractValue;
  Decimal get clientAdvances;
  Decimal get materialCostNet;
  Decimal get laborAllocated;
  Decimal get siteExpenses;
  Decimal get vehicleCosts;
  Decimal get totalProjectCost;
  Decimal get priorSettlements;
  Decimal get netAmount;
  SettlementDirection get direction;
  Decimal get projectMargin;
  String get rule;
  List<SettlementQuotation> get quotations;
  String? get id;
  String? get settlementNumber;
  String? get notes;
  String? get certificateAttachmentId;
  String? get certificateUrl;
  String? get finalizedByUserId;
  DateTime? get finalizedAtUtc;
  DateTime? get createdAtUtc;

  /// Create a copy of Settlement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettlementCopyWith<Settlement> get copyWith =>
      _$SettlementCopyWithImpl<Settlement>(this as Settlement, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Settlement &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.settlementDate, settlementDate) ||
                other.settlementDate == settlementDate) &&
            (identical(other.approvedQuotations, approvedQuotations) ||
                other.approvedQuotations == approvedQuotations) &&
            (identical(other.approvedVariations, approvedVariations) ||
                other.approvedVariations == approvedVariations) &&
            (identical(other.contractValue, contractValue) ||
                other.contractValue == contractValue) &&
            (identical(other.clientAdvances, clientAdvances) ||
                other.clientAdvances == clientAdvances) &&
            (identical(other.materialCostNet, materialCostNet) ||
                other.materialCostNet == materialCostNet) &&
            (identical(other.laborAllocated, laborAllocated) ||
                other.laborAllocated == laborAllocated) &&
            (identical(other.siteExpenses, siteExpenses) ||
                other.siteExpenses == siteExpenses) &&
            (identical(other.vehicleCosts, vehicleCosts) ||
                other.vehicleCosts == vehicleCosts) &&
            (identical(other.totalProjectCost, totalProjectCost) ||
                other.totalProjectCost == totalProjectCost) &&
            (identical(other.priorSettlements, priorSettlements) ||
                other.priorSettlements == priorSettlements) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.projectMargin, projectMargin) ||
                other.projectMargin == projectMargin) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            const DeepCollectionEquality().equals(
              other.quotations,
              quotations,
            ) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.settlementNumber, settlementNumber) ||
                other.settlementNumber == settlementNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(
                  other.certificateAttachmentId,
                  certificateAttachmentId,
                ) ||
                other.certificateAttachmentId == certificateAttachmentId) &&
            (identical(other.certificateUrl, certificateUrl) ||
                other.certificateUrl == certificateUrl) &&
            (identical(other.finalizedByUserId, finalizedByUserId) ||
                other.finalizedByUserId == finalizedByUserId) &&
            (identical(other.finalizedAtUtc, finalizedAtUtc) ||
                other.finalizedAtUtc == finalizedAtUtc) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    projectId,
    projectName,
    clientName,
    version,
    status,
    settlementDate,
    approvedQuotations,
    approvedVariations,
    contractValue,
    clientAdvances,
    materialCostNet,
    laborAllocated,
    siteExpenses,
    vehicleCosts,
    totalProjectCost,
    priorSettlements,
    netAmount,
    direction,
    projectMargin,
    rule,
    const DeepCollectionEquality().hash(quotations),
    id,
    settlementNumber,
    notes,
    certificateAttachmentId,
    certificateUrl,
    finalizedByUserId,
    finalizedAtUtc,
    createdAtUtc,
  ]);

  @override
  String toString() {
    return 'Settlement(projectId: $projectId, projectName: $projectName, clientName: $clientName, version: $version, status: $status, settlementDate: $settlementDate, approvedQuotations: $approvedQuotations, approvedVariations: $approvedVariations, contractValue: $contractValue, clientAdvances: $clientAdvances, materialCostNet: $materialCostNet, laborAllocated: $laborAllocated, siteExpenses: $siteExpenses, vehicleCosts: $vehicleCosts, totalProjectCost: $totalProjectCost, priorSettlements: $priorSettlements, netAmount: $netAmount, direction: $direction, projectMargin: $projectMargin, rule: $rule, quotations: $quotations, id: $id, settlementNumber: $settlementNumber, notes: $notes, certificateAttachmentId: $certificateAttachmentId, certificateUrl: $certificateUrl, finalizedByUserId: $finalizedByUserId, finalizedAtUtc: $finalizedAtUtc, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $SettlementCopyWith<$Res> {
  factory $SettlementCopyWith(
    Settlement value,
    $Res Function(Settlement) _then,
  ) = _$SettlementCopyWithImpl;
  @useResult
  $Res call({
    String projectId,
    String projectName,
    String clientName,
    int version,
    SettlementStatus status,
    DateTime settlementDate,
    Decimal approvedQuotations,
    Decimal approvedVariations,
    Decimal contractValue,
    Decimal clientAdvances,
    Decimal materialCostNet,
    Decimal laborAllocated,
    Decimal siteExpenses,
    Decimal vehicleCosts,
    Decimal totalProjectCost,
    Decimal priorSettlements,
    Decimal netAmount,
    SettlementDirection direction,
    Decimal projectMargin,
    String rule,
    List<SettlementQuotation> quotations,
    String? id,
    String? settlementNumber,
    String? notes,
    String? certificateAttachmentId,
    String? certificateUrl,
    String? finalizedByUserId,
    DateTime? finalizedAtUtc,
    DateTime? createdAtUtc,
  });
}

/// @nodoc
class _$SettlementCopyWithImpl<$Res> implements $SettlementCopyWith<$Res> {
  _$SettlementCopyWithImpl(this._self, this._then);

  final Settlement _self;
  final $Res Function(Settlement) _then;

  /// Create a copy of Settlement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectId = null,
    Object? projectName = null,
    Object? clientName = null,
    Object? version = null,
    Object? status = null,
    Object? settlementDate = null,
    Object? approvedQuotations = null,
    Object? approvedVariations = null,
    Object? contractValue = null,
    Object? clientAdvances = null,
    Object? materialCostNet = null,
    Object? laborAllocated = null,
    Object? siteExpenses = null,
    Object? vehicleCosts = null,
    Object? totalProjectCost = null,
    Object? priorSettlements = null,
    Object? netAmount = null,
    Object? direction = null,
    Object? projectMargin = null,
    Object? rule = null,
    Object? quotations = null,
    Object? id = freezed,
    Object? settlementNumber = freezed,
    Object? notes = freezed,
    Object? certificateAttachmentId = freezed,
    Object? certificateUrl = freezed,
    Object? finalizedByUserId = freezed,
    Object? finalizedAtUtc = freezed,
    Object? createdAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SettlementStatus,
        settlementDate: null == settlementDate
            ? _self.settlementDate
            : settlementDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        approvedQuotations: null == approvedQuotations
            ? _self.approvedQuotations
            : approvedQuotations // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedVariations: null == approvedVariations
            ? _self.approvedVariations
            : approvedVariations // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        contractValue: null == contractValue
            ? _self.contractValue
            : contractValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        clientAdvances: null == clientAdvances
            ? _self.clientAdvances
            : clientAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialCostNet: null == materialCostNet
            ? _self.materialCostNet
            : materialCostNet // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        laborAllocated: null == laborAllocated
            ? _self.laborAllocated
            : laborAllocated // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        siteExpenses: null == siteExpenses
            ? _self.siteExpenses
            : siteExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vehicleCosts: null == vehicleCosts
            ? _self.vehicleCosts
            : vehicleCosts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalProjectCost: null == totalProjectCost
            ? _self.totalProjectCost
            : totalProjectCost // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        priorSettlements: null == priorSettlements
            ? _self.priorSettlements
            : priorSettlements // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as SettlementDirection,
        projectMargin: null == projectMargin
            ? _self.projectMargin
            : projectMargin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rule: null == rule
            ? _self.rule
            : rule // ignore: cast_nullable_to_non_nullable
                  as String,
        quotations: null == quotations
            ? _self.quotations
            : quotations // ignore: cast_nullable_to_non_nullable
                  as List<SettlementQuotation>,
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        settlementNumber: freezed == settlementNumber
            ? _self.settlementNumber
            : settlementNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        certificateAttachmentId: freezed == certificateAttachmentId
            ? _self.certificateAttachmentId
            : certificateAttachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        certificateUrl: freezed == certificateUrl
            ? _self.certificateUrl
            : certificateUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalizedByUserId: freezed == finalizedByUserId
            ? _self.finalizedByUserId
            : finalizedByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalizedAtUtc: freezed == finalizedAtUtc
            ? _self.finalizedAtUtc
            : finalizedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAtUtc: freezed == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Settlement].
extension SettlementPatterns on Settlement {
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
    TResult Function(_Settlement value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Settlement() when $default != null:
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
    TResult Function(_Settlement value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settlement():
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
    TResult? Function(_Settlement value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settlement() when $default != null:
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
      String projectId,
      String projectName,
      String clientName,
      int version,
      SettlementStatus status,
      DateTime settlementDate,
      Decimal approvedQuotations,
      Decimal approvedVariations,
      Decimal contractValue,
      Decimal clientAdvances,
      Decimal materialCostNet,
      Decimal laborAllocated,
      Decimal siteExpenses,
      Decimal vehicleCosts,
      Decimal totalProjectCost,
      Decimal priorSettlements,
      Decimal netAmount,
      SettlementDirection direction,
      Decimal projectMargin,
      String rule,
      List<SettlementQuotation> quotations,
      String? id,
      String? settlementNumber,
      String? notes,
      String? certificateAttachmentId,
      String? certificateUrl,
      String? finalizedByUserId,
      DateTime? finalizedAtUtc,
      DateTime? createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Settlement() when $default != null:
        return $default(
          _that.projectId,
          _that.projectName,
          _that.clientName,
          _that.version,
          _that.status,
          _that.settlementDate,
          _that.approvedQuotations,
          _that.approvedVariations,
          _that.contractValue,
          _that.clientAdvances,
          _that.materialCostNet,
          _that.laborAllocated,
          _that.siteExpenses,
          _that.vehicleCosts,
          _that.totalProjectCost,
          _that.priorSettlements,
          _that.netAmount,
          _that.direction,
          _that.projectMargin,
          _that.rule,
          _that.quotations,
          _that.id,
          _that.settlementNumber,
          _that.notes,
          _that.certificateAttachmentId,
          _that.certificateUrl,
          _that.finalizedByUserId,
          _that.finalizedAtUtc,
          _that.createdAtUtc,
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
      String projectId,
      String projectName,
      String clientName,
      int version,
      SettlementStatus status,
      DateTime settlementDate,
      Decimal approvedQuotations,
      Decimal approvedVariations,
      Decimal contractValue,
      Decimal clientAdvances,
      Decimal materialCostNet,
      Decimal laborAllocated,
      Decimal siteExpenses,
      Decimal vehicleCosts,
      Decimal totalProjectCost,
      Decimal priorSettlements,
      Decimal netAmount,
      SettlementDirection direction,
      Decimal projectMargin,
      String rule,
      List<SettlementQuotation> quotations,
      String? id,
      String? settlementNumber,
      String? notes,
      String? certificateAttachmentId,
      String? certificateUrl,
      String? finalizedByUserId,
      DateTime? finalizedAtUtc,
      DateTime? createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settlement():
        return $default(
          _that.projectId,
          _that.projectName,
          _that.clientName,
          _that.version,
          _that.status,
          _that.settlementDate,
          _that.approvedQuotations,
          _that.approvedVariations,
          _that.contractValue,
          _that.clientAdvances,
          _that.materialCostNet,
          _that.laborAllocated,
          _that.siteExpenses,
          _that.vehicleCosts,
          _that.totalProjectCost,
          _that.priorSettlements,
          _that.netAmount,
          _that.direction,
          _that.projectMargin,
          _that.rule,
          _that.quotations,
          _that.id,
          _that.settlementNumber,
          _that.notes,
          _that.certificateAttachmentId,
          _that.certificateUrl,
          _that.finalizedByUserId,
          _that.finalizedAtUtc,
          _that.createdAtUtc,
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
      String projectId,
      String projectName,
      String clientName,
      int version,
      SettlementStatus status,
      DateTime settlementDate,
      Decimal approvedQuotations,
      Decimal approvedVariations,
      Decimal contractValue,
      Decimal clientAdvances,
      Decimal materialCostNet,
      Decimal laborAllocated,
      Decimal siteExpenses,
      Decimal vehicleCosts,
      Decimal totalProjectCost,
      Decimal priorSettlements,
      Decimal netAmount,
      SettlementDirection direction,
      Decimal projectMargin,
      String rule,
      List<SettlementQuotation> quotations,
      String? id,
      String? settlementNumber,
      String? notes,
      String? certificateAttachmentId,
      String? certificateUrl,
      String? finalizedByUserId,
      DateTime? finalizedAtUtc,
      DateTime? createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settlement() when $default != null:
        return $default(
          _that.projectId,
          _that.projectName,
          _that.clientName,
          _that.version,
          _that.status,
          _that.settlementDate,
          _that.approvedQuotations,
          _that.approvedVariations,
          _that.contractValue,
          _that.clientAdvances,
          _that.materialCostNet,
          _that.laborAllocated,
          _that.siteExpenses,
          _that.vehicleCosts,
          _that.totalProjectCost,
          _that.priorSettlements,
          _that.netAmount,
          _that.direction,
          _that.projectMargin,
          _that.rule,
          _that.quotations,
          _that.id,
          _that.settlementNumber,
          _that.notes,
          _that.certificateAttachmentId,
          _that.certificateUrl,
          _that.finalizedByUserId,
          _that.finalizedAtUtc,
          _that.createdAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Settlement extends Settlement {
  const _Settlement({
    required this.projectId,
    required this.projectName,
    required this.clientName,
    required this.version,
    required this.status,
    required this.settlementDate,
    required this.approvedQuotations,
    required this.approvedVariations,
    required this.contractValue,
    required this.clientAdvances,
    required this.materialCostNet,
    required this.laborAllocated,
    required this.siteExpenses,
    required this.vehicleCosts,
    required this.totalProjectCost,
    required this.priorSettlements,
    required this.netAmount,
    required this.direction,
    required this.projectMargin,
    required this.rule,
    required final List<SettlementQuotation> quotations,
    this.id,
    this.settlementNumber,
    this.notes,
    this.certificateAttachmentId,
    this.certificateUrl,
    this.finalizedByUserId,
    this.finalizedAtUtc,
    this.createdAtUtc,
  }) : _quotations = quotations,
       super._();

  @override
  final String projectId;
  @override
  final String projectName;
  @override
  final String clientName;
  @override
  final int version;
  @override
  final SettlementStatus status;
  @override
  final DateTime settlementDate;
  @override
  final Decimal approvedQuotations;
  @override
  final Decimal approvedVariations;
  @override
  final Decimal contractValue;
  @override
  final Decimal clientAdvances;
  @override
  final Decimal materialCostNet;
  @override
  final Decimal laborAllocated;
  @override
  final Decimal siteExpenses;
  @override
  final Decimal vehicleCosts;
  @override
  final Decimal totalProjectCost;
  @override
  final Decimal priorSettlements;
  @override
  final Decimal netAmount;
  @override
  final SettlementDirection direction;
  @override
  final Decimal projectMargin;
  @override
  final String rule;
  final List<SettlementQuotation> _quotations;
  @override
  List<SettlementQuotation> get quotations {
    if (_quotations is EqualUnmodifiableListView) return _quotations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quotations);
  }

  @override
  final String? id;
  @override
  final String? settlementNumber;
  @override
  final String? notes;
  @override
  final String? certificateAttachmentId;
  @override
  final String? certificateUrl;
  @override
  final String? finalizedByUserId;
  @override
  final DateTime? finalizedAtUtc;
  @override
  final DateTime? createdAtUtc;

  /// Create a copy of Settlement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettlementCopyWith<_Settlement> get copyWith =>
      __$SettlementCopyWithImpl<_Settlement>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Settlement &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.settlementDate, settlementDate) ||
                other.settlementDate == settlementDate) &&
            (identical(other.approvedQuotations, approvedQuotations) ||
                other.approvedQuotations == approvedQuotations) &&
            (identical(other.approvedVariations, approvedVariations) ||
                other.approvedVariations == approvedVariations) &&
            (identical(other.contractValue, contractValue) ||
                other.contractValue == contractValue) &&
            (identical(other.clientAdvances, clientAdvances) ||
                other.clientAdvances == clientAdvances) &&
            (identical(other.materialCostNet, materialCostNet) ||
                other.materialCostNet == materialCostNet) &&
            (identical(other.laborAllocated, laborAllocated) ||
                other.laborAllocated == laborAllocated) &&
            (identical(other.siteExpenses, siteExpenses) ||
                other.siteExpenses == siteExpenses) &&
            (identical(other.vehicleCosts, vehicleCosts) ||
                other.vehicleCosts == vehicleCosts) &&
            (identical(other.totalProjectCost, totalProjectCost) ||
                other.totalProjectCost == totalProjectCost) &&
            (identical(other.priorSettlements, priorSettlements) ||
                other.priorSettlements == priorSettlements) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.projectMargin, projectMargin) ||
                other.projectMargin == projectMargin) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            const DeepCollectionEquality().equals(
              other._quotations,
              _quotations,
            ) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.settlementNumber, settlementNumber) ||
                other.settlementNumber == settlementNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(
                  other.certificateAttachmentId,
                  certificateAttachmentId,
                ) ||
                other.certificateAttachmentId == certificateAttachmentId) &&
            (identical(other.certificateUrl, certificateUrl) ||
                other.certificateUrl == certificateUrl) &&
            (identical(other.finalizedByUserId, finalizedByUserId) ||
                other.finalizedByUserId == finalizedByUserId) &&
            (identical(other.finalizedAtUtc, finalizedAtUtc) ||
                other.finalizedAtUtc == finalizedAtUtc) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    projectId,
    projectName,
    clientName,
    version,
    status,
    settlementDate,
    approvedQuotations,
    approvedVariations,
    contractValue,
    clientAdvances,
    materialCostNet,
    laborAllocated,
    siteExpenses,
    vehicleCosts,
    totalProjectCost,
    priorSettlements,
    netAmount,
    direction,
    projectMargin,
    rule,
    const DeepCollectionEquality().hash(_quotations),
    id,
    settlementNumber,
    notes,
    certificateAttachmentId,
    certificateUrl,
    finalizedByUserId,
    finalizedAtUtc,
    createdAtUtc,
  ]);

  @override
  String toString() {
    return 'Settlement(projectId: $projectId, projectName: $projectName, clientName: $clientName, version: $version, status: $status, settlementDate: $settlementDate, approvedQuotations: $approvedQuotations, approvedVariations: $approvedVariations, contractValue: $contractValue, clientAdvances: $clientAdvances, materialCostNet: $materialCostNet, laborAllocated: $laborAllocated, siteExpenses: $siteExpenses, vehicleCosts: $vehicleCosts, totalProjectCost: $totalProjectCost, priorSettlements: $priorSettlements, netAmount: $netAmount, direction: $direction, projectMargin: $projectMargin, rule: $rule, quotations: $quotations, id: $id, settlementNumber: $settlementNumber, notes: $notes, certificateAttachmentId: $certificateAttachmentId, certificateUrl: $certificateUrl, finalizedByUserId: $finalizedByUserId, finalizedAtUtc: $finalizedAtUtc, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$SettlementCopyWith<$Res>
    implements $SettlementCopyWith<$Res> {
  factory _$SettlementCopyWith(
    _Settlement value,
    $Res Function(_Settlement) _then,
  ) = __$SettlementCopyWithImpl;
  @override
  @useResult
  $Res call({
    String projectId,
    String projectName,
    String clientName,
    int version,
    SettlementStatus status,
    DateTime settlementDate,
    Decimal approvedQuotations,
    Decimal approvedVariations,
    Decimal contractValue,
    Decimal clientAdvances,
    Decimal materialCostNet,
    Decimal laborAllocated,
    Decimal siteExpenses,
    Decimal vehicleCosts,
    Decimal totalProjectCost,
    Decimal priorSettlements,
    Decimal netAmount,
    SettlementDirection direction,
    Decimal projectMargin,
    String rule,
    List<SettlementQuotation> quotations,
    String? id,
    String? settlementNumber,
    String? notes,
    String? certificateAttachmentId,
    String? certificateUrl,
    String? finalizedByUserId,
    DateTime? finalizedAtUtc,
    DateTime? createdAtUtc,
  });
}

/// @nodoc
class __$SettlementCopyWithImpl<$Res> implements _$SettlementCopyWith<$Res> {
  __$SettlementCopyWithImpl(this._self, this._then);

  final _Settlement _self;
  final $Res Function(_Settlement) _then;

  /// Create a copy of Settlement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? projectId = null,
    Object? projectName = null,
    Object? clientName = null,
    Object? version = null,
    Object? status = null,
    Object? settlementDate = null,
    Object? approvedQuotations = null,
    Object? approvedVariations = null,
    Object? contractValue = null,
    Object? clientAdvances = null,
    Object? materialCostNet = null,
    Object? laborAllocated = null,
    Object? siteExpenses = null,
    Object? vehicleCosts = null,
    Object? totalProjectCost = null,
    Object? priorSettlements = null,
    Object? netAmount = null,
    Object? direction = null,
    Object? projectMargin = null,
    Object? rule = null,
    Object? quotations = null,
    Object? id = freezed,
    Object? settlementNumber = freezed,
    Object? notes = freezed,
    Object? certificateAttachmentId = freezed,
    Object? certificateUrl = freezed,
    Object? finalizedByUserId = freezed,
    Object? finalizedAtUtc = freezed,
    Object? createdAtUtc = freezed,
  }) {
    return _then(
      _Settlement(
        projectId: null == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _self.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SettlementStatus,
        settlementDate: null == settlementDate
            ? _self.settlementDate
            : settlementDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        approvedQuotations: null == approvedQuotations
            ? _self.approvedQuotations
            : approvedQuotations // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedVariations: null == approvedVariations
            ? _self.approvedVariations
            : approvedVariations // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        contractValue: null == contractValue
            ? _self.contractValue
            : contractValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        clientAdvances: null == clientAdvances
            ? _self.clientAdvances
            : clientAdvances // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialCostNet: null == materialCostNet
            ? _self.materialCostNet
            : materialCostNet // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        laborAllocated: null == laborAllocated
            ? _self.laborAllocated
            : laborAllocated // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        siteExpenses: null == siteExpenses
            ? _self.siteExpenses
            : siteExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vehicleCosts: null == vehicleCosts
            ? _self.vehicleCosts
            : vehicleCosts // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalProjectCost: null == totalProjectCost
            ? _self.totalProjectCost
            : totalProjectCost // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        priorSettlements: null == priorSettlements
            ? _self.priorSettlements
            : priorSettlements // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        netAmount: null == netAmount
            ? _self.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        direction: null == direction
            ? _self.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as SettlementDirection,
        projectMargin: null == projectMargin
            ? _self.projectMargin
            : projectMargin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rule: null == rule
            ? _self.rule
            : rule // ignore: cast_nullable_to_non_nullable
                  as String,
        quotations: null == quotations
            ? _self._quotations
            : quotations // ignore: cast_nullable_to_non_nullable
                  as List<SettlementQuotation>,
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        settlementNumber: freezed == settlementNumber
            ? _self.settlementNumber
            : settlementNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        certificateAttachmentId: freezed == certificateAttachmentId
            ? _self.certificateAttachmentId
            : certificateAttachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        certificateUrl: freezed == certificateUrl
            ? _self.certificateUrl
            : certificateUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalizedByUserId: freezed == finalizedByUserId
            ? _self.finalizedByUserId
            : finalizedByUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalizedAtUtc: freezed == finalizedAtUtc
            ? _self.finalizedAtUtc
            : finalizedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAtUtc: freezed == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$SettlementQuotation {
  String get id;
  String get quotationNumber;
  int get version;
  QuotationKind get kind;
  String get title;
  DateTime get quotationDate;
  QuotationStatus get status;
  Decimal get grandTotal;
  DateTime? get approvedAtUtc;

  /// Create a copy of SettlementQuotation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettlementQuotationCopyWith<SettlementQuotation> get copyWith =>
      _$SettlementQuotationCopyWithImpl<SettlementQuotation>(
        this as SettlementQuotation,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettlementQuotation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quotationNumber, quotationNumber) ||
                other.quotationNumber == quotationNumber) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    quotationNumber,
    version,
    kind,
    title,
    quotationDate,
    status,
    grandTotal,
    approvedAtUtc,
  );

  @override
  String toString() {
    return 'SettlementQuotation(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $SettlementQuotationCopyWith<$Res> {
  factory $SettlementQuotationCopyWith(
    SettlementQuotation value,
    $Res Function(SettlementQuotation) _then,
  ) = _$SettlementQuotationCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String quotationNumber,
    int version,
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    QuotationStatus status,
    Decimal grandTotal,
    DateTime? approvedAtUtc,
  });
}

/// @nodoc
class _$SettlementQuotationCopyWithImpl<$Res>
    implements $SettlementQuotationCopyWith<$Res> {
  _$SettlementQuotationCopyWithImpl(this._self, this._then);

  final SettlementQuotation _self;
  final $Res Function(SettlementQuotation) _then;

  /// Create a copy of SettlementQuotation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quotationNumber = null,
    Object? version = null,
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? status = null,
    Object? grandTotal = null,
    Object? approvedAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationNumber: null == quotationNumber
            ? _self.quotationNumber
            : quotationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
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
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuotationStatus,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SettlementQuotation].
extension SettlementQuotationPatterns on SettlementQuotation {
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
    TResult Function(_SettlementQuotation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettlementQuotation() when $default != null:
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
    TResult Function(_SettlementQuotation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettlementQuotation():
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
    TResult? Function(_SettlementQuotation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettlementQuotation() when $default != null:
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
      String quotationNumber,
      int version,
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      QuotationStatus status,
      Decimal grandTotal,
      DateTime? approvedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettlementQuotation() when $default != null:
        return $default(
          _that.id,
          _that.quotationNumber,
          _that.version,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.status,
          _that.grandTotal,
          _that.approvedAtUtc,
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
      String quotationNumber,
      int version,
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      QuotationStatus status,
      Decimal grandTotal,
      DateTime? approvedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettlementQuotation():
        return $default(
          _that.id,
          _that.quotationNumber,
          _that.version,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.status,
          _that.grandTotal,
          _that.approvedAtUtc,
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
      String quotationNumber,
      int version,
      QuotationKind kind,
      String title,
      DateTime quotationDate,
      QuotationStatus status,
      Decimal grandTotal,
      DateTime? approvedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettlementQuotation() when $default != null:
        return $default(
          _that.id,
          _that.quotationNumber,
          _that.version,
          _that.kind,
          _that.title,
          _that.quotationDate,
          _that.status,
          _that.grandTotal,
          _that.approvedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SettlementQuotation implements SettlementQuotation {
  const _SettlementQuotation({
    required this.id,
    required this.quotationNumber,
    required this.version,
    required this.kind,
    required this.title,
    required this.quotationDate,
    required this.status,
    required this.grandTotal,
    this.approvedAtUtc,
  });

  @override
  final String id;
  @override
  final String quotationNumber;
  @override
  final int version;
  @override
  final QuotationKind kind;
  @override
  final String title;
  @override
  final DateTime quotationDate;
  @override
  final QuotationStatus status;
  @override
  final Decimal grandTotal;
  @override
  final DateTime? approvedAtUtc;

  /// Create a copy of SettlementQuotation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettlementQuotationCopyWith<_SettlementQuotation> get copyWith =>
      __$SettlementQuotationCopyWithImpl<_SettlementQuotation>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SettlementQuotation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quotationNumber, quotationNumber) ||
                other.quotationNumber == quotationNumber) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.quotationDate, quotationDate) ||
                other.quotationDate == quotationDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.approvedAtUtc, approvedAtUtc) ||
                other.approvedAtUtc == approvedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    quotationNumber,
    version,
    kind,
    title,
    quotationDate,
    status,
    grandTotal,
    approvedAtUtc,
  );

  @override
  String toString() {
    return 'SettlementQuotation(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$SettlementQuotationCopyWith<$Res>
    implements $SettlementQuotationCopyWith<$Res> {
  factory _$SettlementQuotationCopyWith(
    _SettlementQuotation value,
    $Res Function(_SettlementQuotation) _then,
  ) = __$SettlementQuotationCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String quotationNumber,
    int version,
    QuotationKind kind,
    String title,
    DateTime quotationDate,
    QuotationStatus status,
    Decimal grandTotal,
    DateTime? approvedAtUtc,
  });
}

/// @nodoc
class __$SettlementQuotationCopyWithImpl<$Res>
    implements _$SettlementQuotationCopyWith<$Res> {
  __$SettlementQuotationCopyWithImpl(this._self, this._then);

  final _SettlementQuotation _self;
  final $Res Function(_SettlementQuotation) _then;

  /// Create a copy of SettlementQuotation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? quotationNumber = null,
    Object? version = null,
    Object? kind = null,
    Object? title = null,
    Object? quotationDate = null,
    Object? status = null,
    Object? grandTotal = null,
    Object? approvedAtUtc = freezed,
  }) {
    return _then(
      _SettlementQuotation(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        quotationNumber: null == quotationNumber
            ? _self.quotationNumber
            : quotationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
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
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuotationStatus,
        grandTotal: null == grandTotal
            ? _self.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        approvedAtUtc: freezed == approvedAtUtc
            ? _self.approvedAtUtc
            : approvedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$CreateSettlementDraft {
  DateTime? get settlementDate;
  String? get notes;

  /// Create a copy of CreateSettlementDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateSettlementDraftCopyWith<CreateSettlementDraft> get copyWith =>
      _$CreateSettlementDraftCopyWithImpl<CreateSettlementDraft>(
        this as CreateSettlementDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateSettlementDraft &&
            (identical(other.settlementDate, settlementDate) ||
                other.settlementDate == settlementDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, settlementDate, notes);

  @override
  String toString() {
    return 'CreateSettlementDraft(settlementDate: $settlementDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $CreateSettlementDraftCopyWith<$Res> {
  factory $CreateSettlementDraftCopyWith(
    CreateSettlementDraft value,
    $Res Function(CreateSettlementDraft) _then,
  ) = _$CreateSettlementDraftCopyWithImpl;
  @useResult
  $Res call({DateTime? settlementDate, String? notes});
}

/// @nodoc
class _$CreateSettlementDraftCopyWithImpl<$Res>
    implements $CreateSettlementDraftCopyWith<$Res> {
  _$CreateSettlementDraftCopyWithImpl(this._self, this._then);

  final CreateSettlementDraft _self;
  final $Res Function(CreateSettlementDraft) _then;

  /// Create a copy of CreateSettlementDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? settlementDate = freezed, Object? notes = freezed}) {
    return _then(
      _self.copyWith(
        settlementDate: freezed == settlementDate
            ? _self.settlementDate
            : settlementDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CreateSettlementDraft].
extension CreateSettlementDraftPatterns on CreateSettlementDraft {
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
    TResult Function(_CreateSettlementDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateSettlementDraft() when $default != null:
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
    TResult Function(_CreateSettlementDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSettlementDraft():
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
    TResult? Function(_CreateSettlementDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSettlementDraft() when $default != null:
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
    TResult Function(DateTime? settlementDate, String? notes)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateSettlementDraft() when $default != null:
        return $default(_that.settlementDate, _that.notes);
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
    TResult Function(DateTime? settlementDate, String? notes) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSettlementDraft():
        return $default(_that.settlementDate, _that.notes);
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
    TResult? Function(DateTime? settlementDate, String? notes)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSettlementDraft() when $default != null:
        return $default(_that.settlementDate, _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateSettlementDraft implements CreateSettlementDraft {
  const _CreateSettlementDraft({this.settlementDate, this.notes});

  @override
  final DateTime? settlementDate;
  @override
  final String? notes;

  /// Create a copy of CreateSettlementDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateSettlementDraftCopyWith<_CreateSettlementDraft> get copyWith =>
      __$CreateSettlementDraftCopyWithImpl<_CreateSettlementDraft>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateSettlementDraft &&
            (identical(other.settlementDate, settlementDate) ||
                other.settlementDate == settlementDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, settlementDate, notes);

  @override
  String toString() {
    return 'CreateSettlementDraft(settlementDate: $settlementDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$CreateSettlementDraftCopyWith<$Res>
    implements $CreateSettlementDraftCopyWith<$Res> {
  factory _$CreateSettlementDraftCopyWith(
    _CreateSettlementDraft value,
    $Res Function(_CreateSettlementDraft) _then,
  ) = __$CreateSettlementDraftCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime? settlementDate, String? notes});
}

/// @nodoc
class __$CreateSettlementDraftCopyWithImpl<$Res>
    implements _$CreateSettlementDraftCopyWith<$Res> {
  __$CreateSettlementDraftCopyWithImpl(this._self, this._then);

  final _CreateSettlementDraft _self;
  final $Res Function(_CreateSettlementDraft) _then;

  /// Create a copy of CreateSettlementDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? settlementDate = freezed, Object? notes = freezed}) {
    return _then(
      _CreateSettlementDraft(
        settlementDate: freezed == settlementDate
            ? _self.settlementDate
            : settlementDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
