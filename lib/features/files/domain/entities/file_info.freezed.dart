// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileInfo {
  String get id;
  String get originalFileName;
  String get contentType;
  int get sizeBytes;
  String get ownerType;
  DateTime get createdAtUtc;
  int? get pageCount;
  String? get ownerId;

  /// Create a copy of FileInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FileInfoCopyWith<FileInfo> get copyWith =>
      _$FileInfoCopyWithImpl<FileInfo>(this as FileInfo, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FileInfo &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.ownerType, ownerType) ||
                other.ownerType == ownerType) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    ownerType,
    createdAtUtc,
    pageCount,
    ownerId,
  );

  @override
  String toString() {
    return 'FileInfo(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, ownerType: $ownerType, createdAtUtc: $createdAtUtc, pageCount: $pageCount, ownerId: $ownerId)';
  }
}

/// @nodoc
abstract mixin class $FileInfoCopyWith<$Res> {
  factory $FileInfoCopyWith(FileInfo value, $Res Function(FileInfo) _then) =
      _$FileInfoCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    String ownerType,
    DateTime createdAtUtc,
    int? pageCount,
    String? ownerId,
  });
}

/// @nodoc
class _$FileInfoCopyWithImpl<$Res> implements $FileInfoCopyWith<$Res> {
  _$FileInfoCopyWithImpl(this._self, this._then);

  final FileInfo _self;
  final $Res Function(FileInfo) _then;

  /// Create a copy of FileInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? ownerType = null,
    Object? createdAtUtc = null,
    Object? pageCount = freezed,
    Object? ownerId = freezed,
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
        ownerType: null == ownerType
            ? _self.ownerType
            : ownerType // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        pageCount: freezed == pageCount
            ? _self.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        ownerId: freezed == ownerId
            ? _self.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [FileInfo].
extension FileInfoPatterns on FileInfo {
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
    TResult Function(_FileInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FileInfo() when $default != null:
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
    TResult Function(_FileInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileInfo():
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
    TResult? Function(_FileInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileInfo() when $default != null:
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
      String ownerType,
      DateTime createdAtUtc,
      int? pageCount,
      String? ownerId,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FileInfo() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.ownerType,
          _that.createdAtUtc,
          _that.pageCount,
          _that.ownerId,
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
      String ownerType,
      DateTime createdAtUtc,
      int? pageCount,
      String? ownerId,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileInfo():
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.ownerType,
          _that.createdAtUtc,
          _that.pageCount,
          _that.ownerId,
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
      String ownerType,
      DateTime createdAtUtc,
      int? pageCount,
      String? ownerId,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FileInfo() when $default != null:
        return $default(
          _that.id,
          _that.originalFileName,
          _that.contentType,
          _that.sizeBytes,
          _that.ownerType,
          _that.createdAtUtc,
          _that.pageCount,
          _that.ownerId,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FileInfo extends FileInfo {
  const _FileInfo({
    required this.id,
    required this.originalFileName,
    required this.contentType,
    required this.sizeBytes,
    required this.ownerType,
    required this.createdAtUtc,
    this.pageCount,
    this.ownerId,
  }) : super._();

  @override
  final String id;
  @override
  final String originalFileName;
  @override
  final String contentType;
  @override
  final int sizeBytes;
  @override
  final String ownerType;
  @override
  final DateTime createdAtUtc;
  @override
  final int? pageCount;
  @override
  final String? ownerId;

  /// Create a copy of FileInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FileInfoCopyWith<_FileInfo> get copyWith =>
      __$FileInfoCopyWithImpl<_FileInfo>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FileInfo &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.ownerType, ownerType) ||
                other.ownerType == ownerType) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    originalFileName,
    contentType,
    sizeBytes,
    ownerType,
    createdAtUtc,
    pageCount,
    ownerId,
  );

  @override
  String toString() {
    return 'FileInfo(id: $id, originalFileName: $originalFileName, contentType: $contentType, sizeBytes: $sizeBytes, ownerType: $ownerType, createdAtUtc: $createdAtUtc, pageCount: $pageCount, ownerId: $ownerId)';
  }
}

/// @nodoc
abstract mixin class _$FileInfoCopyWith<$Res>
    implements $FileInfoCopyWith<$Res> {
  factory _$FileInfoCopyWith(_FileInfo value, $Res Function(_FileInfo) _then) =
      __$FileInfoCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String originalFileName,
    String contentType,
    int sizeBytes,
    String ownerType,
    DateTime createdAtUtc,
    int? pageCount,
    String? ownerId,
  });
}

/// @nodoc
class __$FileInfoCopyWithImpl<$Res> implements _$FileInfoCopyWith<$Res> {
  __$FileInfoCopyWithImpl(this._self, this._then);

  final _FileInfo _self;
  final $Res Function(_FileInfo) _then;

  /// Create a copy of FileInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? originalFileName = null,
    Object? contentType = null,
    Object? sizeBytes = null,
    Object? ownerType = null,
    Object? createdAtUtc = null,
    Object? pageCount = freezed,
    Object? ownerId = freezed,
  }) {
    return _then(
      _FileInfo(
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
        ownerType: null == ownerType
            ? _self.ownerType
            : ownerType // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        pageCount: freezed == pageCount
            ? _self.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        ownerId: freezed == ownerId
            ? _self.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
