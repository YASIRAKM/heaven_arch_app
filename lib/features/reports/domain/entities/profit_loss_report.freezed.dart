// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profit_loss_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfitLossReport {
  ReportMeta get meta;

  /// The server's statement of what counts as revenue and expense.
  String get basis;
  List<AmountLine> get revenue;
  List<AmountLine> get expenses;
  Decimal get totalRevenue;
  Decimal get totalExpenses;
  Decimal get profitLoss;

  /// Cash movements kept out of profit and loss, listed for clarity.
  List<AmountLine> get excludedFromProfitLoss;

  /// Create a copy of ProfitLossReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfitLossReportCopyWith<ProfitLossReport> get copyWith =>
      _$ProfitLossReportCopyWithImpl<ProfitLossReport>(
        this as ProfitLossReport,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfitLossReport &&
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
    return 'ProfitLossReport(meta: $meta, basis: $basis, revenue: $revenue, expenses: $expenses, totalRevenue: $totalRevenue, totalExpenses: $totalExpenses, profitLoss: $profitLoss, excludedFromProfitLoss: $excludedFromProfitLoss)';
  }
}

/// @nodoc
abstract mixin class $ProfitLossReportCopyWith<$Res> {
  factory $ProfitLossReportCopyWith(
    ProfitLossReport value,
    $Res Function(ProfitLossReport) _then,
  ) = _$ProfitLossReportCopyWithImpl;
  @useResult
  $Res call({
    ReportMeta meta,
    String basis,
    List<AmountLine> revenue,
    List<AmountLine> expenses,
    Decimal totalRevenue,
    Decimal totalExpenses,
    Decimal profitLoss,
    List<AmountLine> excludedFromProfitLoss,
  });

  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$ProfitLossReportCopyWithImpl<$Res>
    implements $ProfitLossReportCopyWith<$Res> {
  _$ProfitLossReportCopyWithImpl(this._self, this._then);

  final ProfitLossReport _self;
  final $Res Function(ProfitLossReport) _then;

  /// Create a copy of ProfitLossReport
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
                  as ReportMeta,
        basis: null == basis
            ? _self.basis
            : basis // ignore: cast_nullable_to_non_nullable
                  as String,
        revenue: null == revenue
            ? _self.revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as List<AmountLine>,
        expenses: null == expenses
            ? _self.expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as List<AmountLine>,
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
                  as List<AmountLine>,
      ),
    );
  }

  /// Create a copy of ProfitLossReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaCopyWith<$Res> get meta {
    return $ReportMetaCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ProfitLossReport].
extension ProfitLossReportPatterns on ProfitLossReport {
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
    TResult Function(_ProfitLossReport value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReport() when $default != null:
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
    TResult Function(_ProfitLossReport value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReport():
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
    TResult? Function(_ProfitLossReport value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReport() when $default != null:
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
      String basis,
      List<AmountLine> revenue,
      List<AmountLine> expenses,
      Decimal totalRevenue,
      Decimal totalExpenses,
      Decimal profitLoss,
      List<AmountLine> excludedFromProfitLoss,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReport() when $default != null:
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
      ReportMeta meta,
      String basis,
      List<AmountLine> revenue,
      List<AmountLine> expenses,
      Decimal totalRevenue,
      Decimal totalExpenses,
      Decimal profitLoss,
      List<AmountLine> excludedFromProfitLoss,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReport():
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
      ReportMeta meta,
      String basis,
      List<AmountLine> revenue,
      List<AmountLine> expenses,
      Decimal totalRevenue,
      Decimal totalExpenses,
      Decimal profitLoss,
      List<AmountLine> excludedFromProfitLoss,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfitLossReport() when $default != null:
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

class _ProfitLossReport implements ProfitLossReport {
  const _ProfitLossReport({
    required this.meta,
    required this.basis,
    required final List<AmountLine> revenue,
    required final List<AmountLine> expenses,
    required this.totalRevenue,
    required this.totalExpenses,
    required this.profitLoss,
    required final List<AmountLine> excludedFromProfitLoss,
  }) : _revenue = revenue,
       _expenses = expenses,
       _excludedFromProfitLoss = excludedFromProfitLoss;

  @override
  final ReportMeta meta;

  /// The server's statement of what counts as revenue and expense.
  @override
  final String basis;
  final List<AmountLine> _revenue;
  @override
  List<AmountLine> get revenue {
    if (_revenue is EqualUnmodifiableListView) return _revenue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_revenue);
  }

  final List<AmountLine> _expenses;
  @override
  List<AmountLine> get expenses {
    if (_expenses is EqualUnmodifiableListView) return _expenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expenses);
  }

  @override
  final Decimal totalRevenue;
  @override
  final Decimal totalExpenses;
  @override
  final Decimal profitLoss;

  /// Cash movements kept out of profit and loss, listed for clarity.
  final List<AmountLine> _excludedFromProfitLoss;

  /// Cash movements kept out of profit and loss, listed for clarity.
  @override
  List<AmountLine> get excludedFromProfitLoss {
    if (_excludedFromProfitLoss is EqualUnmodifiableListView)
      return _excludedFromProfitLoss;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_excludedFromProfitLoss);
  }

  /// Create a copy of ProfitLossReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfitLossReportCopyWith<_ProfitLossReport> get copyWith =>
      __$ProfitLossReportCopyWithImpl<_ProfitLossReport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfitLossReport &&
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
    return 'ProfitLossReport(meta: $meta, basis: $basis, revenue: $revenue, expenses: $expenses, totalRevenue: $totalRevenue, totalExpenses: $totalExpenses, profitLoss: $profitLoss, excludedFromProfitLoss: $excludedFromProfitLoss)';
  }
}

/// @nodoc
abstract mixin class _$ProfitLossReportCopyWith<$Res>
    implements $ProfitLossReportCopyWith<$Res> {
  factory _$ProfitLossReportCopyWith(
    _ProfitLossReport value,
    $Res Function(_ProfitLossReport) _then,
  ) = __$ProfitLossReportCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMeta meta,
    String basis,
    List<AmountLine> revenue,
    List<AmountLine> expenses,
    Decimal totalRevenue,
    Decimal totalExpenses,
    Decimal profitLoss,
    List<AmountLine> excludedFromProfitLoss,
  });

  @override
  $ReportMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$ProfitLossReportCopyWithImpl<$Res>
    implements _$ProfitLossReportCopyWith<$Res> {
  __$ProfitLossReportCopyWithImpl(this._self, this._then);

  final _ProfitLossReport _self;
  final $Res Function(_ProfitLossReport) _then;

  /// Create a copy of ProfitLossReport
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
      _ProfitLossReport(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMeta,
        basis: null == basis
            ? _self.basis
            : basis // ignore: cast_nullable_to_non_nullable
                  as String,
        revenue: null == revenue
            ? _self._revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as List<AmountLine>,
        expenses: null == expenses
            ? _self._expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as List<AmountLine>,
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
                  as List<AmountLine>,
      ),
    );
  }

  /// Create a copy of ProfitLossReport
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
mixin _$AmountLine {
  String get label;
  Decimal get amount;

  /// Create a copy of AmountLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AmountLineCopyWith<AmountLine> get copyWith =>
      _$AmountLineCopyWithImpl<AmountLine>(this as AmountLine, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AmountLine &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, label, amount);

  @override
  String toString() {
    return 'AmountLine(label: $label, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $AmountLineCopyWith<$Res> {
  factory $AmountLineCopyWith(
    AmountLine value,
    $Res Function(AmountLine) _then,
  ) = _$AmountLineCopyWithImpl;
  @useResult
  $Res call({String label, Decimal amount});
}

/// @nodoc
class _$AmountLineCopyWithImpl<$Res> implements $AmountLineCopyWith<$Res> {
  _$AmountLineCopyWithImpl(this._self, this._then);

  final AmountLine _self;
  final $Res Function(AmountLine) _then;

  /// Create a copy of AmountLine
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

/// Adds pattern-matching-related methods to [AmountLine].
extension AmountLinePatterns on AmountLine {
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
    TResult Function(_AmountLine value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AmountLine() when $default != null:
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
    TResult Function(_AmountLine value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLine():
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
    TResult? Function(_AmountLine value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLine() when $default != null:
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
    TResult Function(String label, Decimal amount)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AmountLine() when $default != null:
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
    TResult Function(String label, Decimal amount) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLine():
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
    TResult? Function(String label, Decimal amount)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AmountLine() when $default != null:
        return $default(_that.label, _that.amount);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AmountLine implements AmountLine {
  const _AmountLine({required this.label, required this.amount});

  @override
  final String label;
  @override
  final Decimal amount;

  /// Create a copy of AmountLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AmountLineCopyWith<_AmountLine> get copyWith =>
      __$AmountLineCopyWithImpl<_AmountLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AmountLine &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, label, amount);

  @override
  String toString() {
    return 'AmountLine(label: $label, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class _$AmountLineCopyWith<$Res>
    implements $AmountLineCopyWith<$Res> {
  factory _$AmountLineCopyWith(
    _AmountLine value,
    $Res Function(_AmountLine) _then,
  ) = __$AmountLineCopyWithImpl;
  @override
  @useResult
  $Res call({String label, Decimal amount});
}

/// @nodoc
class __$AmountLineCopyWithImpl<$Res> implements _$AmountLineCopyWith<$Res> {
  __$AmountLineCopyWithImpl(this._self, this._then);

  final _AmountLine _self;
  final $Res Function(_AmountLine) _then;

  /// Create a copy of AmountLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? label = null, Object? amount = null}) {
    return _then(
      _AmountLine(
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
