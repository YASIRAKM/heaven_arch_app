// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CaptureDraftModel {
  String? get vendorId;
  String? get vendorName;
  String? get projectId;
  String? get billNumber;
  @NullableDateOnlyConverter()
  DateTime? get date;
  String? get category;
  @DecimalConverter()
  Decimal get freight;
  @DecimalConverter()
  Decimal get loading;
  @DecimalConverter()
  Decimal get otherCharges;
  @DecimalConverter()
  Decimal get otherAdjustment;
  @DecimalConverter()
  Decimal get rounding;
  List<CaptureDraftLineModel> get lines;
  String? get expenseKind;
  String? get expenseName;
  @NullableDecimalConverter()
  Decimal? get amount;
  String? get notes;

  /// Create a copy of CaptureDraftModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CaptureDraftModelCopyWith<CaptureDraftModel> get copyWith =>
      _$CaptureDraftModelCopyWithImpl<CaptureDraftModel>(
        this as CaptureDraftModel,
        _$identity,
      );

  /// Serializes this CaptureDraftModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CaptureDraftModel &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            const DeepCollectionEquality().equals(other.lines, lines) &&
            (identical(other.expenseKind, expenseKind) ||
                other.expenseKind == expenseKind) &&
            (identical(other.expenseName, expenseName) ||
                other.expenseName == expenseName) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    vendorId,
    vendorName,
    projectId,
    billNumber,
    date,
    category,
    freight,
    loading,
    otherCharges,
    otherAdjustment,
    rounding,
    const DeepCollectionEquality().hash(lines),
    expenseKind,
    expenseName,
    amount,
    notes,
  );

  @override
  String toString() {
    return 'CaptureDraftModel(vendorId: $vendorId, vendorName: $vendorName, projectId: $projectId, billNumber: $billNumber, date: $date, category: $category, freight: $freight, loading: $loading, otherCharges: $otherCharges, otherAdjustment: $otherAdjustment, rounding: $rounding, lines: $lines, expenseKind: $expenseKind, expenseName: $expenseName, amount: $amount, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $CaptureDraftModelCopyWith<$Res> {
  factory $CaptureDraftModelCopyWith(
    CaptureDraftModel value,
    $Res Function(CaptureDraftModel) _then,
  ) = _$CaptureDraftModelCopyWithImpl;
  @useResult
  $Res call({
    String? vendorId,
    String? vendorName,
    String? projectId,
    String? billNumber,
    @NullableDateOnlyConverter() DateTime? date,
    String? category,
    @DecimalConverter() Decimal freight,
    @DecimalConverter() Decimal loading,
    @DecimalConverter() Decimal otherCharges,
    @DecimalConverter() Decimal otherAdjustment,
    @DecimalConverter() Decimal rounding,
    List<CaptureDraftLineModel> lines,
    String? expenseKind,
    String? expenseName,
    @NullableDecimalConverter() Decimal? amount,
    String? notes,
  });
}

/// @nodoc
class _$CaptureDraftModelCopyWithImpl<$Res>
    implements $CaptureDraftModelCopyWith<$Res> {
  _$CaptureDraftModelCopyWithImpl(this._self, this._then);

  final CaptureDraftModel _self;
  final $Res Function(CaptureDraftModel) _then;

  /// Create a copy of CaptureDraftModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vendorId = freezed,
    Object? vendorName = freezed,
    Object? projectId = freezed,
    Object? billNumber = freezed,
    Object? date = freezed,
    Object? category = freezed,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? lines = null,
    Object? expenseKind = freezed,
    Object? expenseName = freezed,
    Object? amount = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorName: freezed == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        billNumber: freezed == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        otherAdjustment: null == otherAdjustment
            ? _self.otherAdjustment
            : otherAdjustment // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rounding: null == rounding
            ? _self.rounding
            : rounding // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<CaptureDraftLineModel>,
        expenseKind: freezed == expenseKind
            ? _self.expenseKind
            : expenseKind // ignore: cast_nullable_to_non_nullable
                  as String?,
        expenseName: freezed == expenseName
            ? _self.expenseName
            : expenseName // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CaptureDraftModel].
extension CaptureDraftModelPatterns on CaptureDraftModel {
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
    TResult Function(_CaptureDraftModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftModel() when $default != null:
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
    TResult Function(_CaptureDraftModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftModel():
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
    TResult? Function(_CaptureDraftModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftModel() when $default != null:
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
      String? vendorId,
      String? vendorName,
      String? projectId,
      String? billNumber,
      @NullableDateOnlyConverter() DateTime? date,
      String? category,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      List<CaptureDraftLineModel> lines,
      String? expenseKind,
      String? expenseName,
      @NullableDecimalConverter() Decimal? amount,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftModel() when $default != null:
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.projectId,
          _that.billNumber,
          _that.date,
          _that.category,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.lines,
          _that.expenseKind,
          _that.expenseName,
          _that.amount,
          _that.notes,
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
      String? vendorId,
      String? vendorName,
      String? projectId,
      String? billNumber,
      @NullableDateOnlyConverter() DateTime? date,
      String? category,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      List<CaptureDraftLineModel> lines,
      String? expenseKind,
      String? expenseName,
      @NullableDecimalConverter() Decimal? amount,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftModel():
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.projectId,
          _that.billNumber,
          _that.date,
          _that.category,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.lines,
          _that.expenseKind,
          _that.expenseName,
          _that.amount,
          _that.notes,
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
      String? vendorId,
      String? vendorName,
      String? projectId,
      String? billNumber,
      @NullableDateOnlyConverter() DateTime? date,
      String? category,
      @DecimalConverter() Decimal freight,
      @DecimalConverter() Decimal loading,
      @DecimalConverter() Decimal otherCharges,
      @DecimalConverter() Decimal otherAdjustment,
      @DecimalConverter() Decimal rounding,
      List<CaptureDraftLineModel> lines,
      String? expenseKind,
      String? expenseName,
      @NullableDecimalConverter() Decimal? amount,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CaptureDraftModel() when $default != null:
        return $default(
          _that.vendorId,
          _that.vendorName,
          _that.projectId,
          _that.billNumber,
          _that.date,
          _that.category,
          _that.freight,
          _that.loading,
          _that.otherCharges,
          _that.otherAdjustment,
          _that.rounding,
          _that.lines,
          _that.expenseKind,
          _that.expenseName,
          _that.amount,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CaptureDraftModel extends CaptureDraftModel {
  const _CaptureDraftModel({
    required this.vendorId,
    required this.vendorName,
    required this.projectId,
    required this.billNumber,
    @NullableDateOnlyConverter() required this.date,
    required this.category,
    @DecimalConverter() required this.freight,
    @DecimalConverter() required this.loading,
    @DecimalConverter() required this.otherCharges,
    @DecimalConverter() required this.otherAdjustment,
    @DecimalConverter() required this.rounding,
    required final List<CaptureDraftLineModel> lines,
    required this.expenseKind,
    required this.expenseName,
    @NullableDecimalConverter() required this.amount,
    required this.notes,
  }) : _lines = lines,
       super._();
  factory _CaptureDraftModel.fromJson(Map<String, dynamic> json) =>
      _$CaptureDraftModelFromJson(json);

  @override
  final String? vendorId;
  @override
  final String? vendorName;
  @override
  final String? projectId;
  @override
  final String? billNumber;
  @override
  @NullableDateOnlyConverter()
  final DateTime? date;
  @override
  final String? category;
  @override
  @DecimalConverter()
  final Decimal freight;
  @override
  @DecimalConverter()
  final Decimal loading;
  @override
  @DecimalConverter()
  final Decimal otherCharges;
  @override
  @DecimalConverter()
  final Decimal otherAdjustment;
  @override
  @DecimalConverter()
  final Decimal rounding;
  final List<CaptureDraftLineModel> _lines;
  @override
  List<CaptureDraftLineModel> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  final String? expenseKind;
  @override
  final String? expenseName;
  @override
  @NullableDecimalConverter()
  final Decimal? amount;
  @override
  final String? notes;

  /// Create a copy of CaptureDraftModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CaptureDraftModelCopyWith<_CaptureDraftModel> get copyWith =>
      __$CaptureDraftModelCopyWithImpl<_CaptureDraftModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CaptureDraftModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CaptureDraftModel &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.billNumber, billNumber) ||
                other.billNumber == billNumber) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.freight, freight) || other.freight == freight) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.otherCharges, otherCharges) ||
                other.otherCharges == otherCharges) &&
            (identical(other.otherAdjustment, otherAdjustment) ||
                other.otherAdjustment == otherAdjustment) &&
            (identical(other.rounding, rounding) ||
                other.rounding == rounding) &&
            const DeepCollectionEquality().equals(other._lines, _lines) &&
            (identical(other.expenseKind, expenseKind) ||
                other.expenseKind == expenseKind) &&
            (identical(other.expenseName, expenseName) ||
                other.expenseName == expenseName) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    vendorId,
    vendorName,
    projectId,
    billNumber,
    date,
    category,
    freight,
    loading,
    otherCharges,
    otherAdjustment,
    rounding,
    const DeepCollectionEquality().hash(_lines),
    expenseKind,
    expenseName,
    amount,
    notes,
  );

  @override
  String toString() {
    return 'CaptureDraftModel(vendorId: $vendorId, vendorName: $vendorName, projectId: $projectId, billNumber: $billNumber, date: $date, category: $category, freight: $freight, loading: $loading, otherCharges: $otherCharges, otherAdjustment: $otherAdjustment, rounding: $rounding, lines: $lines, expenseKind: $expenseKind, expenseName: $expenseName, amount: $amount, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$CaptureDraftModelCopyWith<$Res>
    implements $CaptureDraftModelCopyWith<$Res> {
  factory _$CaptureDraftModelCopyWith(
    _CaptureDraftModel value,
    $Res Function(_CaptureDraftModel) _then,
  ) = __$CaptureDraftModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String? vendorId,
    String? vendorName,
    String? projectId,
    String? billNumber,
    @NullableDateOnlyConverter() DateTime? date,
    String? category,
    @DecimalConverter() Decimal freight,
    @DecimalConverter() Decimal loading,
    @DecimalConverter() Decimal otherCharges,
    @DecimalConverter() Decimal otherAdjustment,
    @DecimalConverter() Decimal rounding,
    List<CaptureDraftLineModel> lines,
    String? expenseKind,
    String? expenseName,
    @NullableDecimalConverter() Decimal? amount,
    String? notes,
  });
}

/// @nodoc
class __$CaptureDraftModelCopyWithImpl<$Res>
    implements _$CaptureDraftModelCopyWith<$Res> {
  __$CaptureDraftModelCopyWithImpl(this._self, this._then);

  final _CaptureDraftModel _self;
  final $Res Function(_CaptureDraftModel) _then;

  /// Create a copy of CaptureDraftModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? vendorId = freezed,
    Object? vendorName = freezed,
    Object? projectId = freezed,
    Object? billNumber = freezed,
    Object? date = freezed,
    Object? category = freezed,
    Object? freight = null,
    Object? loading = null,
    Object? otherCharges = null,
    Object? otherAdjustment = null,
    Object? rounding = null,
    Object? lines = null,
    Object? expenseKind = freezed,
    Object? expenseName = freezed,
    Object? amount = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _CaptureDraftModel(
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorName: freezed == vendorName
            ? _self.vendorName
            : vendorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        billNumber: freezed == billNumber
            ? _self.billNumber
            : billNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        otherAdjustment: null == otherAdjustment
            ? _self.otherAdjustment
            : otherAdjustment // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        rounding: null == rounding
            ? _self.rounding
            : rounding // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<CaptureDraftLineModel>,
        expenseKind: freezed == expenseKind
            ? _self.expenseKind
            : expenseKind // ignore: cast_nullable_to_non_nullable
                  as String?,
        expenseName: freezed == expenseName
            ? _self.expenseName
            : expenseName // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
