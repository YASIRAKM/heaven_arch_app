// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardReport {
  ReportMeta get meta;
  int get activeProjects;
  int get closedProjects;
  Decimal get approvedQuotationValue;
  Decimal get clientAdvancesReceived;
  Decimal get materialCostNet;
  Decimal get laborPaid;
  Decimal get siteExpenses;
  Decimal get overheadExpenses;
  Decimal get assetPurchases;
  Decimal get vehicleIncome;
  Decimal get vehicleExpenses;
  Decimal get cashInflows;
  Decimal get cashOutflows;
  Decimal get cashClosingBalance;
  Decimal get vendorPayablesOutstanding;
  Decimal get payrollPending;
  int get capturesAwaitingReview;
  int get billsAwaitingPosting;
  Decimal get profitLoss;
  List<ReportActivity> get recentActivity;

  /// Create a copy of DashboardReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardReportCopyWith<DashboardReport> get copyWith =>
      _$DashboardReportCopyWithImpl<DashboardReport>(
        this as DashboardReport,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardReport &&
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
    return 'DashboardReport(meta: $meta, activeProjects: $activeProjects, closedProjects: $closedProjects, approvedQuotationValue: $approvedQuotationValue, clientAdvancesReceived: $clientAdvancesReceived, materialCostNet: $materialCostNet, laborPaid: $laborPaid, siteExpenses: $siteExpenses, overheadExpenses: $overheadExpenses, assetPurchases: $assetPurchases, vehicleIncome: $vehicleIncome, vehicleExpenses: $vehicleExpenses, cashInflows: $cashInflows, cashOutflows: $cashOutflows, cashClosingBalance: $cashClosingBalance, vendorPayablesOutstanding: $vendorPayablesOutstanding, payrollPending: $payrollPending, capturesAwaitingReview: $capturesAwaitingReview, billsAwaitingPosting: $billsAwaitingPosting, profitLoss: $profitLoss, recentActivity: $recentActivity)';
  }
}

/// @nodoc
abstract mixin class $DashboardReportCopyWith<$Res> {
  factory $DashboardReportCopyWith(
    DashboardReport value,
    $Res Function(DashboardReport) _then,
  ) = _$DashboardReportCopyWithImpl;
  @useResult
  $Res call({
    ReportMeta meta,
    int activeProjects,
    int closedProjects,
    Decimal approvedQuotationValue,
    Decimal clientAdvancesReceived,
    Decimal materialCostNet,
    Decimal laborPaid,
    Decimal siteExpenses,
    Decimal overheadExpenses,
    Decimal assetPurchases,
    Decimal vehicleIncome,
    Decimal vehicleExpenses,
    Decimal cashInflows,
    Decimal cashOutflows,
    Decimal cashClosingBalance,
    Decimal vendorPayablesOutstanding,
    Decimal payrollPending,
    int capturesAwaitingReview,
    int billsAwaitingPosting,
    Decimal profitLoss,
    List<ReportActivity> recentActivity,
  });

  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$DashboardReportCopyWithImpl<$Res>
    implements $DashboardReportCopyWith<$Res> {
  _$DashboardReportCopyWithImpl(this._self, this._then);

  final DashboardReport _self;
  final $Res Function(DashboardReport) _then;

  /// Create a copy of DashboardReport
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
                  as ReportMeta,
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
                  as List<ReportActivity>,
      ),
    );
  }

  /// Create a copy of DashboardReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [DashboardReport].
extension DashboardReportPatterns on DashboardReport {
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
    TResult Function(_DashboardReport value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardReport() when $default != null:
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
    TResult Function(_DashboardReport value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReport():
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
    TResult? Function(_DashboardReport value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReport() when $default != null:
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
      ReportMeta meta,
      int activeProjects,
      int closedProjects,
      Decimal approvedQuotationValue,
      Decimal clientAdvancesReceived,
      Decimal materialCostNet,
      Decimal laborPaid,
      Decimal siteExpenses,
      Decimal overheadExpenses,
      Decimal assetPurchases,
      Decimal vehicleIncome,
      Decimal vehicleExpenses,
      Decimal cashInflows,
      Decimal cashOutflows,
      Decimal cashClosingBalance,
      Decimal vendorPayablesOutstanding,
      Decimal payrollPending,
      int capturesAwaitingReview,
      int billsAwaitingPosting,
      Decimal profitLoss,
      List<ReportActivity> recentActivity,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardReport() when $default != null:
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
      ReportMeta meta,
      int activeProjects,
      int closedProjects,
      Decimal approvedQuotationValue,
      Decimal clientAdvancesReceived,
      Decimal materialCostNet,
      Decimal laborPaid,
      Decimal siteExpenses,
      Decimal overheadExpenses,
      Decimal assetPurchases,
      Decimal vehicleIncome,
      Decimal vehicleExpenses,
      Decimal cashInflows,
      Decimal cashOutflows,
      Decimal cashClosingBalance,
      Decimal vendorPayablesOutstanding,
      Decimal payrollPending,
      int capturesAwaitingReview,
      int billsAwaitingPosting,
      Decimal profitLoss,
      List<ReportActivity> recentActivity,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReport():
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
      ReportMeta meta,
      int activeProjects,
      int closedProjects,
      Decimal approvedQuotationValue,
      Decimal clientAdvancesReceived,
      Decimal materialCostNet,
      Decimal laborPaid,
      Decimal siteExpenses,
      Decimal overheadExpenses,
      Decimal assetPurchases,
      Decimal vehicleIncome,
      Decimal vehicleExpenses,
      Decimal cashInflows,
      Decimal cashOutflows,
      Decimal cashClosingBalance,
      Decimal vendorPayablesOutstanding,
      Decimal payrollPending,
      int capturesAwaitingReview,
      int billsAwaitingPosting,
      Decimal profitLoss,
      List<ReportActivity> recentActivity,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardReport() when $default != null:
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

class _DashboardReport implements DashboardReport {
  const _DashboardReport({
    required this.meta,
    required this.activeProjects,
    required this.closedProjects,
    required this.approvedQuotationValue,
    required this.clientAdvancesReceived,
    required this.materialCostNet,
    required this.laborPaid,
    required this.siteExpenses,
    required this.overheadExpenses,
    required this.assetPurchases,
    required this.vehicleIncome,
    required this.vehicleExpenses,
    required this.cashInflows,
    required this.cashOutflows,
    required this.cashClosingBalance,
    required this.vendorPayablesOutstanding,
    required this.payrollPending,
    required this.capturesAwaitingReview,
    required this.billsAwaitingPosting,
    required this.profitLoss,
    required final List<ReportActivity> recentActivity,
  }) : _recentActivity = recentActivity;

  @override
  final ReportMeta meta;
  @override
  final int activeProjects;
  @override
  final int closedProjects;
  @override
  final Decimal approvedQuotationValue;
  @override
  final Decimal clientAdvancesReceived;
  @override
  final Decimal materialCostNet;
  @override
  final Decimal laborPaid;
  @override
  final Decimal siteExpenses;
  @override
  final Decimal overheadExpenses;
  @override
  final Decimal assetPurchases;
  @override
  final Decimal vehicleIncome;
  @override
  final Decimal vehicleExpenses;
  @override
  final Decimal cashInflows;
  @override
  final Decimal cashOutflows;
  @override
  final Decimal cashClosingBalance;
  @override
  final Decimal vendorPayablesOutstanding;
  @override
  final Decimal payrollPending;
  @override
  final int capturesAwaitingReview;
  @override
  final int billsAwaitingPosting;
  @override
  final Decimal profitLoss;
  final List<ReportActivity> _recentActivity;
  @override
  List<ReportActivity> get recentActivity {
    if (_recentActivity is EqualUnmodifiableListView) return _recentActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentActivity);
  }

  /// Create a copy of DashboardReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DashboardReportCopyWith<_DashboardReport> get copyWith =>
      __$DashboardReportCopyWithImpl<_DashboardReport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DashboardReport &&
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
    return 'DashboardReport(meta: $meta, activeProjects: $activeProjects, closedProjects: $closedProjects, approvedQuotationValue: $approvedQuotationValue, clientAdvancesReceived: $clientAdvancesReceived, materialCostNet: $materialCostNet, laborPaid: $laborPaid, siteExpenses: $siteExpenses, overheadExpenses: $overheadExpenses, assetPurchases: $assetPurchases, vehicleIncome: $vehicleIncome, vehicleExpenses: $vehicleExpenses, cashInflows: $cashInflows, cashOutflows: $cashOutflows, cashClosingBalance: $cashClosingBalance, vendorPayablesOutstanding: $vendorPayablesOutstanding, payrollPending: $payrollPending, capturesAwaitingReview: $capturesAwaitingReview, billsAwaitingPosting: $billsAwaitingPosting, profitLoss: $profitLoss, recentActivity: $recentActivity)';
  }
}

/// @nodoc
abstract mixin class _$DashboardReportCopyWith<$Res>
    implements $DashboardReportCopyWith<$Res> {
  factory _$DashboardReportCopyWith(
    _DashboardReport value,
    $Res Function(_DashboardReport) _then,
  ) = __$DashboardReportCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMeta meta,
    int activeProjects,
    int closedProjects,
    Decimal approvedQuotationValue,
    Decimal clientAdvancesReceived,
    Decimal materialCostNet,
    Decimal laborPaid,
    Decimal siteExpenses,
    Decimal overheadExpenses,
    Decimal assetPurchases,
    Decimal vehicleIncome,
    Decimal vehicleExpenses,
    Decimal cashInflows,
    Decimal cashOutflows,
    Decimal cashClosingBalance,
    Decimal vendorPayablesOutstanding,
    Decimal payrollPending,
    int capturesAwaitingReview,
    int billsAwaitingPosting,
    Decimal profitLoss,
    List<ReportActivity> recentActivity,
  });

  @override
  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$DashboardReportCopyWithImpl<$Res>
    implements _$DashboardReportCopyWith<$Res> {
  __$DashboardReportCopyWithImpl(this._self, this._then);

  final _DashboardReport _self;
  final $Res Function(_DashboardReport) _then;

  /// Create a copy of DashboardReport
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
      _DashboardReport(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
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
                  as List<ReportActivity>,
      ),
    );
  }

  /// Create a copy of DashboardReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$ReportActivity {
  DateTime get atUtc;
  String get action;
  String get entityType;
  String get entityId;
  String? get actorUserId;
  String? get reason;

  /// Create a copy of ReportActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportActivityCopyWith<ReportActivity> get copyWith =>
      _$ReportActivityCopyWithImpl<ReportActivity>(
        this as ReportActivity,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportActivity &&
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
    return 'ReportActivity(atUtc: $atUtc, action: $action, entityType: $entityType, entityId: $entityId, actorUserId: $actorUserId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $ReportActivityCopyWith<$Res> {
  factory $ReportActivityCopyWith(
    ReportActivity value,
    $Res Function(ReportActivity) _then,
  ) = _$ReportActivityCopyWithImpl;
  @useResult
  $Res call({
    DateTime atUtc,
    String action,
    String entityType,
    String entityId,
    String? actorUserId,
    String? reason,
  });
}

/// @nodoc
class _$ReportActivityCopyWithImpl<$Res>
    implements $ReportActivityCopyWith<$Res> {
  _$ReportActivityCopyWithImpl(this._self, this._then);

  final ReportActivity _self;
  final $Res Function(ReportActivity) _then;

  /// Create a copy of ReportActivity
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

/// Adds pattern-matching-related methods to [ReportActivity].
extension ReportActivityPatterns on ReportActivity {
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
    TResult Function(_ReportActivity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportActivity() when $default != null:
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
    TResult Function(_ReportActivity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportActivity():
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
    TResult? Function(_ReportActivity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportActivity() when $default != null:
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
      DateTime atUtc,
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
      case _ReportActivity() when $default != null:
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
      DateTime atUtc,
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
      case _ReportActivity():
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
      DateTime atUtc,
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
      case _ReportActivity() when $default != null:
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

class _ReportActivity implements ReportActivity {
  const _ReportActivity({
    required this.atUtc,
    required this.action,
    required this.entityType,
    required this.entityId,
    this.actorUserId,
    this.reason,
  });

  @override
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

  /// Create a copy of ReportActivity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportActivityCopyWith<_ReportActivity> get copyWith =>
      __$ReportActivityCopyWithImpl<_ReportActivity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportActivity &&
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
    return 'ReportActivity(atUtc: $atUtc, action: $action, entityType: $entityType, entityId: $entityId, actorUserId: $actorUserId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class _$ReportActivityCopyWith<$Res>
    implements $ReportActivityCopyWith<$Res> {
  factory _$ReportActivityCopyWith(
    _ReportActivity value,
    $Res Function(_ReportActivity) _then,
  ) = __$ReportActivityCopyWithImpl;
  @override
  @useResult
  $Res call({
    DateTime atUtc,
    String action,
    String entityType,
    String entityId,
    String? actorUserId,
    String? reason,
  });
}

/// @nodoc
class __$ReportActivityCopyWithImpl<$Res>
    implements _$ReportActivityCopyWith<$Res> {
  __$ReportActivityCopyWithImpl(this._self, this._then);

  final _ReportActivity _self;
  final $Res Function(_ReportActivity) _then;

  /// Create a copy of ReportActivity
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
      _ReportActivity(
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
