// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShareLink {
  String get id;
  String get url;
  DateTime get expiresAtUtc;
  int get downloadCount;
  String? get label;
  String? get exportId;
  String? get attachmentId;
  DateTime? get revokedAtUtc;

  /// Create a copy of ShareLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShareLinkCopyWith<ShareLink> get copyWith =>
      _$ShareLinkCopyWithImpl<ShareLink>(this as ShareLink, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShareLink &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.expiresAtUtc, expiresAtUtc) ||
                other.expiresAtUtc == expiresAtUtc) &&
            (identical(other.downloadCount, downloadCount) ||
                other.downloadCount == downloadCount) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.revokedAtUtc, revokedAtUtc) ||
                other.revokedAtUtc == revokedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    url,
    expiresAtUtc,
    downloadCount,
    label,
    exportId,
    attachmentId,
    revokedAtUtc,
  );

  @override
  String toString() {
    return 'ShareLink(id: $id, url: $url, expiresAtUtc: $expiresAtUtc, downloadCount: $downloadCount, label: $label, exportId: $exportId, attachmentId: $attachmentId, revokedAtUtc: $revokedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ShareLinkCopyWith<$Res> {
  factory $ShareLinkCopyWith(ShareLink value, $Res Function(ShareLink) _then) =
      _$ShareLinkCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String url,
    DateTime expiresAtUtc,
    int downloadCount,
    String? label,
    String? exportId,
    String? attachmentId,
    DateTime? revokedAtUtc,
  });
}

/// @nodoc
class _$ShareLinkCopyWithImpl<$Res> implements $ShareLinkCopyWith<$Res> {
  _$ShareLinkCopyWithImpl(this._self, this._then);

  final ShareLink _self;
  final $Res Function(ShareLink) _then;

  /// Create a copy of ShareLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? url = null,
    Object? expiresAtUtc = null,
    Object? downloadCount = null,
    Object? label = freezed,
    Object? exportId = freezed,
    Object? attachmentId = freezed,
    Object? revokedAtUtc = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAtUtc: null == expiresAtUtc
            ? _self.expiresAtUtc
            : expiresAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        downloadCount: null == downloadCount
            ? _self.downloadCount
            : downloadCount // ignore: cast_nullable_to_non_nullable
                  as int,
        label: freezed == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
        exportId: freezed == exportId
            ? _self.exportId
            : exportId // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        revokedAtUtc: freezed == revokedAtUtc
            ? _self.revokedAtUtc
            : revokedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ShareLink].
extension ShareLinkPatterns on ShareLink {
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
    TResult Function(_ShareLink value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareLink() when $default != null:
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
    TResult Function(_ShareLink value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLink():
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
    TResult? Function(_ShareLink value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLink() when $default != null:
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
      String url,
      DateTime expiresAtUtc,
      int downloadCount,
      String? label,
      String? exportId,
      String? attachmentId,
      DateTime? revokedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareLink() when $default != null:
        return $default(
          _that.id,
          _that.url,
          _that.expiresAtUtc,
          _that.downloadCount,
          _that.label,
          _that.exportId,
          _that.attachmentId,
          _that.revokedAtUtc,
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
      String url,
      DateTime expiresAtUtc,
      int downloadCount,
      String? label,
      String? exportId,
      String? attachmentId,
      DateTime? revokedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLink():
        return $default(
          _that.id,
          _that.url,
          _that.expiresAtUtc,
          _that.downloadCount,
          _that.label,
          _that.exportId,
          _that.attachmentId,
          _that.revokedAtUtc,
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
      String url,
      DateTime expiresAtUtc,
      int downloadCount,
      String? label,
      String? exportId,
      String? attachmentId,
      DateTime? revokedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLink() when $default != null:
        return $default(
          _that.id,
          _that.url,
          _that.expiresAtUtc,
          _that.downloadCount,
          _that.label,
          _that.exportId,
          _that.attachmentId,
          _that.revokedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ShareLink implements ShareLink {
  const _ShareLink({
    required this.id,
    required this.url,
    required this.expiresAtUtc,
    required this.downloadCount,
    this.label,
    this.exportId,
    this.attachmentId,
    this.revokedAtUtc,
  });

  @override
  final String id;
  @override
  final String url;
  @override
  final DateTime expiresAtUtc;
  @override
  final int downloadCount;
  @override
  final String? label;
  @override
  final String? exportId;
  @override
  final String? attachmentId;
  @override
  final DateTime? revokedAtUtc;

  /// Create a copy of ShareLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShareLinkCopyWith<_ShareLink> get copyWith =>
      __$ShareLinkCopyWithImpl<_ShareLink>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShareLink &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.expiresAtUtc, expiresAtUtc) ||
                other.expiresAtUtc == expiresAtUtc) &&
            (identical(other.downloadCount, downloadCount) ||
                other.downloadCount == downloadCount) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.revokedAtUtc, revokedAtUtc) ||
                other.revokedAtUtc == revokedAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    url,
    expiresAtUtc,
    downloadCount,
    label,
    exportId,
    attachmentId,
    revokedAtUtc,
  );

  @override
  String toString() {
    return 'ShareLink(id: $id, url: $url, expiresAtUtc: $expiresAtUtc, downloadCount: $downloadCount, label: $label, exportId: $exportId, attachmentId: $attachmentId, revokedAtUtc: $revokedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ShareLinkCopyWith<$Res>
    implements $ShareLinkCopyWith<$Res> {
  factory _$ShareLinkCopyWith(
    _ShareLink value,
    $Res Function(_ShareLink) _then,
  ) = __$ShareLinkCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String url,
    DateTime expiresAtUtc,
    int downloadCount,
    String? label,
    String? exportId,
    String? attachmentId,
    DateTime? revokedAtUtc,
  });
}

/// @nodoc
class __$ShareLinkCopyWithImpl<$Res> implements _$ShareLinkCopyWith<$Res> {
  __$ShareLinkCopyWithImpl(this._self, this._then);

  final _ShareLink _self;
  final $Res Function(_ShareLink) _then;

  /// Create a copy of ShareLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? url = null,
    Object? expiresAtUtc = null,
    Object? downloadCount = null,
    Object? label = freezed,
    Object? exportId = freezed,
    Object? attachmentId = freezed,
    Object? revokedAtUtc = freezed,
  }) {
    return _then(
      _ShareLink(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAtUtc: null == expiresAtUtc
            ? _self.expiresAtUtc
            : expiresAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        downloadCount: null == downloadCount
            ? _self.downloadCount
            : downloadCount // ignore: cast_nullable_to_non_nullable
                  as int,
        label: freezed == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
        exportId: freezed == exportId
            ? _self.exportId
            : exportId // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        revokedAtUtc: freezed == revokedAtUtc
            ? _self.revokedAtUtc
            : revokedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$ShareRequest {
  String? get exportId;
  String? get attachmentId;
  int? get expiresInHours;
  String? get label;

  /// Create a copy of ShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShareRequestCopyWith<ShareRequest> get copyWith =>
      _$ShareRequestCopyWithImpl<ShareRequest>(
        this as ShareRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShareRequest &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.expiresInHours, expiresInHours) ||
                other.expiresInHours == expiresInHours) &&
            (identical(other.label, label) || other.label == label));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, exportId, attachmentId, expiresInHours, label);

  @override
  String toString() {
    return 'ShareRequest(exportId: $exportId, attachmentId: $attachmentId, expiresInHours: $expiresInHours, label: $label)';
  }
}

/// @nodoc
abstract mixin class $ShareRequestCopyWith<$Res> {
  factory $ShareRequestCopyWith(
    ShareRequest value,
    $Res Function(ShareRequest) _then,
  ) = _$ShareRequestCopyWithImpl;
  @useResult
  $Res call({
    String? exportId,
    String? attachmentId,
    int? expiresInHours,
    String? label,
  });
}

/// @nodoc
class _$ShareRequestCopyWithImpl<$Res> implements $ShareRequestCopyWith<$Res> {
  _$ShareRequestCopyWithImpl(this._self, this._then);

  final ShareRequest _self;
  final $Res Function(ShareRequest) _then;

  /// Create a copy of ShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exportId = freezed,
    Object? attachmentId = freezed,
    Object? expiresInHours = freezed,
    Object? label = freezed,
  }) {
    return _then(
      _self.copyWith(
        exportId: freezed == exportId
            ? _self.exportId
            : exportId // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresInHours: freezed == expiresInHours
            ? _self.expiresInHours
            : expiresInHours // ignore: cast_nullable_to_non_nullable
                  as int?,
        label: freezed == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ShareRequest].
extension ShareRequestPatterns on ShareRequest {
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
    TResult Function(_ShareRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareRequest() when $default != null:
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
    TResult Function(_ShareRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareRequest():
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
    TResult? Function(_ShareRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareRequest() when $default != null:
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
      String? exportId,
      String? attachmentId,
      int? expiresInHours,
      String? label,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareRequest() when $default != null:
        return $default(
          _that.exportId,
          _that.attachmentId,
          _that.expiresInHours,
          _that.label,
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
      String? exportId,
      String? attachmentId,
      int? expiresInHours,
      String? label,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareRequest():
        return $default(
          _that.exportId,
          _that.attachmentId,
          _that.expiresInHours,
          _that.label,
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
      String? exportId,
      String? attachmentId,
      int? expiresInHours,
      String? label,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareRequest() when $default != null:
        return $default(
          _that.exportId,
          _that.attachmentId,
          _that.expiresInHours,
          _that.label,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ShareRequest implements ShareRequest {
  const _ShareRequest({
    this.exportId,
    this.attachmentId,
    this.expiresInHours,
    this.label,
  });

  @override
  final String? exportId;
  @override
  final String? attachmentId;
  @override
  final int? expiresInHours;
  @override
  final String? label;

  /// Create a copy of ShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShareRequestCopyWith<_ShareRequest> get copyWith =>
      __$ShareRequestCopyWithImpl<_ShareRequest>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShareRequest &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.expiresInHours, expiresInHours) ||
                other.expiresInHours == expiresInHours) &&
            (identical(other.label, label) || other.label == label));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, exportId, attachmentId, expiresInHours, label);

  @override
  String toString() {
    return 'ShareRequest(exportId: $exportId, attachmentId: $attachmentId, expiresInHours: $expiresInHours, label: $label)';
  }
}

/// @nodoc
abstract mixin class _$ShareRequestCopyWith<$Res>
    implements $ShareRequestCopyWith<$Res> {
  factory _$ShareRequestCopyWith(
    _ShareRequest value,
    $Res Function(_ShareRequest) _then,
  ) = __$ShareRequestCopyWithImpl;
  @override
  @useResult
  $Res call({
    String? exportId,
    String? attachmentId,
    int? expiresInHours,
    String? label,
  });
}

/// @nodoc
class __$ShareRequestCopyWithImpl<$Res>
    implements _$ShareRequestCopyWith<$Res> {
  __$ShareRequestCopyWithImpl(this._self, this._then);

  final _ShareRequest _self;
  final $Res Function(_ShareRequest) _then;

  /// Create a copy of ShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? exportId = freezed,
    Object? attachmentId = freezed,
    Object? expiresInHours = freezed,
    Object? label = freezed,
  }) {
    return _then(
      _ShareRequest(
        exportId: freezed == exportId
            ? _self.exportId
            : exportId // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentId: freezed == attachmentId
            ? _self.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresInHours: freezed == expiresInHours
            ? _self.expiresInHours
            : expiresInHours // ignore: cast_nullable_to_non_nullable
                  as int?,
        label: freezed == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
