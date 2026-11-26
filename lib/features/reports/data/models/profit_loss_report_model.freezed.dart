// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profit_loss_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfitLossReportModel {
  ReportMetaModel get meta;
  String get basis;
  List<AmountLineModel> get revenue;
  List<AmountLineModel> get expenses;
  @DecimalConverter()
  Decimal get totalRevenue;
  @DecimalConverter()
  Decimal get totalExpenses;
  @DecimalConverter()
  Decimal get profitLoss;
  List<AmountLineModel> get excludedFromProfitLoss;

  /// Create a copy of ProfitLossReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfitLossReportModelCopyWith<ProfitLossReportModel> get copyWith =>
      _$ProfitLossReportModelCopyWithImpl<ProfitLossReportModel>(
        this as ProfitLossReportModel,
        _$identity,
      );

  /// Serializes this ProfitLossReportModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfitLossReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.basis, basis) || other.basis == basis) &&
            const DeepCollectionEquality().equals(other.revenue, revenue) &&
            const DeepCollectionEquality().equals(other.expenses, expenses) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.profitLoss, profitLoss) ||
                other.profitLoss == profitLoss) &&
            const DeepCollectionEquality().equals(
              other.excludedFromProfitLoss,
              excludedFromProfitLoss,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    basis,
    const DeepCollectionEquality().hash(revenue),
    const DeepCollectionEquality().hash(expenses),
    totalRevenue,
    totalExpenses,
    profitLoss,
    const DeepCollectionEquality().hash(excludedFromProfitLoss),
  );

  @override
  String toString() {
    return 'ProfitLossReportModel(meta: $meta, basis: $basis, revenue: $revenue, expenses: $expenses, totalRevenue: $totalRevenue, totalExpenses: $totalExpenses, profitLoss: $profitLoss, excludedFromProfitLoss: $excludedFromProfitLoss)';
  }
}

/// @nodoc
abstract mixin class $ProfitLossReportModelCopyWith<$Res> {
  factory $ProfitLossReportModelCopyWith(
    ProfitLossReportModel value,
    $Res Function(ProfitLossReportModel) _then,
  ) = _$ProfitLossReportModelCopyWithImpl;
  @useResult
  $Res call({
    ReportMetaModel meta,
    String basis,
    List<AmountLineModel> revenue,
    List<AmountLineModel> expenses,
    @DecimalConverter() Decimal totalRevenue,
    @DecimalConverter() Decimal totalExpenses,
    @DecimalConverter() Decimal profitLoss,
    List<AmountLineModel> excludedFromProfitLoss,
  });

  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$ProfitLossReportModelCopyWithImpl<$Res>
    implements $ProfitLossReportModelCopyWith<$Res> {
  _$ProfitLossReportModelCopyWithImpl(this._self, this._then);

  final ProfitLossReportModel _self;
  final $Res Function(ProfitLossReportModel) _then;

  /// Create a copy of ProfitLossReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? basis = null,
    Object? revenue = null,
    Object? expenses = null,
    Object? totalRevenue = null,
    Object? totalExpenses = null,
    Object? profitLoss = null,
    Object? excludedFromProfitLoss = null,
  }) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        basis: null == basis
            ? _self.basis
            : basis // ignore: cast_nullable_to_non_nullable
                  as String,
        revenue: null == revenue
            ? _self.revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as List<AmountLineModel>,
        expenses: null == expenses
            ? _self.expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as List<AmountLineModel>,
        totalRevenue: null == totalRevenue
            ? _self.totalRevenue
            : totalRevenue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        profitLoss: null == profitLoss
            ? _self.profitLoss
            : profitLoss // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        excludedFromProfitLoss: null == excludedFromProfitLoss
            ? _self.excludedFromProfitLoss
            : excludedFromProfitLoss // ignore: cast_nullable_to_non_nullable
                  as List<AmountLineModel>,
      ),
    );
  }

  /// Create a copy of ProfitLossReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ProfitLossReportModel].
extension ProfitLossReportModelPatterns on ProfitLossReportModel {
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
    TResult Function(_ProfitLossReportModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReportModel() when $default != null:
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
    TResult Function(_ProfitLossReportModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReportModel():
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
    TResult? Function(_ProfitLossReportModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReportModel() when $default != null:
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
      String basis,
      List<AmountLineModel> revenue,
      List<AmountLineModel> expenses,
      @DecimalConverter() Decimal totalRevenue,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal profitLoss,
      List<AmountLineModel> excludedFromProfitLoss,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReportModel() when $default != null:
        return $default(
          _that.meta,
          _that.basis,
          _that.revenue,
          _that.expenses,
          _that.totalRevenue,
          _that.totalExpenses,
          _that.profitLoss,
          _that.excludedFromProfitLoss,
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
      String basis,
      List<AmountLineModel> revenue,
      List<AmountLineModel> expenses,
      @DecimalConverter() Decimal totalRevenue,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal profitLoss,
      List<AmountLineModel> excludedFromProfitLoss,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReportModel():
        return $default(
          _that.meta,
          _that.basis,
          _that.revenue,
          _that.expenses,
          _that.totalRevenue,
          _that.totalExpenses,
          _that.profitLoss,
          _that.excludedFromProfitLoss,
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
      String basis,
      List<AmountLineModel> revenue,
      List<AmountLineModel> expenses,
      @DecimalConverter() Decimal totalRevenue,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal profitLoss,
      List<AmountLineModel> excludedFromProfitLoss,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReportModel() when $default != null:
        return $default(
          _that.meta,
          _that.basis,
          _that.revenue,
          _that.expenses,
          _that.totalRevenue,
          _that.totalExpenses,
          _that.profitLoss,
          _that.excludedFromProfitLoss,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ProfitLossReportModel extends ProfitLossReportModel {
  const _ProfitLossReportModel({
    required this.meta,
    required this.basis,
    required final List<AmountLineModel> revenue,
    required final List<AmountLineModel> expenses,
    @DecimalConverter() required this.totalRevenue,
    @DecimalConverter() required this.totalExpenses,
    @DecimalConverter() required this.profitLoss,
    required final List<AmountLineModel> excludedFromProfitLoss,
  }) : _revenue = revenue,
       _expenses = expenses,
       _excludedFromProfitLoss = excludedFromProfitLoss,
       super._();
  factory _ProfitLossReportModel.fromJson(Map<String, dynamic> json) =>
      _$ProfitLossReportModelFromJson(json);

  @override
  final ReportMetaModel meta;
  @override
  final String basis;
  final List<AmountLineModel> _revenue;
  @override
  List<AmountLineModel> get revenue {
    if (_revenue is EqualUnmodifiableListView) return _revenue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_revenue);
  }

  final List<AmountLineModel> _expenses;
  @override
  List<AmountLineModel> get expenses {
    if (_expenses is EqualUnmodifiableListView) return _expenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expenses);
  }

  @override
  @DecimalConverter()
  final Decimal totalRevenue;
  @override
  @DecimalConverter()
  final Decimal totalExpenses;
  @override
  @DecimalConverter()
  final Decimal profitLoss;
  final List<AmountLineModel> _excludedFromProfitLoss;
  @override
  List<AmountLineModel> get excludedFromProfitLoss {
    if (_excludedFromProfitLoss is EqualUnmodifiableListView)
      return _excludedFromProfitLoss;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_excludedFromProfitLoss);
  }

  /// Create a copy of ProfitLossReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfitLossReportModelCopyWith<_ProfitLossReportModel> get copyWith =>
      __$ProfitLossReportModelCopyWithImpl<_ProfitLossReportModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$ProfitLossReportModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfitLossReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.basis, basis) || other.basis == basis) &&
            const DeepCollectionEquality().equals(other._revenue, _revenue) &&
            const DeepCollectionEquality().equals(other._expenses, _expenses) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.profitLoss, profitLoss) ||
                other.profitLoss == profitLoss) &&
            const DeepCollectionEquality().equals(
              other._excludedFromProfitLoss,
              _excludedFromProfitLoss,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    basis,
    const DeepCollectionEquality().hash(_revenue),
    const DeepCollectionEquality().hash(_expenses),
    totalRevenue,
    totalExpenses,
    profitLoss,
    const DeepCollectionEquality().hash(_excludedFromProfitLoss),
  );

  @override
  String toString() {
    return 'ProfitLossReportModel(meta: $meta, basis: $basis, revenue: $revenue, expenses: $expenses, totalRevenue: $totalRevenue, totalExpenses: $totalExpenses, profitLoss: $profitLoss, excludedFromProfitLoss: $excludedFromProfitLoss)';
  }
}

/// @nodoc
abstract mixin class _$ProfitLossReportModelCopyWith<$Res>
    implements $ProfitLossReportModelCopyWith<$Res> {
  factory _$ProfitLossReportModelCopyWith(
    _ProfitLossReportModel value,
    $Res Function(_ProfitLossReportModel) _then,
  ) = __$ProfitLossReportModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMetaModel meta,
    String basis,
    List<AmountLineModel> revenue,
    List<AmountLineModel> expenses,
    @DecimalConverter() Decimal totalRevenue,
    @DecimalConverter() Decimal totalExpenses,
    @DecimalConverter() Decimal profitLoss,
    List<AmountLineModel> excludedFromProfitLoss,
  });

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$ProfitLossReportModelCopyWithImpl<$Res>
    implements _$ProfitLossReportModelCopyWith<$Res> {
  __$ProfitLossReportModelCopyWithImpl(this._self, this._then);

  final _ProfitLossReportModel _self;
  final $Res Function(_ProfitLossReportModel) _then;

  /// Create a copy of ProfitLossReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
    Object? basis = null,
    Object? revenue = null,
    Object? expenses = null,
    Object? totalRevenue = null,
    Object? totalExpenses = null,
    Object? profitLoss = null,
    Object? excludedFromProfitLoss = null,
  }) {
    return _then(
      _ProfitLossReportModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        basis: null == basis
            ? _self.basis
            : basis // ignore: cast_nullable_to_non_nullable
                  as String,
        revenue: null == revenue
            ? _self._revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as List<AmountLineModel>,
        expenses: null == expenses
            ? _self._expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as List<AmountLineModel>,
        totalRevenue: null == totalRevenue
            ? _self.totalRevenue
            : totalRevenue // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        profitLoss: null == profitLoss
            ? _self.profitLoss
            : profitLoss // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        excludedFromProfitLoss: null == excludedFromProfitLoss
            ? _self._excludedFromProfitLoss
            : excludedFromProfitLoss // ignore: cast_nullable_to_non_nullable
                  as List<AmountLineModel>,
      ),
    );
  }

  /// Create a copy of ProfitLossReportModel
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
mixin _$AmountLineModel {
  String get label;
  @DecimalConverter()
  Decimal get amount;

  /// Create a copy of AmountLineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AmountLineModelCopyWith<AmountLineModel> get copyWith =>
      _$AmountLineModelCopyWithImpl<AmountLineModel>(
        this as AmountLineModel,
        _$identity,
      );

  /// Serializes this AmountLineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AmountLineModel &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, amount);

  @override
  String toString() {
    return 'AmountLineModel(label: $label, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $AmountLineModelCopyWith<$Res> {
  factory $AmountLineModelCopyWith(
    AmountLineModel value,
    $Res Function(AmountLineModel) _then,
  ) = _$AmountLineModelCopyWithImpl;
  @useResult
  $Res call({String label, @DecimalConverter() Decimal amount});
}

/// @nodoc
class _$AmountLineModelCopyWithImpl<$Res>
    implements $AmountLineModelCopyWith<$Res> {
  _$AmountLineModelCopyWithImpl(this._self, this._then);

  final AmountLineModel _self;
  final $Res Function(AmountLineModel) _then;

  /// Create a copy of AmountLineModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? amount = null}) {
    return _then(
      _self.copyWith(
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AmountLineModel].
extension AmountLineModelPatterns on AmountLineModel {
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
    TResult Function(_AmountLineModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AmountLineModel() when $default != null:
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
    TResult Function(_AmountLineModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLineModel():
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
    TResult? Function(_AmountLineModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLineModel() when $default != null:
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
    TResult Function(String label, @DecimalConverter() Decimal amount)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AmountLineModel() when $default != null:
        return $default(_that.label, _that.amount);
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
    TResult Function(String label, @DecimalConverter() Decimal amount) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLineModel():
        return $default(_that.label, _that.amount);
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
    TResult? Function(String label, @DecimalConverter() Decimal amount)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLineModel() when $default != null:
        return $default(_that.label, _that.amount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AmountLineModel extends AmountLineModel {
  const _AmountLineModel({
    required this.label,
    @DecimalConverter() required this.amount,
  }) : super._();
  factory _AmountLineModel.fromJson(Map<String, dynamic> json) =>
      _$AmountLineModelFromJson(json);

  @override
  final String label;
  @override
  @DecimalConverter()
  final Decimal amount;

  /// Create a copy of AmountLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AmountLineModelCopyWith<_AmountLineModel> get copyWith =>
      __$AmountLineModelCopyWithImpl<_AmountLineModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AmountLineModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AmountLineModel &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, amount);

  @override
  String toString() {
    return 'AmountLineModel(label: $label, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class _$AmountLineModelCopyWith<$Res>
    implements $AmountLineModelCopyWith<$Res> {
  factory _$AmountLineModelCopyWith(
    _AmountLineModel value,
    $Res Function(_AmountLineModel) _then,
  ) = __$AmountLineModelCopyWithImpl;
  @override
  @useResult
  $Res call({String label, @DecimalConverter() Decimal amount});
}

/// @nodoc
class __$AmountLineModelCopyWithImpl<$Res>
    implements _$AmountLineModelCopyWith<$Res> {
  __$AmountLineModelCopyWithImpl(this._self, this._then);

  final _AmountLineModel _self;
  final $Res Function(_AmountLineModel) _then;

  /// Create a copy of AmountLineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? label = null, Object? amount = null}) {
    return _then(
      _AmountLineModel(
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
