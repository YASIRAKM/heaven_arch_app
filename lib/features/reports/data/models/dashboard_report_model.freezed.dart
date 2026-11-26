// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardReportModel {
  ReportMetaModel get meta;
  int get activeProjects;
  int get closedProjects;
  @DecimalConverter()
  Decimal get approvedQuotationValue;
  @DecimalConverter()
  Decimal get clientAdvancesReceived;
  @DecimalConverter()
  Decimal get materialCostNet;
  @DecimalConverter()
  Decimal get laborPaid;
  @DecimalConverter()
  Decimal get siteExpenses;
  @DecimalConverter()
  Decimal get overheadExpenses;
  @DecimalConverter()
  Decimal get assetPurchases;
  @DecimalConverter()
  Decimal get vehicleIncome;
  @DecimalConverter()
  Decimal get vehicleExpenses;
  @DecimalConverter()
  Decimal get cashInflows;
  @DecimalConverter()
  Decimal get cashOutflows;
  @DecimalConverter()
  Decimal get cashClosingBalance;
  @DecimalConverter()
  Decimal get vendorPayablesOutstanding;
  @DecimalConverter()
  Decimal get payrollPending;
  int get capturesAwaitingReview;
  int get billsAwaitingPosting;
  @DecimalConverter()
  Decimal get profitLoss;
  List<ReportActivityModel> get recentActivity;

  /// Create a copy of DashboardReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardReportModelCopyWith<DashboardReportModel> get copyWith =>
      _$DashboardReportModelCopyWithImpl<DashboardReportModel>(
        this as DashboardReportModel,
        _$identity,
      );

  /// Serializes this DashboardReportModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.activeProjects, activeProjects) ||
                other.activeProjects == activeProjects) &&
            (identical(other.closedProjects, closedProjects) ||
                other.closedProjects == closedProjects) &&
            (identical(other.approvedQuotationValue, approvedQuotationValue) ||
                other.approvedQuotationValue == approvedQuotationValue) &&
            (identical(other.clientAdvancesReceived, clientAdvancesReceived) ||
                other.clientAdvancesReceived == clientAdvancesReceived) &&
            (identical(other.materialCostNet, materialCostNet) ||
                other.materialCostNet == materialCostNet) &&
            (identical(other.laborPaid, laborPaid) ||
                other.laborPaid == laborPaid) &&
            (identical(other.siteExpenses, siteExpenses) ||
                other.siteExpenses == siteExpenses) &&
            (identical(other.overheadExpenses, overheadExpenses) ||
                other.overheadExpenses == overheadExpenses) &&
            (identical(other.assetPurchases, assetPurchases) ||
                other.assetPurchases == assetPurchases) &&
            (identical(other.vehicleIncome, vehicleIncome) ||
                other.vehicleIncome == vehicleIncome) &&
            (identical(other.vehicleExpenses, vehicleExpenses) ||
                other.vehicleExpenses == vehicleExpenses) &&
            (identical(other.cashInflows, cashInflows) ||
                other.cashInflows == cashInflows) &&
            (identical(other.cashOutflows, cashOutflows) ||
                other.cashOutflows == cashOutflows) &&
            (identical(other.cashClosingBalance, cashClosingBalance) ||
                other.cashClosingBalance == cashClosingBalance) &&
            (identical(
                  other.vendorPayablesOutstanding,
                  vendorPayablesOutstanding,
                ) ||
                other.vendorPayablesOutstanding == vendorPayablesOutstanding) &&
            (identical(other.payrollPending, payrollPending) ||
                other.payrollPending == payrollPending) &&
            (identical(other.capturesAwaitingReview, capturesAwaitingReview) ||
                other.capturesAwaitingReview == capturesAwaitingReview) &&
            (identical(other.billsAwaitingPosting, billsAwaitingPosting) ||
                other.billsAwaitingPosting == billsAwaitingPosting) &&
            (identical(other.profitLoss, profitLoss) ||
                other.profitLoss == profitLoss) &&
            const DeepCollectionEquality().equals(
              other.recentActivity,
              recentActivity,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    meta,
    activeProjects,
    closedProjects,
    approvedQuotationValue,
    clientAdvancesReceived,
    materialCostNet,
    laborPaid,
    siteExpenses,
    overheadExpenses,
    assetPurchases,
    vehicleIncome,
    vehicleExpenses,
    cashInflows,
    cashOutflows,
    cashClosingBalance,
    vendorPayablesOutstanding,
    payrollPending,
    capturesAwaitingReview,
    billsAwaitingPosting,
    profitLoss,
    const DeepCollectionEquality().hash(recentActivity),
  ]);

  @override
  String toString() {
    return 'DashboardReportModel(meta: $meta, activeProjects: $activeProjects, closedProjects: $closedProjects, approvedQuotationValue: $approvedQuotationValue, clientAdvancesReceived: $clientAdvancesReceived, materialCostNet: $materialCostNet, laborPaid: $laborPaid, siteExpenses: $siteExpenses, overheadExpenses: $overheadExpenses, assetPurchases: $assetPurchases, vehicleIncome: $vehicleIncome, vehicleExpenses: $vehicleExpenses, cashInflows: $cashInflows, cashOutflows: $cashOutflows, cashClosingBalance: $cashClosingBalance, vendorPayablesOutstanding: $vendorPayablesOutstanding, payrollPending: $payrollPending, capturesAwaitingReview: $capturesAwaitingReview, billsAwaitingPosting: $billsAwaitingPosting, profitLoss: $profitLoss, recentActivity: $recentActivity)';
  }
}

/// @nodoc
abstract mixin class $DashboardReportModelCopyWith<$Res> {
  factory $DashboardReportModelCopyWith(
    DashboardReportModel value,
    $Res Function(DashboardReportModel) _then,
  ) = _$DashboardReportModelCopyWithImpl;
  @useResult
  $Res call({
    ReportMetaModel meta,
    int activeProjects,
    int closedProjects,
    @DecimalConverter() Decimal approvedQuotationValue,
    @DecimalConverter() Decimal clientAdvancesReceived,
    @DecimalConverter() Decimal materialCostNet,
    @DecimalConverter() Decimal laborPaid,
    @DecimalConverter() Decimal siteExpenses,
    @DecimalConverter() Decimal overheadExpenses,
    @DecimalConverter() Decimal assetPurchases,
    @DecimalConverter() Decimal vehicleIncome,
    @DecimalConverter() Decimal vehicleExpenses,
    @DecimalConverter() Decimal cashInflows,
    @DecimalConverter() Decimal cashOutflows,
    @DecimalConverter() Decimal cashClosingBalance,
    @DecimalConverter() Decimal vendorPayablesOutstanding,
    @DecimalConverter() Decimal payrollPending,
    int capturesAwaitingReview,
    int billsAwaitingPosting,
    @DecimalConverter() Decimal profitLoss,
    List<ReportActivityModel> recentActivity,
  });

  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$DashboardReportModelCopyWithImpl<$Res>
    implements $DashboardReportModelCopyWith<$Res> {
  _$DashboardReportModelCopyWithImpl(this._self, this._then);

  final DashboardReportModel _self;
  final $Res Function(DashboardReportModel) _then;

  /// Create a copy of DashboardReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? activeProjects = null,
    Object? closedProjects = null,
    Object? approvedQuotationValue = null,
    Object? clientAdvancesReceived = null,
    Object? materialCostNet = null,
    Object? laborPaid = null,
    Object? siteExpenses = null,
    Object? overheadExpenses = null,
    Object? assetPurchases = null,
    Object? vehicleIncome = null,
    Object? vehicleExpenses = null,
    Object? cashInflows = null,
    Object? cashOutflows = null,
    Object? cashClosingBalance = null,
    Object? vendorPayablesOutstanding = null,
    Object? payrollPending = null,
    Object? capturesAwaitingReview = null,
    Object? billsAwaitingPosting = null,
    Object? profitLoss = null,
    Object? recentActivity = null,
  }) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        activeProjects: null == activeProjects
            ? _self.activeProjects
            : activeProjects // ignore: cast_nullable_to_non_nullable
                  as int,
        closedProjects: null == closedProjects
            ? _self.closedProjects
            : closedProjects // ignore: cast_nullable_to_non_nullable
                  as int,
        approvedQuotationValue: null == approvedQuotationValue
            ? _self.approvedQuotationValue
            : approvedQuotationValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        clientAdvancesReceived: null == clientAdvancesReceived
            ? _self.clientAdvancesReceived
            : clientAdvancesReceived // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialCostNet: null == materialCostNet
            ? _self.materialCostNet
            : materialCostNet // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        laborPaid: null == laborPaid
            ? _self.laborPaid
            : laborPaid // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        siteExpenses: null == siteExpenses
            ? _self.siteExpenses
            : siteExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overheadExpenses: null == overheadExpenses
            ? _self.overheadExpenses
            : overheadExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        assetPurchases: null == assetPurchases
            ? _self.assetPurchases
            : assetPurchases // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vehicleIncome: null == vehicleIncome
            ? _self.vehicleIncome
            : vehicleIncome // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vehicleExpenses: null == vehicleExpenses
            ? _self.vehicleExpenses
            : vehicleExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashInflows: null == cashInflows
            ? _self.cashInflows
            : cashInflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashOutflows: null == cashOutflows
            ? _self.cashOutflows
            : cashOutflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashClosingBalance: null == cashClosingBalance
            ? _self.cashClosingBalance
            : cashClosingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vendorPayablesOutstanding: null == vendorPayablesOutstanding
            ? _self.vendorPayablesOutstanding
            : vendorPayablesOutstanding // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        payrollPending: null == payrollPending
            ? _self.payrollPending
            : payrollPending // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        capturesAwaitingReview: null == capturesAwaitingReview
            ? _self.capturesAwaitingReview
            : capturesAwaitingReview // ignore: cast_nullable_to_non_nullable
                  as int,
        billsAwaitingPosting: null == billsAwaitingPosting
            ? _self.billsAwaitingPosting
            : billsAwaitingPosting // ignore: cast_nullable_to_non_nullable
                  as int,
        profitLoss: null == profitLoss
            ? _self.profitLoss
            : profitLoss // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        recentActivity: null == recentActivity
            ? _self.recentActivity
            : recentActivity // ignore: cast_nullable_to_non_nullable
                  as List<ReportActivityModel>,
      ),
    );
  }

  /// Create a copy of DashboardReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [DashboardReportModel].
extension DashboardReportModelPatterns on DashboardReportModel {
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
    TResult Function(_DashboardReportModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardReportModel() when $default != null:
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
    TResult Function(_DashboardReportModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReportModel():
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
    TResult? Function(_DashboardReportModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReportModel() when $default != null:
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
      ReportMetaModel meta,
      int activeProjects,
      int closedProjects,
      @DecimalConverter() Decimal approvedQuotationValue,
      @DecimalConverter() Decimal clientAdvancesReceived,
      @DecimalConverter() Decimal materialCostNet,
      @DecimalConverter() Decimal laborPaid,
      @DecimalConverter() Decimal siteExpenses,
      @DecimalConverter() Decimal overheadExpenses,
      @DecimalConverter() Decimal assetPurchases,
      @DecimalConverter() Decimal vehicleIncome,
      @DecimalConverter() Decimal vehicleExpenses,
      @DecimalConverter() Decimal cashInflows,
      @DecimalConverter() Decimal cashOutflows,
      @DecimalConverter() Decimal cashClosingBalance,
      @DecimalConverter() Decimal vendorPayablesOutstanding,
      @DecimalConverter() Decimal payrollPending,
      int capturesAwaitingReview,
      int billsAwaitingPosting,
      @DecimalConverter() Decimal profitLoss,
      List<ReportActivityModel> recentActivity,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardReportModel() when $default != null:
        return $default(
          _that.meta,
          _that.activeProjects,
          _that.closedProjects,
          _that.approvedQuotationValue,
          _that.clientAdvancesReceived,
          _that.materialCostNet,
          _that.laborPaid,
          _that.siteExpenses,
          _that.overheadExpenses,
          _that.assetPurchases,
          _that.vehicleIncome,
          _that.vehicleExpenses,
          _that.cashInflows,
          _that.cashOutflows,
          _that.cashClosingBalance,
          _that.vendorPayablesOutstanding,
          _that.payrollPending,
          _that.capturesAwaitingReview,
          _that.billsAwaitingPosting,
          _that.profitLoss,
          _that.recentActivity,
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
      ReportMetaModel meta,
      int activeProjects,
      int closedProjects,
      @DecimalConverter() Decimal approvedQuotationValue,
      @DecimalConverter() Decimal clientAdvancesReceived,
      @DecimalConverter() Decimal materialCostNet,
      @DecimalConverter() Decimal laborPaid,
      @DecimalConverter() Decimal siteExpenses,
      @DecimalConverter() Decimal overheadExpenses,
      @DecimalConverter() Decimal assetPurchases,
      @DecimalConverter() Decimal vehicleIncome,
      @DecimalConverter() Decimal vehicleExpenses,
      @DecimalConverter() Decimal cashInflows,
      @DecimalConverter() Decimal cashOutflows,
      @DecimalConverter() Decimal cashClosingBalance,
      @DecimalConverter() Decimal vendorPayablesOutstanding,
      @DecimalConverter() Decimal payrollPending,
      int capturesAwaitingReview,
      int billsAwaitingPosting,
      @DecimalConverter() Decimal profitLoss,
      List<ReportActivityModel> recentActivity,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReportModel():
        return $default(
          _that.meta,
          _that.activeProjects,
          _that.closedProjects,
          _that.approvedQuotationValue,
          _that.clientAdvancesReceived,
          _that.materialCostNet,
          _that.laborPaid,
          _that.siteExpenses,
          _that.overheadExpenses,
          _that.assetPurchases,
          _that.vehicleIncome,
          _that.vehicleExpenses,
          _that.cashInflows,
          _that.cashOutflows,
          _that.cashClosingBalance,
          _that.vendorPayablesOutstanding,
          _that.payrollPending,
          _that.capturesAwaitingReview,
          _that.billsAwaitingPosting,
          _that.profitLoss,
          _that.recentActivity,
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
      ReportMetaModel meta,
      int activeProjects,
      int closedProjects,
      @DecimalConverter() Decimal approvedQuotationValue,
      @DecimalConverter() Decimal clientAdvancesReceived,
      @DecimalConverter() Decimal materialCostNet,
      @DecimalConverter() Decimal laborPaid,
      @DecimalConverter() Decimal siteExpenses,
      @DecimalConverter() Decimal overheadExpenses,
      @DecimalConverter() Decimal assetPurchases,
      @DecimalConverter() Decimal vehicleIncome,
      @DecimalConverter() Decimal vehicleExpenses,
      @DecimalConverter() Decimal cashInflows,
      @DecimalConverter() Decimal cashOutflows,
      @DecimalConverter() Decimal cashClosingBalance,
      @DecimalConverter() Decimal vendorPayablesOutstanding,
      @DecimalConverter() Decimal payrollPending,
      int capturesAwaitingReview,
      int billsAwaitingPosting,
      @DecimalConverter() Decimal profitLoss,
      List<ReportActivityModel> recentActivity,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReportModel() when $default != null:
        return $default(
          _that.meta,
          _that.activeProjects,
          _that.closedProjects,
          _that.approvedQuotationValue,
          _that.clientAdvancesReceived,
          _that.materialCostNet,
          _that.laborPaid,
          _that.siteExpenses,
          _that.overheadExpenses,
          _that.assetPurchases,
          _that.vehicleIncome,
          _that.vehicleExpenses,
          _that.cashInflows,
          _that.cashOutflows,
          _that.cashClosingBalance,
          _that.vendorPayablesOutstanding,
          _that.payrollPending,
          _that.capturesAwaitingReview,
          _that.billsAwaitingPosting,
          _that.profitLoss,
          _that.recentActivity,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DashboardReportModel extends DashboardReportModel {
  const _DashboardReportModel({
    required this.meta,
    required this.activeProjects,
    required this.closedProjects,
    @DecimalConverter() required this.approvedQuotationValue,
    @DecimalConverter() required this.clientAdvancesReceived,
    @DecimalConverter() required this.materialCostNet,
    @DecimalConverter() required this.laborPaid,
    @DecimalConverter() required this.siteExpenses,
    @DecimalConverter() required this.overheadExpenses,
    @DecimalConverter() required this.assetPurchases,
    @DecimalConverter() required this.vehicleIncome,
    @DecimalConverter() required this.vehicleExpenses,
    @DecimalConverter() required this.cashInflows,
    @DecimalConverter() required this.cashOutflows,
    @DecimalConverter() required this.cashClosingBalance,
    @DecimalConverter() required this.vendorPayablesOutstanding,
    @DecimalConverter() required this.payrollPending,
    required this.capturesAwaitingReview,
    required this.billsAwaitingPosting,
    @DecimalConverter() required this.profitLoss,
    required final List<ReportActivityModel> recentActivity,
  }) : _recentActivity = recentActivity,
       super._();
  factory _DashboardReportModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardReportModelFromJson(json);

  @override
  final ReportMetaModel meta;
  @override
  final int activeProjects;
  @override
  final int closedProjects;
  @override
  @DecimalConverter()
  final Decimal approvedQuotationValue;
  @override
  @DecimalConverter()
  final Decimal clientAdvancesReceived;
  @override
  @DecimalConverter()
  final Decimal materialCostNet;
  @override
  @DecimalConverter()
  final Decimal laborPaid;
  @override
  @DecimalConverter()
  final Decimal siteExpenses;
  @override
  @DecimalConverter()
  final Decimal overheadExpenses;
  @override
  @DecimalConverter()
  final Decimal assetPurchases;
  @override
  @DecimalConverter()
  final Decimal vehicleIncome;
  @override
  @DecimalConverter()
  final Decimal vehicleExpenses;
  @override
  @DecimalConverter()
  final Decimal cashInflows;
  @override
  @DecimalConverter()
  final Decimal cashOutflows;
  @override
  @DecimalConverter()
  final Decimal cashClosingBalance;
  @override
  @DecimalConverter()
  final Decimal vendorPayablesOutstanding;
  @override
  @DecimalConverter()
  final Decimal payrollPending;
  @override
  final int capturesAwaitingReview;
  @override
  final int billsAwaitingPosting;
  @override
  @DecimalConverter()
  final Decimal profitLoss;
  final List<ReportActivityModel> _recentActivity;
  @override
  List<ReportActivityModel> get recentActivity {
    if (_recentActivity is EqualUnmodifiableListView) return _recentActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentActivity);
  }

  /// Create a copy of DashboardReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DashboardReportModelCopyWith<_DashboardReportModel> get copyWith =>
      __$DashboardReportModelCopyWithImpl<_DashboardReportModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$DashboardReportModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DashboardReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.activeProjects, activeProjects) ||
                other.activeProjects == activeProjects) &&
            (identical(other.closedProjects, closedProjects) ||
                other.closedProjects == closedProjects) &&
            (identical(other.approvedQuotationValue, approvedQuotationValue) ||
                other.approvedQuotationValue == approvedQuotationValue) &&
            (identical(other.clientAdvancesReceived, clientAdvancesReceived) ||
                other.clientAdvancesReceived == clientAdvancesReceived) &&
            (identical(other.materialCostNet, materialCostNet) ||
                other.materialCostNet == materialCostNet) &&
            (identical(other.laborPaid, laborPaid) ||
                other.laborPaid == laborPaid) &&
            (identical(other.siteExpenses, siteExpenses) ||
                other.siteExpenses == siteExpenses) &&
            (identical(other.overheadExpenses, overheadExpenses) ||
                other.overheadExpenses == overheadExpenses) &&
            (identical(other.assetPurchases, assetPurchases) ||
                other.assetPurchases == assetPurchases) &&
            (identical(other.vehicleIncome, vehicleIncome) ||
                other.vehicleIncome == vehicleIncome) &&
            (identical(other.vehicleExpenses, vehicleExpenses) ||
                other.vehicleExpenses == vehicleExpenses) &&
            (identical(other.cashInflows, cashInflows) ||
                other.cashInflows == cashInflows) &&
            (identical(other.cashOutflows, cashOutflows) ||
                other.cashOutflows == cashOutflows) &&
            (identical(other.cashClosingBalance, cashClosingBalance) ||
                other.cashClosingBalance == cashClosingBalance) &&
            (identical(
                  other.vendorPayablesOutstanding,
                  vendorPayablesOutstanding,
                ) ||
                other.vendorPayablesOutstanding == vendorPayablesOutstanding) &&
            (identical(other.payrollPending, payrollPending) ||
                other.payrollPending == payrollPending) &&
            (identical(other.capturesAwaitingReview, capturesAwaitingReview) ||
                other.capturesAwaitingReview == capturesAwaitingReview) &&
            (identical(other.billsAwaitingPosting, billsAwaitingPosting) ||
                other.billsAwaitingPosting == billsAwaitingPosting) &&
            (identical(other.profitLoss, profitLoss) ||
                other.profitLoss == profitLoss) &&
            const DeepCollectionEquality().equals(
              other._recentActivity,
              _recentActivity,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    meta,
    activeProjects,
    closedProjects,
    approvedQuotationValue,
    clientAdvancesReceived,
    materialCostNet,
    laborPaid,
    siteExpenses,
    overheadExpenses,
    assetPurchases,
    vehicleIncome,
    vehicleExpenses,
    cashInflows,
    cashOutflows,
    cashClosingBalance,
    vendorPayablesOutstanding,
    payrollPending,
    capturesAwaitingReview,
    billsAwaitingPosting,
    profitLoss,
    const DeepCollectionEquality().hash(_recentActivity),
  ]);

  @override
  String toString() {
    return 'DashboardReportModel(meta: $meta, activeProjects: $activeProjects, closedProjects: $closedProjects, approvedQuotationValue: $approvedQuotationValue, clientAdvancesReceived: $clientAdvancesReceived, materialCostNet: $materialCostNet, laborPaid: $laborPaid, siteExpenses: $siteExpenses, overheadExpenses: $overheadExpenses, assetPurchases: $assetPurchases, vehicleIncome: $vehicleIncome, vehicleExpenses: $vehicleExpenses, cashInflows: $cashInflows, cashOutflows: $cashOutflows, cashClosingBalance: $cashClosingBalance, vendorPayablesOutstanding: $vendorPayablesOutstanding, payrollPending: $payrollPending, capturesAwaitingReview: $capturesAwaitingReview, billsAwaitingPosting: $billsAwaitingPosting, profitLoss: $profitLoss, recentActivity: $recentActivity)';
  }
}

/// @nodoc
abstract mixin class _$DashboardReportModelCopyWith<$Res>
    implements $DashboardReportModelCopyWith<$Res> {
  factory _$DashboardReportModelCopyWith(
    _DashboardReportModel value,
    $Res Function(_DashboardReportModel) _then,
  ) = __$DashboardReportModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMetaModel meta,
    int activeProjects,
    int closedProjects,
    @DecimalConverter() Decimal approvedQuotationValue,
    @DecimalConverter() Decimal clientAdvancesReceived,
    @DecimalConverter() Decimal materialCostNet,
    @DecimalConverter() Decimal laborPaid,
    @DecimalConverter() Decimal siteExpenses,
    @DecimalConverter() Decimal overheadExpenses,
    @DecimalConverter() Decimal assetPurchases,
    @DecimalConverter() Decimal vehicleIncome,
    @DecimalConverter() Decimal vehicleExpenses,
    @DecimalConverter() Decimal cashInflows,
    @DecimalConverter() Decimal cashOutflows,
    @DecimalConverter() Decimal cashClosingBalance,
    @DecimalConverter() Decimal vendorPayablesOutstanding,
    @DecimalConverter() Decimal payrollPending,
    int capturesAwaitingReview,
    int billsAwaitingPosting,
    @DecimalConverter() Decimal profitLoss,
    List<ReportActivityModel> recentActivity,
  });

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$DashboardReportModelCopyWithImpl<$Res>
    implements _$DashboardReportModelCopyWith<$Res> {
  __$DashboardReportModelCopyWithImpl(this._self, this._then);

  final _DashboardReportModel _self;
  final $Res Function(_DashboardReportModel) _then;

  /// Create a copy of DashboardReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
    Object? activeProjects = null,
    Object? closedProjects = null,
    Object? approvedQuotationValue = null,
    Object? clientAdvancesReceived = null,
    Object? materialCostNet = null,
    Object? laborPaid = null,
    Object? siteExpenses = null,
    Object? overheadExpenses = null,
    Object? assetPurchases = null,
    Object? vehicleIncome = null,
    Object? vehicleExpenses = null,
    Object? cashInflows = null,
    Object? cashOutflows = null,
    Object? cashClosingBalance = null,
    Object? vendorPayablesOutstanding = null,
    Object? payrollPending = null,
    Object? capturesAwaitingReview = null,
    Object? billsAwaitingPosting = null,
    Object? profitLoss = null,
    Object? recentActivity = null,
  }) {
    return _then(
      _DashboardReportModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        activeProjects: null == activeProjects
            ? _self.activeProjects
            : activeProjects // ignore: cast_nullable_to_non_nullable
                  as int,
        closedProjects: null == closedProjects
            ? _self.closedProjects
            : closedProjects // ignore: cast_nullable_to_non_nullable
                  as int,
        approvedQuotationValue: null == approvedQuotationValue
            ? _self.approvedQuotationValue
            : approvedQuotationValue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        clientAdvancesReceived: null == clientAdvancesReceived
            ? _self.clientAdvancesReceived
            : clientAdvancesReceived // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        materialCostNet: null == materialCostNet
            ? _self.materialCostNet
            : materialCostNet // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        laborPaid: null == laborPaid
            ? _self.laborPaid
            : laborPaid // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        siteExpenses: null == siteExpenses
            ? _self.siteExpenses
            : siteExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        overheadExpenses: null == overheadExpenses
            ? _self.overheadExpenses
            : overheadExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        assetPurchases: null == assetPurchases
            ? _self.assetPurchases
            : assetPurchases // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vehicleIncome: null == vehicleIncome
            ? _self.vehicleIncome
            : vehicleIncome // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vehicleExpenses: null == vehicleExpenses
            ? _self.vehicleExpenses
            : vehicleExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashInflows: null == cashInflows
            ? _self.cashInflows
            : cashInflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashOutflows: null == cashOutflows
            ? _self.cashOutflows
            : cashOutflows // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        cashClosingBalance: null == cashClosingBalance
            ? _self.cashClosingBalance
            : cashClosingBalance // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        vendorPayablesOutstanding: null == vendorPayablesOutstanding
            ? _self.vendorPayablesOutstanding
            : vendorPayablesOutstanding // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        payrollPending: null == payrollPending
            ? _self.payrollPending
            : payrollPending // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        capturesAwaitingReview: null == capturesAwaitingReview
            ? _self.capturesAwaitingReview
            : capturesAwaitingReview // ignore: cast_nullable_to_non_nullable
                  as int,
        billsAwaitingPosting: null == billsAwaitingPosting
            ? _self.billsAwaitingPosting
            : billsAwaitingPosting // ignore: cast_nullable_to_non_nullable
                  as int,
        profitLoss: null == profitLoss
            ? _self.profitLoss
            : profitLoss // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        recentActivity: null == recentActivity
            ? _self._recentActivity
            : recentActivity // ignore: cast_nullable_to_non_nullable
                  as List<ReportActivityModel>,
      ),
    );
  }

  /// Create a copy of DashboardReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$ReportActivityModel {
  @UtcDateTimeConverter()
  DateTime get atUtc;
  String get action;
  String get entityType;
  String get entityId;
  String? get actorUserId;
  String? get reason;

  /// Create a copy of ReportActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportActivityModelCopyWith<ReportActivityModel> get copyWith =>
      _$ReportActivityModelCopyWithImpl<ReportActivityModel>(
        this as ReportActivityModel,
        _$identity,
      );

  /// Serializes this ReportActivityModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportActivityModel &&
            (identical(other.atUtc, atUtc) || other.atUtc == atUtc) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.actorUserId, actorUserId) ||
                other.actorUserId == actorUserId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    atUtc,
    action,
    entityType,
    entityId,
    actorUserId,
    reason,
  );

  @override
  String toString() {
    return 'ReportActivityModel(atUtc: $atUtc, action: $action, entityType: $entityType, entityId: $entityId, actorUserId: $actorUserId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $ReportActivityModelCopyWith<$Res> {
  factory $ReportActivityModelCopyWith(
    ReportActivityModel value,
    $Res Function(ReportActivityModel) _then,
  ) = _$ReportActivityModelCopyWithImpl;
  @useResult
  $Res call({
    @UtcDateTimeConverter() DateTime atUtc,
    String action,
    String entityType,
    String entityId,
    String? actorUserId,
    String? reason,
  });
}

/// @nodoc
class _$ReportActivityModelCopyWithImpl<$Res>
    implements $ReportActivityModelCopyWith<$Res> {
  _$ReportActivityModelCopyWithImpl(this._self, this._then);

  final ReportActivityModel _self;
  final $Res Function(ReportActivityModel) _then;

  /// Create a copy of ReportActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? atUtc = null,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? actorUserId = freezed,
    Object? reason = freezed,
  }) {
    return _then(
      _self.copyWith(
        atUtc: null == atUtc
            ? _self.atUtc
            : atUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        action: null == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        entityType: null == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: null == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String,
        actorUserId: freezed == actorUserId
            ? _self.actorUserId
            : actorUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportActivityModel].
extension ReportActivityModelPatterns on ReportActivityModel {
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
    TResult Function(_ReportActivityModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportActivityModel() when $default != null:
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
    TResult Function(_ReportActivityModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportActivityModel():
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
    TResult? Function(_ReportActivityModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportActivityModel() when $default != null:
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
      @UtcDateTimeConverter() DateTime atUtc,
      String action,
      String entityType,
      String entityId,
      String? actorUserId,
      String? reason,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportActivityModel() when $default != null:
        return $default(
          _that.atUtc,
          _that.action,
          _that.entityType,
          _that.entityId,
          _that.actorUserId,
          _that.reason,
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
      @UtcDateTimeConverter() DateTime atUtc,
      String action,
      String entityType,
      String entityId,
      String? actorUserId,
      String? reason,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportActivityModel():
        return $default(
          _that.atUtc,
          _that.action,
          _that.entityType,
          _that.entityId,
          _that.actorUserId,
          _that.reason,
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
      @UtcDateTimeConverter() DateTime atUtc,
      String action,
      String entityType,
      String entityId,
      String? actorUserId,
      String? reason,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportActivityModel() when $default != null:
        return $default(
          _that.atUtc,
          _that.action,
          _that.entityType,
          _that.entityId,
          _that.actorUserId,
          _that.reason,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ReportActivityModel extends ReportActivityModel {
  const _ReportActivityModel({
    @UtcDateTimeConverter() required this.atUtc,
    required this.action,
    required this.entityType,
    required this.entityId,
    this.actorUserId,
    this.reason,
  }) : super._();
  factory _ReportActivityModel.fromJson(Map<String, dynamic> json) =>
      _$ReportActivityModelFromJson(json);

  @override
  @UtcDateTimeConverter()
  final DateTime atUtc;
  @override
  final String action;
  @override
  final String entityType;
  @override
  final String entityId;
  @override
  final String? actorUserId;
  @override
  final String? reason;

  /// Create a copy of ReportActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportActivityModelCopyWith<_ReportActivityModel> get copyWith =>
      __$ReportActivityModelCopyWithImpl<_ReportActivityModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$ReportActivityModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportActivityModel &&
            (identical(other.atUtc, atUtc) || other.atUtc == atUtc) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.actorUserId, actorUserId) ||
                other.actorUserId == actorUserId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    atUtc,
    action,
    entityType,
    entityId,
    actorUserId,
    reason,
  );

  @override
  String toString() {
    return 'ReportActivityModel(atUtc: $atUtc, action: $action, entityType: $entityType, entityId: $entityId, actorUserId: $actorUserId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class _$ReportActivityModelCopyWith<$Res>
    implements $ReportActivityModelCopyWith<$Res> {
  factory _$ReportActivityModelCopyWith(
    _ReportActivityModel value,
    $Res Function(_ReportActivityModel) _then,
  ) = __$ReportActivityModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    @UtcDateTimeConverter() DateTime atUtc,
    String action,
    String entityType,
    String entityId,
    String? actorUserId,
    String? reason,
  });
}

/// @nodoc
class __$ReportActivityModelCopyWithImpl<$Res>
    implements _$ReportActivityModelCopyWith<$Res> {
  __$ReportActivityModelCopyWithImpl(this._self, this._then);

  final _ReportActivityModel _self;
  final $Res Function(_ReportActivityModel) _then;

  /// Create a copy of ReportActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? atUtc = null,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? actorUserId = freezed,
    Object? reason = freezed,
  }) {
    return _then(
      _ReportActivityModel(
        atUtc: null == atUtc
            ? _self.atUtc
            : atUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        action: null == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        entityType: null == entityType
            ? _self.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: null == entityId
            ? _self.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String,
        actorUserId: freezed == actorUserId
            ? _self.actorUserId
            : actorUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
