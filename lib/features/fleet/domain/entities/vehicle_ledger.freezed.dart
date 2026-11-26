// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle_ledger.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryAmount {
  VehicleTransactionCategory get category;
  Decimal get amount;
  int get count;

  /// Create a copy of CategoryAmount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryAmountCopyWith<CategoryAmount> get copyWith =>
      _$CategoryAmountCopyWithImpl<CategoryAmount>(
        this as CategoryAmount,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryAmount &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category, amount, count);

  @override
  String toString() {
    return 'CategoryAmount(category: $category, amount: $amount, count: $count)';
  }
}

/// @nodoc
abstract mixin class $CategoryAmountCopyWith<$Res> {
  factory $CategoryAmountCopyWith(
    CategoryAmount value,
    $Res Function(CategoryAmount) _then,
  ) = _$CategoryAmountCopyWithImpl;
  @useResult
  $Res call({VehicleTransactionCategory category, Decimal amount, int count});
}

/// @nodoc
class _$CategoryAmountCopyWithImpl<$Res>
    implements $CategoryAmountCopyWith<$Res> {
  _$CategoryAmountCopyWithImpl(this._self, this._then);

  final CategoryAmount _self;
  final $Res Function(CategoryAmount) _then;

  /// Create a copy of CategoryAmount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? amount = null,
    Object? count = null,
  }) {
    return _then(
      _self.copyWith(
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionCategory,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CategoryAmount].
extension CategoryAmountPatterns on CategoryAmount {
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
    TResult Function(_CategoryAmount value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CategoryAmount() when $default != null:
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
    TResult Function(_CategoryAmount value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryAmount():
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
    TResult? Function(_CategoryAmount value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryAmount() when $default != null:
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
      VehicleTransactionCategory category,
      Decimal amount,
      int count,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CategoryAmount() when $default != null:
        return $default(_that.category, _that.amount, _that.count);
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
      VehicleTransactionCategory category,
      Decimal amount,
      int count,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryAmount():
        return $default(_that.category, _that.amount, _that.count);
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
      VehicleTransactionCategory category,
      Decimal amount,
      int count,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryAmount() when $default != null:
        return $default(_that.category, _that.amount, _that.count);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CategoryAmount implements CategoryAmount {
  const _CategoryAmount({
    required this.category,
    required this.amount,
    required this.count,
  });

  @override
  final VehicleTransactionCategory category;
  @override
  final Decimal amount;
  @override
  final int count;

  /// Create a copy of CategoryAmount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CategoryAmountCopyWith<_CategoryAmount> get copyWith =>
      __$CategoryAmountCopyWithImpl<_CategoryAmount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CategoryAmount &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category, amount, count);

  @override
  String toString() {
    return 'CategoryAmount(category: $category, amount: $amount, count: $count)';
  }
}

/// @nodoc
abstract mixin class _$CategoryAmountCopyWith<$Res>
    implements $CategoryAmountCopyWith<$Res> {
  factory _$CategoryAmountCopyWith(
    _CategoryAmount value,
    $Res Function(_CategoryAmount) _then,
  ) = __$CategoryAmountCopyWithImpl;
  @override
  @useResult
  $Res call({VehicleTransactionCategory category, Decimal amount, int count});
}

/// @nodoc
class __$CategoryAmountCopyWithImpl<$Res>
    implements _$CategoryAmountCopyWith<$Res> {
  __$CategoryAmountCopyWithImpl(this._self, this._then);

  final _CategoryAmount _self;
  final $Res Function(_CategoryAmount) _then;

  /// Create a copy of CategoryAmount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
    Object? amount = null,
    Object? count = null,
  }) {
    return _then(
      _CategoryAmount(
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as VehicleTransactionCategory,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
mixin _$VehicleLedger {
  String get vehicleId;
  String get vehicleName;
  DateTime get from;
  DateTime get to;
  Decimal get income;
  Decimal get expenses;
  Decimal get margin;
  List<CategoryAmount> get expenseByCategory;
  List<VehicleTransaction> get transactions;

  /// Create a copy of VehicleLedger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleLedgerCopyWith<VehicleLedger> get copyWith =>
      _$VehicleLedgerCopyWithImpl<VehicleLedger>(
        this as VehicleLedger,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleLedger &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.vehicleName, vehicleName) ||
                other.vehicleName == vehicleName) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.expenses, expenses) ||
                other.expenses == expenses) &&
            (identical(other.margin, margin) || other.margin == margin) &&
            const DeepCollectionEquality().equals(
              other.expenseByCategory,
              expenseByCategory,
            ) &&
            const DeepCollectionEquality().equals(
              other.transactions,
              transactions,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    vehicleId,
    vehicleName,
    from,
    to,
    income,
    expenses,
    margin,
    const DeepCollectionEquality().hash(expenseByCategory),
    const DeepCollectionEquality().hash(transactions),
  );

  @override
  String toString() {
    return 'VehicleLedger(vehicleId: $vehicleId, vehicleName: $vehicleName, from: $from, to: $to, income: $income, expenses: $expenses, margin: $margin, expenseByCategory: $expenseByCategory, transactions: $transactions)';
  }
}

/// @nodoc
abstract mixin class $VehicleLedgerCopyWith<$Res> {
  factory $VehicleLedgerCopyWith(
    VehicleLedger value,
    $Res Function(VehicleLedger) _then,
  ) = _$VehicleLedgerCopyWithImpl;
  @useResult
  $Res call({
    String vehicleId,
    String vehicleName,
    DateTime from,
    DateTime to,
    Decimal income,
    Decimal expenses,
    Decimal margin,
    List<CategoryAmount> expenseByCategory,
    List<VehicleTransaction> transactions,
  });
}

/// @nodoc
class _$VehicleLedgerCopyWithImpl<$Res>
    implements $VehicleLedgerCopyWith<$Res> {
  _$VehicleLedgerCopyWithImpl(this._self, this._then);

  final VehicleLedger _self;
  final $Res Function(VehicleLedger) _then;

  /// Create a copy of VehicleLedger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vehicleId = null,
    Object? vehicleName = null,
    Object? from = null,
    Object? to = null,
    Object? income = null,
    Object? expenses = null,
    Object? margin = null,
    Object? expenseByCategory = null,
    Object? transactions = null,
  }) {
    return _then(
      _self.copyWith(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleName: null == vehicleName
            ? _self.vehicleName
            : vehicleName // ignore: cast_nullable_to_non_nullable
                  as String,
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        income: null == income
            ? _self.income
            : income // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        expenses: null == expenses
            ? _self.expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        margin: null == margin
            ? _self.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        expenseByCategory: null == expenseByCategory
            ? _self.expenseByCategory
            : expenseByCategory // ignore: cast_nullable_to_non_nullable
                  as List<CategoryAmount>,
        transactions: null == transactions
            ? _self.transactions
            : transactions // ignore: cast_nullable_to_non_nullable
                  as List<VehicleTransaction>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VehicleLedger].
extension VehicleLedgerPatterns on VehicleLedger {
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
    TResult Function(_VehicleLedger value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleLedger() when $default != null:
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
    TResult Function(_VehicleLedger value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedger():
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
    TResult? Function(_VehicleLedger value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedger() when $default != null:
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
      String vehicleId,
      String vehicleName,
      DateTime from,
      DateTime to,
      Decimal income,
      Decimal expenses,
      Decimal margin,
      List<CategoryAmount> expenseByCategory,
      List<VehicleTransaction> transactions,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleLedger() when $default != null:
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.from,
          _that.to,
          _that.income,
          _that.expenses,
          _that.margin,
          _that.expenseByCategory,
          _that.transactions,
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
      String vehicleId,
      String vehicleName,
      DateTime from,
      DateTime to,
      Decimal income,
      Decimal expenses,
      Decimal margin,
      List<CategoryAmount> expenseByCategory,
      List<VehicleTransaction> transactions,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedger():
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.from,
          _that.to,
          _that.income,
          _that.expenses,
          _that.margin,
          _that.expenseByCategory,
          _that.transactions,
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
      String vehicleId,
      String vehicleName,
      DateTime from,
      DateTime to,
      Decimal income,
      Decimal expenses,
      Decimal margin,
      List<CategoryAmount> expenseByCategory,
      List<VehicleTransaction> transactions,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleLedger() when $default != null:
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.from,
          _that.to,
          _that.income,
          _that.expenses,
          _that.margin,
          _that.expenseByCategory,
          _that.transactions,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VehicleLedger implements VehicleLedger {
  const _VehicleLedger({
    required this.vehicleId,
    required this.vehicleName,
    required this.from,
    required this.to,
    required this.income,
    required this.expenses,
    required this.margin,
    required final List<CategoryAmount> expenseByCategory,
    required final List<VehicleTransaction> transactions,
  }) : _expenseByCategory = expenseByCategory,
       _transactions = transactions;

  @override
  final String vehicleId;
  @override
  final String vehicleName;
  @override
  final DateTime from;
  @override
  final DateTime to;
  @override
  final Decimal income;
  @override
  final Decimal expenses;
  @override
  final Decimal margin;
  final List<CategoryAmount> _expenseByCategory;
  @override
  List<CategoryAmount> get expenseByCategory {
    if (_expenseByCategory is EqualUnmodifiableListView)
      return _expenseByCategory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expenseByCategory);
  }

  final List<VehicleTransaction> _transactions;
  @override
  List<VehicleTransaction> get transactions {
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transactions);
  }

  /// Create a copy of VehicleLedger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleLedgerCopyWith<_VehicleLedger> get copyWith =>
      __$VehicleLedgerCopyWithImpl<_VehicleLedger>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleLedger &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.vehicleName, vehicleName) ||
                other.vehicleName == vehicleName) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.expenses, expenses) ||
                other.expenses == expenses) &&
            (identical(other.margin, margin) || other.margin == margin) &&
            const DeepCollectionEquality().equals(
              other._expenseByCategory,
              _expenseByCategory,
            ) &&
            const DeepCollectionEquality().equals(
              other._transactions,
              _transactions,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    vehicleId,
    vehicleName,
    from,
    to,
    income,
    expenses,
    margin,
    const DeepCollectionEquality().hash(_expenseByCategory),
    const DeepCollectionEquality().hash(_transactions),
  );

  @override
  String toString() {
    return 'VehicleLedger(vehicleId: $vehicleId, vehicleName: $vehicleName, from: $from, to: $to, income: $income, expenses: $expenses, margin: $margin, expenseByCategory: $expenseByCategory, transactions: $transactions)';
  }
}

/// @nodoc
abstract mixin class _$VehicleLedgerCopyWith<$Res>
    implements $VehicleLedgerCopyWith<$Res> {
  factory _$VehicleLedgerCopyWith(
    _VehicleLedger value,
    $Res Function(_VehicleLedger) _then,
  ) = __$VehicleLedgerCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vehicleId,
    String vehicleName,
    DateTime from,
    DateTime to,
    Decimal income,
    Decimal expenses,
    Decimal margin,
    List<CategoryAmount> expenseByCategory,
    List<VehicleTransaction> transactions,
  });
}

/// @nodoc
class __$VehicleLedgerCopyWithImpl<$Res>
    implements _$VehicleLedgerCopyWith<$Res> {
  __$VehicleLedgerCopyWithImpl(this._self, this._then);

  final _VehicleLedger _self;
  final $Res Function(_VehicleLedger) _then;

  /// Create a copy of VehicleLedger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vehicleId = null,
    Object? vehicleName = null,
    Object? from = null,
    Object? to = null,
    Object? income = null,
    Object? expenses = null,
    Object? margin = null,
    Object? expenseByCategory = null,
    Object? transactions = null,
  }) {
    return _then(
      _VehicleLedger(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleName: null == vehicleName
            ? _self.vehicleName
            : vehicleName // ignore: cast_nullable_to_non_nullable
                  as String,
        from: null == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        to: null == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        income: null == income
            ? _self.income
            : income // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        expenses: null == expenses
            ? _self.expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        margin: null == margin
            ? _self.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        expenseByCategory: null == expenseByCategory
            ? _self._expenseByCategory
            : expenseByCategory // ignore: cast_nullable_to_non_nullable
                  as List<CategoryAmount>,
        transactions: null == transactions
            ? _self._transactions
            : transactions // ignore: cast_nullable_to_non_nullable
                  as List<VehicleTransaction>,
      ),
    );
  }
}
