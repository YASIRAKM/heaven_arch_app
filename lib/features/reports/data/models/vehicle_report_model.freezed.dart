// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VehicleReportModel {
  ReportMetaModel get meta;
  List<VehicleReportRowModel> get rows;
  @DecimalConverter()
  Decimal get totalIncome;
  @DecimalConverter()
  Decimal get totalExpenses;
  @DecimalConverter()
  Decimal get totalMargin;

  /// Create a copy of VehicleReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleReportModelCopyWith<VehicleReportModel> get copyWith =>
      _$VehicleReportModelCopyWithImpl<VehicleReportModel>(
        this as VehicleReportModel,
        _$identity,
      );

  /// Serializes this VehicleReportModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other.rows, rows) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.totalMargin, totalMargin) ||
                other.totalMargin == totalMargin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    const DeepCollectionEquality().hash(rows),
    totalIncome,
    totalExpenses,
    totalMargin,
  );

  @override
  String toString() {
    return 'VehicleReportModel(meta: $meta, rows: $rows, totalIncome: $totalIncome, totalExpenses: $totalExpenses, totalMargin: $totalMargin)';
  }
}

/// @nodoc
abstract mixin class $VehicleReportModelCopyWith<$Res> {
  factory $VehicleReportModelCopyWith(
    VehicleReportModel value,
    $Res Function(VehicleReportModel) _then,
  ) = _$VehicleReportModelCopyWithImpl;
  @useResult
  $Res call({
    ReportMetaModel meta,
    List<VehicleReportRowModel> rows,
    @DecimalConverter() Decimal totalIncome,
    @DecimalConverter() Decimal totalExpenses,
    @DecimalConverter() Decimal totalMargin,
  });

  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$VehicleReportModelCopyWithImpl<$Res>
    implements $VehicleReportModelCopyWith<$Res> {
  _$VehicleReportModelCopyWithImpl(this._self, this._then);

  final VehicleReportModel _self;
  final $Res Function(VehicleReportModel) _then;

  /// Create a copy of VehicleReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? rows = null,
    Object? totalIncome = null,
    Object? totalExpenses = null,
    Object? totalMargin = null,
  }) {
    return _then(
      _self.copyWith(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        rows: null == rows
            ? _self.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<VehicleReportRowModel>,
        totalIncome: null == totalIncome
            ? _self.totalIncome
            : totalIncome // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMargin: null == totalMargin
            ? _self.totalMargin
            : totalMargin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }

  /// Create a copy of VehicleReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportMetaModelCopyWith<$Res> get meta {
    return $ReportMetaModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [VehicleReportModel].
extension VehicleReportModelPatterns on VehicleReportModel {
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
    TResult Function(_VehicleReportModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleReportModel() when $default != null:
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
    TResult Function(_VehicleReportModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportModel():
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
    TResult? Function(_VehicleReportModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportModel() when $default != null:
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
      List<VehicleReportRowModel> rows,
      @DecimalConverter() Decimal totalIncome,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal totalMargin,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleReportModel() when $default != null:
        return $default(
          _that.meta,
          _that.rows,
          _that.totalIncome,
          _that.totalExpenses,
          _that.totalMargin,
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
      List<VehicleReportRowModel> rows,
      @DecimalConverter() Decimal totalIncome,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal totalMargin,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportModel():
        return $default(
          _that.meta,
          _that.rows,
          _that.totalIncome,
          _that.totalExpenses,
          _that.totalMargin,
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
      List<VehicleReportRowModel> rows,
      @DecimalConverter() Decimal totalIncome,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal totalMargin,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportModel() when $default != null:
        return $default(
          _that.meta,
          _that.rows,
          _that.totalIncome,
          _that.totalExpenses,
          _that.totalMargin,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VehicleReportModel extends VehicleReportModel {
  const _VehicleReportModel({
    required this.meta,
    required final List<VehicleReportRowModel> rows,
    @DecimalConverter() required this.totalIncome,
    @DecimalConverter() required this.totalExpenses,
    @DecimalConverter() required this.totalMargin,
  }) : _rows = rows,
       super._();
  factory _VehicleReportModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleReportModelFromJson(json);

  @override
  final ReportMetaModel meta;
  final List<VehicleReportRowModel> _rows;
  @override
  List<VehicleReportRowModel> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  @DecimalConverter()
  final Decimal totalIncome;
  @override
  @DecimalConverter()
  final Decimal totalExpenses;
  @override
  @DecimalConverter()
  final Decimal totalMargin;

  /// Create a copy of VehicleReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleReportModelCopyWith<_VehicleReportModel> get copyWith =>
      __$VehicleReportModelCopyWithImpl<_VehicleReportModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VehicleReportModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleReportModel &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.totalMargin, totalMargin) ||
                other.totalMargin == totalMargin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    const DeepCollectionEquality().hash(_rows),
    totalIncome,
    totalExpenses,
    totalMargin,
  );

  @override
  String toString() {
    return 'VehicleReportModel(meta: $meta, rows: $rows, totalIncome: $totalIncome, totalExpenses: $totalExpenses, totalMargin: $totalMargin)';
  }
}

/// @nodoc
abstract mixin class _$VehicleReportModelCopyWith<$Res>
    implements $VehicleReportModelCopyWith<$Res> {
  factory _$VehicleReportModelCopyWith(
    _VehicleReportModel value,
    $Res Function(_VehicleReportModel) _then,
  ) = __$VehicleReportModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    ReportMetaModel meta,
    List<VehicleReportRowModel> rows,
    @DecimalConverter() Decimal totalIncome,
    @DecimalConverter() Decimal totalExpenses,
    @DecimalConverter() Decimal totalMargin,
  });

  @override
  $ReportMetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$VehicleReportModelCopyWithImpl<$Res>
    implements _$VehicleReportModelCopyWith<$Res> {
  __$VehicleReportModelCopyWithImpl(this._self, this._then);

  final _VehicleReportModel _self;
  final $Res Function(_VehicleReportModel) _then;

  /// Create a copy of VehicleReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? meta = null,
    Object? rows = null,
    Object? totalIncome = null,
    Object? totalExpenses = null,
    Object? totalMargin = null,
  }) {
    return _then(
      _VehicleReportModel(
        meta: null == meta
            ? _self.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as ReportMetaModel,
        rows: null == rows
            ? _self._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<VehicleReportRowModel>,
        totalIncome: null == totalIncome
            ? _self.totalIncome
            : totalIncome // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        totalMargin: null == totalMargin
            ? _self.totalMargin
            : totalMargin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }

  /// Create a copy of VehicleReportModel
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
mixin _$VehicleReportRowModel {
  String get vehicleId;
  String get vehicleName;
  String get registrationNumber;
  @DecimalConverter()
  Decimal get income;
  Map<String, Object?> get expenses;
  @DecimalConverter()
  Decimal get totalExpenses;
  @DecimalConverter()
  Decimal get margin;

  /// Create a copy of VehicleReportRowModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VehicleReportRowModelCopyWith<VehicleReportRowModel> get copyWith =>
      _$VehicleReportRowModelCopyWithImpl<VehicleReportRowModel>(
        this as VehicleReportRowModel,
        _$identity,
      );

  /// Serializes this VehicleReportRowModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VehicleReportRowModel &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.vehicleName, vehicleName) ||
                other.vehicleName == vehicleName) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.income, income) || other.income == income) &&
            const DeepCollectionEquality().equals(other.expenses, expenses) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.margin, margin) || other.margin == margin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    vehicleId,
    vehicleName,
    registrationNumber,
    income,
    const DeepCollectionEquality().hash(expenses),
    totalExpenses,
    margin,
  );

  @override
  String toString() {
    return 'VehicleReportRowModel(vehicleId: $vehicleId, vehicleName: $vehicleName, registrationNumber: $registrationNumber, income: $income, expenses: $expenses, totalExpenses: $totalExpenses, margin: $margin)';
  }
}

/// @nodoc
abstract mixin class $VehicleReportRowModelCopyWith<$Res> {
  factory $VehicleReportRowModelCopyWith(
    VehicleReportRowModel value,
    $Res Function(VehicleReportRowModel) _then,
  ) = _$VehicleReportRowModelCopyWithImpl;
  @useResult
  $Res call({
    String vehicleId,
    String vehicleName,
    String registrationNumber,
    @DecimalConverter() Decimal income,
    Map<String, Object?> expenses,
    @DecimalConverter() Decimal totalExpenses,
    @DecimalConverter() Decimal margin,
  });
}

/// @nodoc
class _$VehicleReportRowModelCopyWithImpl<$Res>
    implements $VehicleReportRowModelCopyWith<$Res> {
  _$VehicleReportRowModelCopyWithImpl(this._self, this._then);

  final VehicleReportRowModel _self;
  final $Res Function(VehicleReportRowModel) _then;

  /// Create a copy of VehicleReportRowModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vehicleId = null,
    Object? vehicleName = null,
    Object? registrationNumber = null,
    Object? income = null,
    Object? expenses = null,
    Object? totalExpenses = null,
    Object? margin = null,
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
        registrationNumber: null == registrationNumber
            ? _self.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        income: null == income
            ? _self.income
            : income // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        expenses: null == expenses
            ? _self.expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        margin: null == margin
            ? _self.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VehicleReportRowModel].
extension VehicleReportRowModelPatterns on VehicleReportRowModel {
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
    TResult Function(_VehicleReportRowModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleReportRowModel() when $default != null:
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
    TResult Function(_VehicleReportRowModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportRowModel():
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
    TResult? Function(_VehicleReportRowModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportRowModel() when $default != null:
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
      String registrationNumber,
      @DecimalConverter() Decimal income,
      Map<String, Object?> expenses,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal margin,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VehicleReportRowModel() when $default != null:
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.registrationNumber,
          _that.income,
          _that.expenses,
          _that.totalExpenses,
          _that.margin,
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
      String registrationNumber,
      @DecimalConverter() Decimal income,
      Map<String, Object?> expenses,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal margin,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportRowModel():
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.registrationNumber,
          _that.income,
          _that.expenses,
          _that.totalExpenses,
          _that.margin,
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
      String registrationNumber,
      @DecimalConverter() Decimal income,
      Map<String, Object?> expenses,
      @DecimalConverter() Decimal totalExpenses,
      @DecimalConverter() Decimal margin,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VehicleReportRowModel() when $default != null:
        return $default(
          _that.vehicleId,
          _that.vehicleName,
          _that.registrationNumber,
          _that.income,
          _that.expenses,
          _that.totalExpenses,
          _that.margin,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VehicleReportRowModel extends VehicleReportRowModel {
  const _VehicleReportRowModel({
    required this.vehicleId,
    required this.vehicleName,
    required this.registrationNumber,
    @DecimalConverter() required this.income,
    required final Map<String, Object?> expenses,
    @DecimalConverter() required this.totalExpenses,
    @DecimalConverter() required this.margin,
  }) : _expenses = expenses,
       super._();
  factory _VehicleReportRowModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleReportRowModelFromJson(json);

  @override
  final String vehicleId;
  @override
  final String vehicleName;
  @override
  final String registrationNumber;
  @override
  @DecimalConverter()
  final Decimal income;
  final Map<String, Object?> _expenses;
  @override
  Map<String, Object?> get expenses {
    if (_expenses is EqualUnmodifiableMapView) return _expenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_expenses);
  }

  @override
  @DecimalConverter()
  final Decimal totalExpenses;
  @override
  @DecimalConverter()
  final Decimal margin;

  /// Create a copy of VehicleReportRowModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VehicleReportRowModelCopyWith<_VehicleReportRowModel> get copyWith =>
      __$VehicleReportRowModelCopyWithImpl<_VehicleReportRowModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VehicleReportRowModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VehicleReportRowModel &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.vehicleName, vehicleName) ||
                other.vehicleName == vehicleName) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.income, income) || other.income == income) &&
            const DeepCollectionEquality().equals(other._expenses, _expenses) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.margin, margin) || other.margin == margin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    vehicleId,
    vehicleName,
    registrationNumber,
    income,
    const DeepCollectionEquality().hash(_expenses),
    totalExpenses,
    margin,
  );

  @override
  String toString() {
    return 'VehicleReportRowModel(vehicleId: $vehicleId, vehicleName: $vehicleName, registrationNumber: $registrationNumber, income: $income, expenses: $expenses, totalExpenses: $totalExpenses, margin: $margin)';
  }
}

/// @nodoc
abstract mixin class _$VehicleReportRowModelCopyWith<$Res>
    implements $VehicleReportRowModelCopyWith<$Res> {
  factory _$VehicleReportRowModelCopyWith(
    _VehicleReportRowModel value,
    $Res Function(_VehicleReportRowModel) _then,
  ) = __$VehicleReportRowModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String vehicleId,
    String vehicleName,
    String registrationNumber,
    @DecimalConverter() Decimal income,
    Map<String, Object?> expenses,
    @DecimalConverter() Decimal totalExpenses,
    @DecimalConverter() Decimal margin,
  });
}

/// @nodoc
class __$VehicleReportRowModelCopyWithImpl<$Res>
    implements _$VehicleReportRowModelCopyWith<$Res> {
  __$VehicleReportRowModelCopyWithImpl(this._self, this._then);

  final _VehicleReportRowModel _self;
  final $Res Function(_VehicleReportRowModel) _then;

  /// Create a copy of VehicleReportRowModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vehicleId = null,
    Object? vehicleName = null,
    Object? registrationNumber = null,
    Object? income = null,
    Object? expenses = null,
    Object? totalExpenses = null,
    Object? margin = null,
  }) {
    return _then(
      _VehicleReportRowModel(
        vehicleId: null == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleName: null == vehicleName
            ? _self.vehicleName
            : vehicleName // ignore: cast_nullable_to_non_nullable
                  as String,
        registrationNumber: null == registrationNumber
            ? _self.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        income: null == income
            ? _self.income
            : income // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        expenses: null == expenses
            ? _self._expenses
            : expenses // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        totalExpenses: null == totalExpenses
            ? _self.totalExpenses
            : totalExpenses // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        margin: null == margin
            ? _self.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as Decimal,
      ),
    );
  }
}
