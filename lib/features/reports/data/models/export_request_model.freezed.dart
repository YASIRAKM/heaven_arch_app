// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportRequestModel {
  String get reportType;
  String get format;
  @NullableDateOnlyConverter()
  DateTime? get from;
  @NullableDateOnlyConverter()
  DateTime? get to;
  String? get projectId;
  String? get vendorId;
  String? get employeeId;
  String? get vehicleId;
  String? get accountId;
  String? get quotationId;
  String? get settlementId;
  String? get payrollRunId;
  bool get includeAttachments;

  /// Create a copy of ExportRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExportRequestModelCopyWith<ExportRequestModel> get copyWith =>
      _$ExportRequestModelCopyWithImpl<ExportRequestModel>(
        this as ExportRequestModel,
        _$identity,
      );

  /// Serializes this ExportRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExportRequestModel &&
            (identical(other.reportType, reportType) ||
                other.reportType == reportType) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.quotationId, quotationId) ||
                other.quotationId == quotationId) &&
            (identical(other.settlementId, settlementId) ||
                other.settlementId == settlementId) &&
            (identical(other.payrollRunId, payrollRunId) ||
                other.payrollRunId == payrollRunId) &&
            (identical(other.includeAttachments, includeAttachments) ||
                other.includeAttachments == includeAttachments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    reportType,
    format,
    from,
    to,
    projectId,
    vendorId,
    employeeId,
    vehicleId,
    accountId,
    quotationId,
    settlementId,
    payrollRunId,
    includeAttachments,
  );

  @override
  String toString() {
    return 'ExportRequestModel(reportType: $reportType, format: $format, from: $from, to: $to, projectId: $projectId, vendorId: $vendorId, employeeId: $employeeId, vehicleId: $vehicleId, accountId: $accountId, quotationId: $quotationId, settlementId: $settlementId, payrollRunId: $payrollRunId, includeAttachments: $includeAttachments)';
  }
}

/// @nodoc
abstract mixin class $ExportRequestModelCopyWith<$Res> {
  factory $ExportRequestModelCopyWith(
    ExportRequestModel value,
    $Res Function(ExportRequestModel) _then,
  ) = _$ExportRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String reportType,
    String format,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    String? quotationId,
    String? settlementId,
    String? payrollRunId,
    bool includeAttachments,
  });
}

/// @nodoc
class _$ExportRequestModelCopyWithImpl<$Res>
    implements $ExportRequestModelCopyWith<$Res> {
  _$ExportRequestModelCopyWithImpl(this._self, this._then);

  final ExportRequestModel _self;
  final $Res Function(ExportRequestModel) _then;

  /// Create a copy of ExportRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reportType = null,
    Object? format = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? employeeId = freezed,
    Object? vehicleId = freezed,
    Object? accountId = freezed,
    Object? quotationId = freezed,
    Object? settlementId = freezed,
    Object? payrollRunId = freezed,
    Object? includeAttachments = null,
  }) {
    return _then(
      _self.copyWith(
        reportType: null == reportType
            ? _self.reportType
            : reportType // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _self.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        quotationId: freezed == quotationId
            ? _self.quotationId
            : quotationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        settlementId: freezed == settlementId
            ? _self.settlementId
            : settlementId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payrollRunId: freezed == payrollRunId
            ? _self.payrollRunId
            : payrollRunId // ignore: cast_nullable_to_non_nullable
                  as String?,
        includeAttachments: null == includeAttachments
            ? _self.includeAttachments
            : includeAttachments // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ExportRequestModel].
extension ExportRequestModelPatterns on ExportRequestModel {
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
    TResult Function(_ExportRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportRequestModel() when $default != null:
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
    TResult Function(_ExportRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportRequestModel():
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
    TResult? Function(_ExportRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportRequestModel() when $default != null:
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
      String reportType,
      String format,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
      String? quotationId,
      String? settlementId,
      String? payrollRunId,
      bool includeAttachments,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportRequestModel() when $default != null:
        return $default(
          _that.reportType,
          _that.format,
          _that.from,
          _that.to,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
          _that.quotationId,
          _that.settlementId,
          _that.payrollRunId,
          _that.includeAttachments,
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
      String reportType,
      String format,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
      String? quotationId,
      String? settlementId,
      String? payrollRunId,
      bool includeAttachments,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportRequestModel():
        return $default(
          _that.reportType,
          _that.format,
          _that.from,
          _that.to,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
          _that.quotationId,
          _that.settlementId,
          _that.payrollRunId,
          _that.includeAttachments,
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
      String reportType,
      String format,
      @NullableDateOnlyConverter() DateTime? from,
      @NullableDateOnlyConverter() DateTime? to,
      String? projectId,
      String? vendorId,
      String? employeeId,
      String? vehicleId,
      String? accountId,
      String? quotationId,
      String? settlementId,
      String? payrollRunId,
      bool includeAttachments,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportRequestModel() when $default != null:
        return $default(
          _that.reportType,
          _that.format,
          _that.from,
          _that.to,
          _that.projectId,
          _that.vendorId,
          _that.employeeId,
          _that.vehicleId,
          _that.accountId,
          _that.quotationId,
          _that.settlementId,
          _that.payrollRunId,
          _that.includeAttachments,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ExportRequestModel implements ExportRequestModel {
  const _ExportRequestModel({
    required this.reportType,
    required this.format,
    @NullableDateOnlyConverter() this.from,
    @NullableDateOnlyConverter() this.to,
    this.projectId,
    this.vendorId,
    this.employeeId,
    this.vehicleId,
    this.accountId,
    this.quotationId,
    this.settlementId,
    this.payrollRunId,
    this.includeAttachments = false,
  });
  factory _ExportRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ExportRequestModelFromJson(json);

  @override
  final String reportType;
  @override
  final String format;
  @override
  @NullableDateOnlyConverter()
  final DateTime? from;
  @override
  @NullableDateOnlyConverter()
  final DateTime? to;
  @override
  final String? projectId;
  @override
  final String? vendorId;
  @override
  final String? employeeId;
  @override
  final String? vehicleId;
  @override
  final String? accountId;
  @override
  final String? quotationId;
  @override
  final String? settlementId;
  @override
  final String? payrollRunId;
  @override
  @JsonKey()
  final bool includeAttachments;

  /// Create a copy of ExportRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExportRequestModelCopyWith<_ExportRequestModel> get copyWith =>
      __$ExportRequestModelCopyWithImpl<_ExportRequestModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ExportRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExportRequestModel &&
            (identical(other.reportType, reportType) ||
                other.reportType == reportType) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.quotationId, quotationId) ||
                other.quotationId == quotationId) &&
            (identical(other.settlementId, settlementId) ||
                other.settlementId == settlementId) &&
            (identical(other.payrollRunId, payrollRunId) ||
                other.payrollRunId == payrollRunId) &&
            (identical(other.includeAttachments, includeAttachments) ||
                other.includeAttachments == includeAttachments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    reportType,
    format,
    from,
    to,
    projectId,
    vendorId,
    employeeId,
    vehicleId,
    accountId,
    quotationId,
    settlementId,
    payrollRunId,
    includeAttachments,
  );

  @override
  String toString() {
    return 'ExportRequestModel(reportType: $reportType, format: $format, from: $from, to: $to, projectId: $projectId, vendorId: $vendorId, employeeId: $employeeId, vehicleId: $vehicleId, accountId: $accountId, quotationId: $quotationId, settlementId: $settlementId, payrollRunId: $payrollRunId, includeAttachments: $includeAttachments)';
  }
}

/// @nodoc
abstract mixin class _$ExportRequestModelCopyWith<$Res>
    implements $ExportRequestModelCopyWith<$Res> {
  factory _$ExportRequestModelCopyWith(
    _ExportRequestModel value,
    $Res Function(_ExportRequestModel) _then,
  ) = __$ExportRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String reportType,
    String format,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    String? quotationId,
    String? settlementId,
    String? payrollRunId,
    bool includeAttachments,
  });
}

/// @nodoc
class __$ExportRequestModelCopyWithImpl<$Res>
    implements _$ExportRequestModelCopyWith<$Res> {
  __$ExportRequestModelCopyWithImpl(this._self, this._then);

  final _ExportRequestModel _self;
  final $Res Function(_ExportRequestModel) _then;

  /// Create a copy of ExportRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? reportType = null,
    Object? format = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? projectId = freezed,
    Object? vendorId = freezed,
    Object? employeeId = freezed,
    Object? vehicleId = freezed,
    Object? accountId = freezed,
    Object? quotationId = freezed,
    Object? settlementId = freezed,
    Object? payrollRunId = freezed,
    Object? includeAttachments = null,
  }) {
    return _then(
      _ExportRequestModel(
        reportType: null == reportType
            ? _self.reportType
            : reportType // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _self.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        from: freezed == from
            ? _self.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _self.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        projectId: freezed == projectId
            ? _self.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendorId: freezed == vendorId
            ? _self.vendorId
            : vendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _self.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: freezed == vehicleId
            ? _self.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: freezed == accountId
            ? _self.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        quotationId: freezed == quotationId
            ? _self.quotationId
            : quotationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        settlementId: freezed == settlementId
            ? _self.settlementId
            : settlementId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payrollRunId: freezed == payrollRunId
            ? _self.payrollRunId
            : payrollRunId // ignore: cast_nullable_to_non_nullable
                  as String?,
        includeAttachments: null == includeAttachments
            ? _self.includeAttachments
            : includeAttachments // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
