// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_job.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportJob {
  String get id;
  ExportReportType get reportType;
  ExportFormat get format;
  ExportStatus get status;
  DateTime get expiresAtUtc;
  DateTime get createdAtUtc;
  String? get fileName;
  int? get sizeBytes;
  String? get downloadUrl;
  String? get error;
  DateTime? get completedAtUtc;

  /// Create a copy of ExportJob
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExportJobCopyWith<ExportJob> get copyWith =>
      _$ExportJobCopyWithImpl<ExportJob>(this as ExportJob, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExportJob &&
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
    return 'ExportJob(id: $id, reportType: $reportType, format: $format, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error, completedAtUtc: $completedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ExportJobCopyWith<$Res> {
  factory $ExportJobCopyWith(ExportJob value, $Res Function(ExportJob) _then) =
      _$ExportJobCopyWithImpl;
  @useResult
  $Res call({
    String id,
    ExportReportType reportType,
    ExportFormat format,
    ExportStatus status,
    DateTime expiresAtUtc,
    DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
    DateTime? completedAtUtc,
  });
}

/// @nodoc
class _$ExportJobCopyWithImpl<$Res> implements $ExportJobCopyWith<$Res> {
  _$ExportJobCopyWithImpl(this._self, this._then);

  final ExportJob _self;
  final $Res Function(ExportJob) _then;

  /// Create a copy of ExportJob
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
                  as ExportReportType,
        format: null == format
            ? _self.format
            : format // ignore: cast_nullable_to_non_nullable
                  as ExportFormat,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ExportStatus,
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

/// Adds pattern-matching-related methods to [ExportJob].
extension ExportJobPatterns on ExportJob {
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
    TResult Function(_ExportJob value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportJob() when $default != null:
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
    TResult Function(_ExportJob value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJob():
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
    TResult? Function(_ExportJob value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJob() when $default != null:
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
      ExportReportType reportType,
      ExportFormat format,
      ExportStatus status,
      DateTime expiresAtUtc,
      DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
      DateTime? completedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportJob() when $default != null:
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
      ExportReportType reportType,
      ExportFormat format,
      ExportStatus status,
      DateTime expiresAtUtc,
      DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
      DateTime? completedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJob():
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
      ExportReportType reportType,
      ExportFormat format,
      ExportStatus status,
      DateTime expiresAtUtc,
      DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
      DateTime? completedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportJob() when $default != null:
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

class _ExportJob implements ExportJob {
  const _ExportJob({
    required this.id,
    required this.reportType,
    required this.format,
    required this.status,
    required this.expiresAtUtc,
    required this.createdAtUtc,
    this.fileName,
    this.sizeBytes,
    this.downloadUrl,
    this.error,
    this.completedAtUtc,
  });

  @override
  final String id;
  @override
  final ExportReportType reportType;
  @override
  final ExportFormat format;
  @override
  final ExportStatus status;
  @override
  final DateTime expiresAtUtc;
  @override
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
  final DateTime? completedAtUtc;

  /// Create a copy of ExportJob
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExportJobCopyWith<_ExportJob> get copyWith =>
      __$ExportJobCopyWithImpl<_ExportJob>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExportJob &&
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
    return 'ExportJob(id: $id, reportType: $reportType, format: $format, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error, completedAtUtc: $completedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ExportJobCopyWith<$Res>
    implements $ExportJobCopyWith<$Res> {
  factory _$ExportJobCopyWith(
    _ExportJob value,
    $Res Function(_ExportJob) _then,
  ) = __$ExportJobCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    ExportReportType reportType,
    ExportFormat format,
    ExportStatus status,
    DateTime expiresAtUtc,
    DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
    DateTime? completedAtUtc,
  });
}

/// @nodoc
class __$ExportJobCopyWithImpl<$Res> implements _$ExportJobCopyWith<$Res> {
  __$ExportJobCopyWithImpl(this._self, this._then);

  final _ExportJob _self;
  final $Res Function(_ExportJob) _then;

  /// Create a copy of ExportJob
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
      _ExportJob(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        reportType: null == reportType
            ? _self.reportType
            : reportType // ignore: cast_nullable_to_non_nullable
                  as ExportReportType,
        format: null == format
            ? _self.format
            : format // ignore: cast_nullable_to_non_nullable
                  as ExportFormat,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ExportStatus,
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
