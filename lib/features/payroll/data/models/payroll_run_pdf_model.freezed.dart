// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_run_pdf_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRunPdfModel {
  String get id;
  String get status;
  @UtcDateTimeConverter()
  DateTime get expiresAtUtc;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;
  String? get fileName;
  int? get sizeBytes;
  String? get downloadUrl;
  String? get error;

  /// Create a copy of PayrollRunPdfModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollRunPdfModelCopyWith<PayrollRunPdfModel> get copyWith =>
      _$PayrollRunPdfModelCopyWithImpl<PayrollRunPdfModel>(
        this as PayrollRunPdfModel,
        _$identity,
      );

  /// Serializes this PayrollRunPdfModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollRunPdfModel &&
            (identical(other.id, id) || other.id == id) &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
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
    return 'PayrollRunPdfModel(id: $id, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error)';
  }
}

/// @nodoc
abstract mixin class $PayrollRunPdfModelCopyWith<$Res> {
  factory $PayrollRunPdfModelCopyWith(
    PayrollRunPdfModel value,
    $Res Function(PayrollRunPdfModel) _then,
  ) = _$PayrollRunPdfModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String status,
    @UtcDateTimeConverter() DateTime expiresAtUtc,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
  });
}

/// @nodoc
class _$PayrollRunPdfModelCopyWithImpl<$Res>
    implements $PayrollRunPdfModelCopyWith<$Res> {
  _$PayrollRunPdfModelCopyWithImpl(this._self, this._then);

  final PayrollRunPdfModel _self;
  final $Res Function(PayrollRunPdfModel) _then;

  /// Create a copy of PayrollRunPdfModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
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
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollRunPdfModel].
extension PayrollRunPdfModelPatterns on PayrollRunPdfModel {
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
    TResult Function(_PayrollRunPdfModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdfModel() when $default != null:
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
    TResult Function(_PayrollRunPdfModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdfModel():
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
    TResult? Function(_PayrollRunPdfModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdfModel() when $default != null:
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
      String status,
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      @UtcDateTimeConverter() DateTime createdAtUtc,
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
      case _PayrollRunPdfModel() when $default != null:
        return $default(
          _that.id,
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
      String id,
      String status,
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdfModel():
        return $default(
          _that.id,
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
      String id,
      String status,
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      @UtcDateTimeConverter() DateTime createdAtUtc,
      String? fileName,
      int? sizeBytes,
      String? downloadUrl,
      String? error,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunPdfModel() when $default != null:
        return $default(
          _that.id,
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
@JsonSerializable()
class _PayrollRunPdfModel extends PayrollRunPdfModel {
  const _PayrollRunPdfModel({
    required this.id,
    required this.status,
    @UtcDateTimeConverter() required this.expiresAtUtc,
    @UtcDateTimeConverter() required this.createdAtUtc,
    this.fileName,
    this.sizeBytes,
    this.downloadUrl,
    this.error,
  }) : super._();
  factory _PayrollRunPdfModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollRunPdfModelFromJson(json);

  @override
  final String id;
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

  /// Create a copy of PayrollRunPdfModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollRunPdfModelCopyWith<_PayrollRunPdfModel> get copyWith =>
      __$PayrollRunPdfModelCopyWithImpl<_PayrollRunPdfModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollRunPdfModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollRunPdfModel &&
            (identical(other.id, id) || other.id == id) &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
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
    return 'PayrollRunPdfModel(id: $id, status: $status, expiresAtUtc: $expiresAtUtc, createdAtUtc: $createdAtUtc, fileName: $fileName, sizeBytes: $sizeBytes, downloadUrl: $downloadUrl, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$PayrollRunPdfModelCopyWith<$Res>
    implements $PayrollRunPdfModelCopyWith<$Res> {
  factory _$PayrollRunPdfModelCopyWith(
    _PayrollRunPdfModel value,
    $Res Function(_PayrollRunPdfModel) _then,
  ) = __$PayrollRunPdfModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String status,
    @UtcDateTimeConverter() DateTime expiresAtUtc,
    @UtcDateTimeConverter() DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
  });
}

/// @nodoc
class __$PayrollRunPdfModelCopyWithImpl<$Res>
    implements _$PayrollRunPdfModelCopyWith<$Res> {
  __$PayrollRunPdfModelCopyWithImpl(this._self, this._then);

  final _PayrollRunPdfModel _self;
  final $Res Function(_PayrollRunPdfModel) _then;

  /// Create a copy of PayrollRunPdfModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? expiresAtUtc = null,
    Object? createdAtUtc = null,
    Object? fileName = freezed,
    Object? sizeBytes = freezed,
    Object? downloadUrl = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _PayrollRunPdfModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}
