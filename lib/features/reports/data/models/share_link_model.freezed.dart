// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share_link_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShareLinkModel {
  String get id;
  String get url;
  @UtcDateTimeConverter()
  DateTime get expiresAtUtc;
  int get downloadCount;
  String? get label;
  String? get exportId;
  String? get attachmentId;
  @NullableUtcDateTimeConverter()
  DateTime? get revokedAtUtc;

  /// Create a copy of ShareLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShareLinkModelCopyWith<ShareLinkModel> get copyWith =>
      _$ShareLinkModelCopyWithImpl<ShareLinkModel>(
        this as ShareLinkModel,
        _$identity,
      );

  /// Serializes this ShareLinkModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShareLinkModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ShareLinkModel(id: $id, url: $url, expiresAtUtc: $expiresAtUtc, downloadCount: $downloadCount, label: $label, exportId: $exportId, attachmentId: $attachmentId, revokedAtUtc: $revokedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ShareLinkModelCopyWith<$Res> {
  factory $ShareLinkModelCopyWith(
    ShareLinkModel value,
    $Res Function(ShareLinkModel) _then,
  ) = _$ShareLinkModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String url,
    @UtcDateTimeConverter() DateTime expiresAtUtc,
    int downloadCount,
    String? label,
    String? exportId,
    String? attachmentId,
    @NullableUtcDateTimeConverter() DateTime? revokedAtUtc,
  });
}

/// @nodoc
class _$ShareLinkModelCopyWithImpl<$Res>
    implements $ShareLinkModelCopyWith<$Res> {
  _$ShareLinkModelCopyWithImpl(this._self, this._then);

  final ShareLinkModel _self;
  final $Res Function(ShareLinkModel) _then;

  /// Create a copy of ShareLinkModel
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

/// Adds pattern-matching-related methods to [ShareLinkModel].
extension ShareLinkModelPatterns on ShareLinkModel {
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
    TResult Function(_ShareLinkModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareLinkModel() when $default != null:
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
    TResult Function(_ShareLinkModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLinkModel():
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
    TResult? Function(_ShareLinkModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLinkModel() when $default != null:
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
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      int downloadCount,
      String? label,
      String? exportId,
      String? attachmentId,
      @NullableUtcDateTimeConverter() DateTime? revokedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareLinkModel() when $default != null:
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
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      int downloadCount,
      String? label,
      String? exportId,
      String? attachmentId,
      @NullableUtcDateTimeConverter() DateTime? revokedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLinkModel():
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
      @UtcDateTimeConverter() DateTime expiresAtUtc,
      int downloadCount,
      String? label,
      String? exportId,
      String? attachmentId,
      @NullableUtcDateTimeConverter() DateTime? revokedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareLinkModel() when $default != null:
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
@JsonSerializable()
class _ShareLinkModel extends ShareLinkModel {
  const _ShareLinkModel({
    required this.id,
    required this.url,
    @UtcDateTimeConverter() required this.expiresAtUtc,
    required this.downloadCount,
    this.label,
    this.exportId,
    this.attachmentId,
    @NullableUtcDateTimeConverter() this.revokedAtUtc,
  }) : super._();
  factory _ShareLinkModel.fromJson(Map<String, dynamic> json) =>
      _$ShareLinkModelFromJson(json);

  @override
  final String id;
  @override
  final String url;
  @override
  @UtcDateTimeConverter()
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
  @NullableUtcDateTimeConverter()
  final DateTime? revokedAtUtc;

  /// Create a copy of ShareLinkModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShareLinkModelCopyWith<_ShareLinkModel> get copyWith =>
      __$ShareLinkModelCopyWithImpl<_ShareLinkModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShareLinkModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShareLinkModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ShareLinkModel(id: $id, url: $url, expiresAtUtc: $expiresAtUtc, downloadCount: $downloadCount, label: $label, exportId: $exportId, attachmentId: $attachmentId, revokedAtUtc: $revokedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ShareLinkModelCopyWith<$Res>
    implements $ShareLinkModelCopyWith<$Res> {
  factory _$ShareLinkModelCopyWith(
    _ShareLinkModel value,
    $Res Function(_ShareLinkModel) _then,
  ) = __$ShareLinkModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String url,
    @UtcDateTimeConverter() DateTime expiresAtUtc,
    int downloadCount,
    String? label,
    String? exportId,
    String? attachmentId,
    @NullableUtcDateTimeConverter() DateTime? revokedAtUtc,
  });
}

/// @nodoc
class __$ShareLinkModelCopyWithImpl<$Res>
    implements _$ShareLinkModelCopyWith<$Res> {
  __$ShareLinkModelCopyWithImpl(this._self, this._then);

  final _ShareLinkModel _self;
  final $Res Function(_ShareLinkModel) _then;

  /// Create a copy of ShareLinkModel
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
      _ShareLinkModel(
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
mixin _$ShareRequestModel {
  String? get exportId;
  String? get attachmentId;
  int? get expiresInHours;
  String? get label;

  /// Create a copy of ShareRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShareRequestModelCopyWith<ShareRequestModel> get copyWith =>
      _$ShareRequestModelCopyWithImpl<ShareRequestModel>(
        this as ShareRequestModel,
        _$identity,
      );

  /// Serializes this ShareRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShareRequestModel &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.expiresInHours, expiresInHours) ||
                other.expiresInHours == expiresInHours) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, exportId, attachmentId, expiresInHours, label);

  @override
  String toString() {
    return 'ShareRequestModel(exportId: $exportId, attachmentId: $attachmentId, expiresInHours: $expiresInHours, label: $label)';
  }
}

/// @nodoc
abstract mixin class $ShareRequestModelCopyWith<$Res> {
  factory $ShareRequestModelCopyWith(
    ShareRequestModel value,
    $Res Function(ShareRequestModel) _then,
  ) = _$ShareRequestModelCopyWithImpl;
  @useResult
  $Res call({
    String? exportId,
    String? attachmentId,
    int? expiresInHours,
    String? label,
  });
}

/// @nodoc
class _$ShareRequestModelCopyWithImpl<$Res>
    implements $ShareRequestModelCopyWith<$Res> {
  _$ShareRequestModelCopyWithImpl(this._self, this._then);

  final ShareRequestModel _self;
  final $Res Function(ShareRequestModel) _then;

  /// Create a copy of ShareRequestModel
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

/// Adds pattern-matching-related methods to [ShareRequestModel].
extension ShareRequestModelPatterns on ShareRequestModel {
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
    TResult Function(_ShareRequestModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareRequestModel() when $default != null:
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
    TResult Function(_ShareRequestModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareRequestModel():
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
    TResult? Function(_ShareRequestModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareRequestModel() when $default != null:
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
      case _ShareRequestModel() when $default != null:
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
      case _ShareRequestModel():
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
      case _ShareRequestModel() when $default != null:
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
@JsonSerializable()
class _ShareRequestModel implements ShareRequestModel {
  const _ShareRequestModel({
    this.exportId,
    this.attachmentId,
    this.expiresInHours,
    this.label,
  });
  factory _ShareRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ShareRequestModelFromJson(json);

  @override
  final String? exportId;
  @override
  final String? attachmentId;
  @override
  final int? expiresInHours;
  @override
  final String? label;

  /// Create a copy of ShareRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShareRequestModelCopyWith<_ShareRequestModel> get copyWith =>
      __$ShareRequestModelCopyWithImpl<_ShareRequestModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShareRequestModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShareRequestModel &&
            (identical(other.exportId, exportId) ||
                other.exportId == exportId) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.expiresInHours, expiresInHours) ||
                other.expiresInHours == expiresInHours) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, exportId, attachmentId, expiresInHours, label);

  @override
  String toString() {
    return 'ShareRequestModel(exportId: $exportId, attachmentId: $attachmentId, expiresInHours: $expiresInHours, label: $label)';
  }
}

/// @nodoc
abstract mixin class _$ShareRequestModelCopyWith<$Res>
    implements $ShareRequestModelCopyWith<$Res> {
  factory _$ShareRequestModelCopyWith(
    _ShareRequestModel value,
    $Res Function(_ShareRequestModel) _then,
  ) = __$ShareRequestModelCopyWithImpl;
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
class __$ShareRequestModelCopyWithImpl<$Res>
    implements _$ShareRequestModelCopyWith<$Res> {
  __$ShareRequestModelCopyWithImpl(this._self, this._then);

  final _ShareRequestModel _self;
  final $Res Function(_ShareRequestModel) _then;

  /// Create a copy of ShareRequestModel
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
      _ShareRequestModel(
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
