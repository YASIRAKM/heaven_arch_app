// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_job_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportJobModel {
  String get id;
  String get reportType;
  String get format;
  String get status;
  @UtcDateTimeConverter()
  DateTime get expiresAtUtc;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  String? get fileName;
  int? get sizeBytes;
  String? get downloadUrl;
  String? get error;
  @NullableUtcDateTimeConverter()
  DateTime? get completedAtUtc;

  /// Create a copy of ExportJobModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExportJobModelCopyWith<ExportJobModel> get copyWith =>
      _$ExportJobModelCopyWithImpl<ExportJobModel>(
        this as ExportJobModel,
        _$identity,
      );

  /// Serializes this ExportJobModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExportJobModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.reportType, reportType) ||
                other.reportType == reportType) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiresAtUtc, expiresAtUtc) ||
                other.expiresAtUtc == expiresAtUtc) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.completedAtUtc, completedAtUtc) ||
                other.completedAtUtc == completedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    reportType,
    format,
    status,
    expiresAtUtc,
    createdAtUtc,
    fileName,
    sizeBytes,
    downloadUrl,
    error,
    completedAtUtc,
  );

  @override
  String toString() {
    return 'ExportJobModel(id: $id, reportType: $reportType, format: $format, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error, completedAtUtc: $completedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ExportJobModelCopyWith<$Res> {
  factory $ExportJobModelCopyWith(
    ExportJobModel value,
    $Res Function(ExportJobModel) _then,
  ) = _$ExportJobModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String reportType,
    String format,
    String status,
    @UtcDateTimeConverter() DateTime expiresAtUtc,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
    @NullableUtcDateTimeConverter() DateTime? completedAtUtc,
  });
}

/// @nodoc
class _$ExportJobModelCopyWithImpl<$Res>
    implements $ExportJobModelCopyWith<$Res> {
  _$ExportJobModelCopyWithImpl(this._self, this._then);

  final ExportJobModel _self;
  final $Res Function(ExportJobModel) _then;

  /// Create a copy of ExportJobModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? reportType = null,
    Object? format = null,
    Object? status = null,
    Object? expiresAtUtc = null,
    Object? createdAtUtc = null,
    Object? fileName = freezed,
    Object? sizeBytes = freezed,
    Object? downloadUrl = freezed,
    Object? error = freezed,
    Object? completedAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        reportType: null == reportType
            ? _self.reportType
            : reportType // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _self.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAtUtc: null == expiresAtUtc
            ? _self.expiresAtUtc
            : expiresAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        fileName: freezed == fileName
            ? _self.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        sizeBytes: freezed == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int?,
        downloadUrl: freezed == downloadUrl
            ? _self.downloadUrl
            : downloadUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        completedAtUtc: freezed == completedAtUtc
            ? _self.completedAtUtc
            : completedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ExportJobModel].
extension ExportJobModelPatterns on ExportJobModel {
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
    TResult Function(_ExportJobModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportJobModel() when $default != null:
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
    TResult Function(_ExportJobModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJobModel():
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
    TResult? Function(_ExportJobModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJobModel() when $default != null:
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
      String reportType,
      String format,
      String status,
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
      @NullableUtcDateTimeConverter() DateTime? completedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportJobModel() when $default != null:
        return $default(
          _that.id,
          _that.reportType,
          _that.format,
          _that.status,
          _that.expiresAtUtc,
          _that.createdAtUtc,
          _that.fileName,
          _that.sizeBytes,
          _that.downloadUrl,
          _that.error,
          _that.completedAtUtc,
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
      String reportType,
      String format,
      String status,
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
      @NullableUtcDateTimeConverter() DateTime? completedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJobModel():
        return $default(
          _that.id,
          _that.reportType,
          _that.format,
          _that.status,
          _that.expiresAtUtc,
          _that.createdAtUtc,
          _that.fileName,
          _that.sizeBytes,
          _that.downloadUrl,
          _that.error,
          _that.completedAtUtc,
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
      String reportType,
      String format,
      String status,
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
      @NullableUtcDateTimeConverter() DateTime? completedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJobModel() when $default != null:
        return $default(
          _that.id,
          _that.reportType,
          _that.format,
          _that.status,
          _that.expiresAtUtc,
          _that.createdAtUtc,
          _that.fileName,
          _that.sizeBytes,
          _that.downloadUrl,
          _that.error,
          _that.completedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ExportJobModel extends ExportJobModel {
  const _ExportJobModel({
    required this.id,
    required this.reportType,
    required this.format,
    required this.status,
    @UtcDateTimeConverter() required this.expiresAtUtc,
    @UtcDateTimeConverter() required this.createdAtUtc,
    this.fileName,
    this.sizeBytes,
    this.downloadUrl,
    this.error,
    @NullableUtcDateTimeConverter() this.completedAtUtc,
  }) : super._();
  factory _ExportJobModel.fromJson(Map<String, dynamic> json) =>
      _$ExportJobModelFromJson(json);

  @override
  final String id;
  @override
  final String reportType;
  @override
  final String format;
  @override
  final String status;
  @override
  @UtcDateTimeConverter()
  final DateTime expiresAtUtc;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;
  @override
  final String? fileName;
  @override
  final int? sizeBytes;
  @override
  final String? downloadUrl;
  @override
  final String? error;
  @override
  @NullableUtcDateTimeConverter()
  final DateTime? completedAtUtc;

  /// Create a copy of ExportJobModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExportJobModelCopyWith<_ExportJobModel> get copyWith =>
      __$ExportJobModelCopyWithImpl<_ExportJobModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ExportJobModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExportJobModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.reportType, reportType) ||
                other.reportType == reportType) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiresAtUtc, expiresAtUtc) ||
                other.expiresAtUtc == expiresAtUtc) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.completedAtUtc, completedAtUtc) ||
                other.completedAtUtc == completedAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    reportType,
    format,
    status,
    expiresAtUtc,
    createdAtUtc,
    fileName,
    sizeBytes,
    downloadUrl,
    error,
    completedAtUtc,
  );

  @override
  String toString() {
    return 'ExportJobModel(id: $id, reportType: $reportType, format: $format, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error, completedAtUtc: $completedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ExportJobModelCopyWith<$Res>
    implements $ExportJobModelCopyWith<$Res> {
  factory _$ExportJobModelCopyWith(
    _ExportJobModel value,
    $Res Function(_ExportJobModel) _then,
  ) = __$ExportJobModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String reportType,
    String format,
    String status,
    @UtcDateTimeConverter() DateTime expiresAtUtc,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
    @NullableUtcDateTimeConverter() DateTime? completedAtUtc,
  });
}

/// @nodoc
class __$ExportJobModelCopyWithImpl<$Res>
    implements _$ExportJobModelCopyWith<$Res> {
  __$ExportJobModelCopyWithImpl(this._self, this._then);

  final _ExportJobModel _self;
  final $Res Function(_ExportJobModel) _then;

  /// Create a copy of ExportJobModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? reportType = null,
    Object? format = null,
    Object? status = null,
    Object? expiresAtUtc = null,
    Object? createdAtUtc = null,
    Object? fileName = freezed,
    Object? sizeBytes = freezed,
    Object? downloadUrl = freezed,
    Object? error = freezed,
    Object? completedAtUtc = freezed,
  }) {
    return _then(
      _ExportJobModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        reportType: null == reportType
            ? _self.reportType
            : reportType // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _self.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAtUtc: null == expiresAtUtc
            ? _self.expiresAtUtc
            : expiresAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        fileName: freezed == fileName
            ? _self.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        sizeBytes: freezed == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int?,
        downloadUrl: freezed == downloadUrl
            ? _self.downloadUrl
            : downloadUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        completedAtUtc: freezed == completedAtUtc
            ? _self.completedAtUtc
            : completedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}
