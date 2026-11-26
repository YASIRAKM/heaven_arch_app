// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_attachment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileAttachmentModel {
  String get id;
  String get originalFileName;
  String get contentType;
  int get sizeBytes;
  int? get pageCount;
  String? get ownerType;
  String? get ownerId;
  String get url;
  @UtcDateTimeConverter()
  DateTime get createdAtUtc;

  /// Create a copy of FileAttachmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FileAttachmentModelCopyWith<FileAttachmentModel> get copyWith =>
      _$FileAttachmentModelCopyWithImpl<FileAttachmentModel>(
        this as FileAttachmentModel,
        _$identity,
      );

  /// Serializes this FileAttachmentModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FileAttachmentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.ownerType, ownerType) ||
                other.ownerType == ownerType) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    pageCount,
    ownerType,
    ownerId,
    url,
    createdAtUtc,
  );

  @override
  String toString() {
    return 'FileAttachmentModel(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, pageCount: $pageCount, ownerType: $ownerType, ownerId: $ownerId, url: $url, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $FileAttachmentModelCopyWith<$Res> {
  factory $FileAttachmentModelCopyWith(
    FileAttachmentModel value,
    $Res Function(FileAttachmentModel) _then,
  ) = _$FileAttachmentModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    int? pageCount,
    String? ownerType,
    String? ownerId,
    String url,
    @UtcDateTimeConverter() DateTime createdAtUtc,
  });
}

/// @nodoc
class _$FileAttachmentModelCopyWithImpl<$Res>
    implements $FileAttachmentModelCopyWith<$Res> {
  _$FileAttachmentModelCopyWithImpl(this._self, this._then);

  final FileAttachmentModel _self;
  final $Res Function(FileAttachmentModel) _then;

  /// Create a copy of FileAttachmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? pageCount = freezed,
    Object? ownerType = freezed,
    Object? ownerId = freezed,
    Object? url = null,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        originalFileName: null == originalFileName
            ? _self.originalFileName
            : originalFileName // ignore: cast_nullable_to_non_nullable
                  as String,
        contentType: null == contentType
            ? _self.contentType
            : contentType // ignore: cast_nullable_to_non_nullable
                  as String,
        sizeBytes: null == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        pageCount: freezed == pageCount
            ? _self.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        ownerType: freezed == ownerType
            ? _self.ownerType
            : ownerType // ignore: cast_nullable_to_non_nullable
                  as String?,
        ownerId: freezed == ownerId
            ? _self.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [FileAttachmentModel].
extension FileAttachmentModelPatterns on FileAttachmentModel {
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
    TResult Function(_FileAttachmentModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FileAttachmentModel() when $default != null:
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
    TResult Function(_FileAttachmentModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachmentModel():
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
    TResult? Function(_FileAttachmentModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachmentModel() when $default != null:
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
      String originalFileName,
      String contentType,
      int sizeBytes,
      int? pageCount,
      String? ownerType,
      String? ownerId,
      String url,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FileAttachmentModel() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.pageCount,
          _that.ownerType,
          _that.ownerId,
          _that.url,
          _that.createdAtUtc,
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
      String originalFileName,
      String contentType,
      int sizeBytes,
      int? pageCount,
      String? ownerType,
      String? ownerId,
      String url,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachmentModel():
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.pageCount,
          _that.ownerType,
          _that.ownerId,
          _that.url,
          _that.createdAtUtc,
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
      String originalFileName,
      String contentType,
      int sizeBytes,
      int? pageCount,
      String? ownerType,
      String? ownerId,
      String url,
      @UtcDateTimeConverter() DateTime createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachmentModel() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.pageCount,
          _that.ownerType,
          _that.ownerId,
          _that.url,
          _that.createdAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FileAttachmentModel extends FileAttachmentModel {
  const _FileAttachmentModel({
    required this.id,
    required this.originalFileName,
    required this.contentType,
    required this.sizeBytes,
    required this.pageCount,
    required this.ownerType,
    required this.ownerId,
    required this.url,
    @UtcDateTimeConverter() required this.createdAtUtc,
  }) : super._();
  factory _FileAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$FileAttachmentModelFromJson(json);

  @override
  final String id;
  @override
  final String originalFileName;
  @override
  final String contentType;
  @override
  final int sizeBytes;
  @override
  final int? pageCount;
  @override
  final String? ownerType;
  @override
  final String? ownerId;
  @override
  final String url;
  @override
  @UtcDateTimeConverter()
  final DateTime createdAtUtc;

  /// Create a copy of FileAttachmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FileAttachmentModelCopyWith<_FileAttachmentModel> get copyWith =>
      __$FileAttachmentModelCopyWithImpl<_FileAttachmentModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$FileAttachmentModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FileAttachmentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.ownerType, ownerType) ||
                other.ownerType == ownerType) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    pageCount,
    ownerType,
    ownerId,
    url,
    createdAtUtc,
  );

  @override
  String toString() {
    return 'FileAttachmentModel(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, pageCount: $pageCount, ownerType: $ownerType, ownerId: $ownerId, url: $url, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$FileAttachmentModelCopyWith<$Res>
    implements $FileAttachmentModelCopyWith<$Res> {
  factory _$FileAttachmentModelCopyWith(
    _FileAttachmentModel value,
    $Res Function(_FileAttachmentModel) _then,
  ) = __$FileAttachmentModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    int? pageCount,
    String? ownerType,
    String? ownerId,
    String url,
    @UtcDateTimeConverter() DateTime createdAtUtc,
  });
}

/// @nodoc
class __$FileAttachmentModelCopyWithImpl<$Res>
    implements _$FileAttachmentModelCopyWith<$Res> {
  __$FileAttachmentModelCopyWithImpl(this._self, this._then);

  final _FileAttachmentModel _self;
  final $Res Function(_FileAttachmentModel) _then;

  /// Create a copy of FileAttachmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? pageCount = freezed,
    Object? ownerType = freezed,
    Object? ownerId = freezed,
    Object? url = null,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _FileAttachmentModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        originalFileName: null == originalFileName
            ? _self.originalFileName
            : originalFileName // ignore: cast_nullable_to_non_nullable
                  as String,
        contentType: null == contentType
            ? _self.contentType
            : contentType // ignore: cast_nullable_to_non_nullable
                  as String,
        sizeBytes: null == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        pageCount: freezed == pageCount
            ? _self.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        ownerType: freezed == ownerType
            ? _self.ownerType
            : ownerType // ignore: cast_nullable_to_non_nullable
                  as String?,
        ownerId: freezed == ownerId
            ? _self.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
