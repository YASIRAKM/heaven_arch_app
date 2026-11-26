// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_attachment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileAttachment {
  String get id;
  String get originalFileName;
  String get contentType;
  int get sizeBytes;
  int? get pageCount;
  String get url;
  DateTime get createdAtUtc;

  /// Create a copy of FileAttachment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FileAttachmentCopyWith<FileAttachment> get copyWith =>
      _$FileAttachmentCopyWithImpl<FileAttachment>(
        this as FileAttachment,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FileAttachment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    pageCount,
    url,
    createdAtUtc,
  );

  @override
  String toString() {
    return 'FileAttachment(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, pageCount: $pageCount, url: $url, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $FileAttachmentCopyWith<$Res> {
  factory $FileAttachmentCopyWith(
    FileAttachment value,
    $Res Function(FileAttachment) _then,
  ) = _$FileAttachmentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    int? pageCount,
    String url,
    DateTime createdAtUtc,
  });
}

/// @nodoc
class _$FileAttachmentCopyWithImpl<$Res>
    implements $FileAttachmentCopyWith<$Res> {
  _$FileAttachmentCopyWithImpl(this._self, this._then);

  final FileAttachment _self;
  final $Res Function(FileAttachment) _then;

  /// Create a copy of FileAttachment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? pageCount = freezed,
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

/// Adds pattern-matching-related methods to [FileAttachment].
extension FileAttachmentPatterns on FileAttachment {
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
    TResult Function(_FileAttachment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FileAttachment() when $default != null:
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
    TResult Function(_FileAttachment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachment():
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
    TResult? Function(_FileAttachment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachment() when $default != null:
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
      String url,
      DateTime createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FileAttachment() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.pageCount,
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
      String url,
      DateTime createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachment():
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.pageCount,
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
      String url,
      DateTime createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileAttachment() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.pageCount,
          _that.url,
          _that.createdAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FileAttachment implements FileAttachment {
  const _FileAttachment({
    required this.id,
    required this.originalFileName,
    required this.contentType,
    required this.sizeBytes,
    required this.pageCount,
    required this.url,
    required this.createdAtUtc,
  });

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
  final String url;
  @override
  final DateTime createdAtUtc;

  /// Create a copy of FileAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FileAttachmentCopyWith<_FileAttachment> get copyWith =>
      __$FileAttachmentCopyWithImpl<_FileAttachment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FileAttachment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    pageCount,
    url,
    createdAtUtc,
  );

  @override
  String toString() {
    return 'FileAttachment(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, pageCount: $pageCount, url: $url, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$FileAttachmentCopyWith<$Res>
    implements $FileAttachmentCopyWith<$Res> {
  factory _$FileAttachmentCopyWith(
    _FileAttachment value,
    $Res Function(_FileAttachment) _then,
  ) = __$FileAttachmentCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    int? pageCount,
    String url,
    DateTime createdAtUtc,
  });
}

/// @nodoc
class __$FileAttachmentCopyWithImpl<$Res>
    implements _$FileAttachmentCopyWith<$Res> {
  __$FileAttachmentCopyWithImpl(this._self, this._then);

  final _FileAttachment _self;
  final $Res Function(_FileAttachment) _then;

  /// Create a copy of FileAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? pageCount = freezed,
    Object? url = null,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _FileAttachment(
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
