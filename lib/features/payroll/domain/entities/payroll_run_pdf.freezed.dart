// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_run_pdf.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRunPdf {
  String get exportId;
  PayrollExportStatus get status;
  DateTime get expiresAtUtc;
  DateTime get createdAtUtc;
  String? get fileName;
  int? get sizeBytes;
  String? get downloadUrl;
  String? get error;

  /// Create a copy of PayrollRunPdf
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollRunPdfCopyWith<PayrollRunPdf> get copyWith =>
      _$PayrollRunPdfCopyWithImpl<PayrollRunPdf>(
        this as PayrollRunPdf,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollRunPdf &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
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
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    exportId,
    status,
    expiresAtUtc,
    createdAtUtc,
    fileName,
    sizeBytes,
    downloadUrl,
    error,
  );

  @override
  String toString() {
    return 'PayrollRunPdf(exportId: $exportId, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error)';
  }
}

/// @nodoc
abstract mixin class $PayrollRunPdfCopyWith<$Res> {
  factory $PayrollRunPdfCopyWith(
    PayrollRunPdf value,
    $Res Function(PayrollRunPdf) _then,
  ) = _$PayrollRunPdfCopyWithImpl;
  @useResult
  $Res call({
    String exportId,
    PayrollExportStatus status,
    DateTime expiresAtUtc,
    DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
  });
}

/// @nodoc
class _$PayrollRunPdfCopyWithImpl<$Res>
    implements $PayrollRunPdfCopyWith<$Res> {
  _$PayrollRunPdfCopyWithImpl(this._self, this._then);

  final PayrollRunPdf _self;
  final $Res Function(PayrollRunPdf) _then;

  /// Create a copy of PayrollRunPdf
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exportId = null,
    Object? status = null,
    Object? expiresAtUtc = null,
    Object? createdAtUtc = null,
    Object? fileName = freezed,
    Object? sizeBytes = freezed,
    Object? downloadUrl = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _self.copyWith(
        exportId: null == exportId
            ? _self.exportId
            : exportId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PayrollExportStatus,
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollRunPdf].
extension PayrollRunPdfPatterns on PayrollRunPdf {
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
    TResult Function(_PayrollRunPdf value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdf() when $default != null:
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
    TResult Function(_PayrollRunPdf value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdf():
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
    TResult? Function(_PayrollRunPdf value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdf() when $default != null:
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
      String exportId,
      PayrollExportStatus status,
      DateTime expiresAtUtc,
      DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdf() when $default != null:
        return $default(
          _that.exportId,
          _that.status,
          _that.expiresAtUtc,
          _that.createdAtUtc,
          _that.fileName,
          _that.sizeBytes,
          _that.downloadUrl,
          _that.error,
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
      String exportId,
      PayrollExportStatus status,
      DateTime expiresAtUtc,
      DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdf():
        return $default(
          _that.exportId,
          _that.status,
          _that.expiresAtUtc,
          _that.createdAtUtc,
          _that.fileName,
          _that.sizeBytes,
          _that.downloadUrl,
          _that.error,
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
      String exportId,
      PayrollExportStatus status,
      DateTime expiresAtUtc,
      DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdf() when $default != null:
        return $default(
          _that.exportId,
          _that.status,
          _that.expiresAtUtc,
          _that.createdAtUtc,
          _that.fileName,
          _that.sizeBytes,
          _that.downloadUrl,
          _that.error,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollRunPdf implements PayrollRunPdf {
  const _PayrollRunPdf({
    required this.exportId,
    required this.status,
    required this.expiresAtUtc,
    required this.createdAtUtc,
    this.fileName,
    this.sizeBytes,
    this.downloadUrl,
    this.error,
  });

  @override
  final String exportId;
  @override
  final PayrollExportStatus status;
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

  /// Create a copy of PayrollRunPdf
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollRunPdfCopyWith<_PayrollRunPdf> get copyWith =>
      __$PayrollRunPdfCopyWithImpl<_PayrollRunPdf>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollRunPdf &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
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
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    exportId,
    status,
    expiresAtUtc,
    createdAtUtc,
    fileName,
    sizeBytes,
    downloadUrl,
    error,
  );

  @override
  String toString() {
    return 'PayrollRunPdf(exportId: $exportId, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$PayrollRunPdfCopyWith<$Res>
    implements $PayrollRunPdfCopyWith<$Res> {
  factory _$PayrollRunPdfCopyWith(
    _PayrollRunPdf value,
    $Res Function(_PayrollRunPdf) _then,
  ) = __$PayrollRunPdfCopyWithImpl;
  @override
  @useResult
  $Res call({
    String exportId,
    PayrollExportStatus status,
    DateTime expiresAtUtc,
    DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
  });
}

/// @nodoc
class __$PayrollRunPdfCopyWithImpl<$Res>
    implements _$PayrollRunPdfCopyWith<$Res> {
  __$PayrollRunPdfCopyWithImpl(this._self, this._then);

  final _PayrollRunPdf _self;
  final $Res Function(_PayrollRunPdf) _then;

  /// Create a copy of PayrollRunPdf
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? exportId = null,
    Object? status = null,
    Object? expiresAtUtc = null,
    Object? createdAtUtc = null,
    Object? fileName = freezed,
    Object? sizeBytes = freezed,
    Object? downloadUrl = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _PayrollRunPdf(
        exportId: null == exportId
            ? _self.exportId
            : exportId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PayrollExportStatus,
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
      ),
    );
  }
}
