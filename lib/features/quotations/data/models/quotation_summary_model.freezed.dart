// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationSummaryModel {
  String get id;
  String get quotationNumber;
  int get version;
  @QuotationKindConverter()
  QuotationKind get kind;
  String get title;
  @DateOnlyConverter()
  DateTime get quotationDate;
  @QuotationStatusConverter()
  QuotationStatus get status;
  @DecimalConverter()
  Decimal get grandTotal;
  @NullableUtcDateTimeConverter()
  DateTime? get approvedAtUtc;

  /// Create a copy of QuotationSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationSummaryModelCopyWith<QuotationSummaryModel> get copyWith =>
      _$QuotationSummaryModelCopyWithImpl<QuotationSummaryModel>(
        this as QuotationSummaryModel,
        _$identity,
      );

  /// Serializes this QuotationSummaryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationSummaryModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'QuotationSummaryModel(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $QuotationSummaryModelCopyWith<$Res> {
  factory $QuotationSummaryModelCopyWith(
    QuotationSummaryModel value,
    $Res Function(QuotationSummaryModel) _then,
  ) = _$QuotationSummaryModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String quotationNumber,
    int version,
    @QuotationKindConverter() QuotationKind kind,
    String title,
    @DateOnlyConverter() DateTime quotationDate,
    @QuotationStatusConverter() QuotationStatus status,
    @DecimalConverter() Decimal grandTotal,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
  });
}

/// @nodoc
class _$QuotationSummaryModelCopyWithImpl<$Res>
    implements $QuotationSummaryModelCopyWith<$Res> {
  _$QuotationSummaryModelCopyWithImpl(this._self, this._then);

  final QuotationSummaryModel _self;
  final $Res Function(QuotationSummaryModel) _then;

  /// Create a copy of QuotationSummaryModel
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

/// Adds pattern-matching-related methods to [QuotationSummaryModel].
extension QuotationSummaryModelPatterns on QuotationSummaryModel {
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
    TResult Function(_QuotationSummaryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationSummaryModel() when $default != null:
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
    TResult Function(_QuotationSummaryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummaryModel():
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
    TResult? Function(_QuotationSummaryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummaryModel() when $default != null:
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
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @QuotationStatusConverter() QuotationStatus status,
      @DecimalConverter() Decimal grandTotal,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationSummaryModel() when $default != null:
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
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @QuotationStatusConverter() QuotationStatus status,
      @DecimalConverter() Decimal grandTotal,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummaryModel():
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
      @QuotationKindConverter() QuotationKind kind,
      String title,
      @DateOnlyConverter() DateTime quotationDate,
      @QuotationStatusConverter() QuotationStatus status,
      @DecimalConverter() Decimal grandTotal,
      @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationSummaryModel() when $default != null:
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
@JsonSerializable()
class _QuotationSummaryModel extends QuotationSummaryModel {
  const _QuotationSummaryModel({
    required this.id,
    required this.quotationNumber,
    required this.version,
    @QuotationKindConverter() required this.kind,
    required this.title,
    @DateOnlyConverter() required this.quotationDate,
    @QuotationStatusConverter() required this.status,
    @DecimalConverter() required this.grandTotal,
    @NullableUtcDateTimeConverter() required this.approvedAtUtc,
  }) : super._();
  factory _QuotationSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationSummaryModelFromJson(json);

  @override
  final String id;
  @override
  final String quotationNumber;
  @override
  final int version;
  @override
  @QuotationKindConverter()
  final QuotationKind kind;
  @override
  final String title;
  @override
  @DateOnlyConverter()
  final DateTime quotationDate;
  @override
  @QuotationStatusConverter()
  final QuotationStatus status;
  @override
  @DecimalConverter()
  final Decimal grandTotal;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? approvedAtUtc;

  /// Create a copy of QuotationSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationSummaryModelCopyWith<_QuotationSummaryModel> get copyWith =>
      __$QuotationSummaryModelCopyWithImpl<_QuotationSummaryModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationSummaryModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationSummaryModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'QuotationSummaryModel(id: $id, quotationNumber: $quotationNumber, version: $version, kind: $kind, title: $title, quotationDate: $quotationDate, status: $status, grandTotal: $grandTotal, approvedAtUtc: $approvedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$QuotationSummaryModelCopyWith<$Res>
    implements $QuotationSummaryModelCopyWith<$Res> {
  factory _$QuotationSummaryModelCopyWith(
    _QuotationSummaryModel value,
    $Res Function(_QuotationSummaryModel) _then,
  ) = __$QuotationSummaryModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String quotationNumber,
    int version,
    @QuotationKindConverter() QuotationKind kind,
    String title,
    @DateOnlyConverter() DateTime quotationDate,
    @QuotationStatusConverter() QuotationStatus status,
    @DecimalConverter() Decimal grandTotal,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
  });
}

/// @nodoc
class __$QuotationSummaryModelCopyWithImpl<$Res>
    implements _$QuotationSummaryModelCopyWith<$Res> {
  __$QuotationSummaryModelCopyWithImpl(this._self, this._then);

  final _QuotationSummaryModel _self;
  final $Res Function(_QuotationSummaryModel) _then;

  /// Create a copy of QuotationSummaryModel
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
      _QuotationSummaryModel(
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
