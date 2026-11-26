// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_lookup.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportLookupQuery {
  ReportLookupKind get kind;
  String? get clientId;
  String get search;

  /// Create a copy of ReportLookupQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportLookupQueryCopyWith<ReportLookupQuery> get copyWith =>
      _$ReportLookupQueryCopyWithImpl<ReportLookupQuery>(
        this as ReportLookupQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportLookupQuery &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.search, search) || other.search == search));
  }

  @override
  int get hashCode => Object.hash(runtimeType, kind, clientId, search);

  @override
  String toString() {
    return 'ReportLookupQuery(kind: $kind, clientId: $clientId, search: $search)';
  }
}

/// @nodoc
abstract mixin class $ReportLookupQueryCopyWith<$Res> {
  factory $ReportLookupQueryCopyWith(
    ReportLookupQuery value,
    $Res Function(ReportLookupQuery) _then,
  ) = _$ReportLookupQueryCopyWithImpl;
  @useResult
  $Res call({ReportLookupKind kind, String? clientId, String search});
}

/// @nodoc
class _$ReportLookupQueryCopyWithImpl<$Res>
    implements $ReportLookupQueryCopyWith<$Res> {
  _$ReportLookupQueryCopyWithImpl(this._self, this._then);

  final ReportLookupQuery _self;
  final $Res Function(ReportLookupQuery) _then;

  /// Create a copy of ReportLookupQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? clientId = freezed,
    Object? search = null,
  }) {
    return _then(
      _self.copyWith(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as ReportLookupKind,
        clientId: freezed == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        search: null == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportLookupQuery].
extension ReportLookupQueryPatterns on ReportLookupQuery {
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
    TResult Function(_ReportLookupQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupQuery() when $default != null:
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
    TResult Function(_ReportLookupQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupQuery():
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
    TResult? Function(_ReportLookupQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupQuery() when $default != null:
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
    TResult Function(ReportLookupKind kind, String? clientId, String search)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupQuery() when $default != null:
        return $default(_that.kind, _that.clientId, _that.search);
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
    TResult Function(ReportLookupKind kind, String? clientId, String search)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupQuery():
        return $default(_that.kind, _that.clientId, _that.search);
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
    TResult? Function(ReportLookupKind kind, String? clientId, String search)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupQuery() when $default != null:
        return $default(_that.kind, _that.clientId, _that.search);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportLookupQuery implements ReportLookupQuery {
  const _ReportLookupQuery({
    required this.kind,
    this.clientId,
    this.search = '',
  });

  @override
  final ReportLookupKind kind;
  @override
  final String? clientId;
  @override
  @JsonKey()
  final String search;

  /// Create a copy of ReportLookupQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportLookupQueryCopyWith<_ReportLookupQuery> get copyWith =>
      __$ReportLookupQueryCopyWithImpl<_ReportLookupQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportLookupQuery &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.search, search) || other.search == search));
  }

  @override
  int get hashCode => Object.hash(runtimeType, kind, clientId, search);

  @override
  String toString() {
    return 'ReportLookupQuery(kind: $kind, clientId: $clientId, search: $search)';
  }
}

/// @nodoc
abstract mixin class _$ReportLookupQueryCopyWith<$Res>
    implements $ReportLookupQueryCopyWith<$Res> {
  factory _$ReportLookupQueryCopyWith(
    _ReportLookupQuery value,
    $Res Function(_ReportLookupQuery) _then,
  ) = __$ReportLookupQueryCopyWithImpl;
  @override
  @useResult
  $Res call({ReportLookupKind kind, String? clientId, String search});
}

/// @nodoc
class __$ReportLookupQueryCopyWithImpl<$Res>
    implements _$ReportLookupQueryCopyWith<$Res> {
  __$ReportLookupQueryCopyWithImpl(this._self, this._then);

  final _ReportLookupQuery _self;
  final $Res Function(_ReportLookupQuery) _then;

  /// Create a copy of ReportLookupQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? kind = null,
    Object? clientId = freezed,
    Object? search = null,
  }) {
    return _then(
      _ReportLookupQuery(
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as ReportLookupKind,
        clientId: freezed == clientId
            ? _self.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        search: null == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
mixin _$ReportLookupOption {
  String get id;
  String get label;
  String? get detail;
  bool get isArchived;

  /// Create a copy of ReportLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportLookupOptionCopyWith<ReportLookupOption> get copyWith =>
      _$ReportLookupOptionCopyWithImpl<ReportLookupOption>(
        this as ReportLookupOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportLookupOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, label, detail, isArchived);

  @override
  String toString() {
    return 'ReportLookupOption(id: $id, label: $label, detail: $detail, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class $ReportLookupOptionCopyWith<$Res> {
  factory $ReportLookupOptionCopyWith(
    ReportLookupOption value,
    $Res Function(ReportLookupOption) _then,
  ) = _$ReportLookupOptionCopyWithImpl;
  @useResult
  $Res call({String id, String label, String? detail, bool isArchived});
}

/// @nodoc
class _$ReportLookupOptionCopyWithImpl<$Res>
    implements $ReportLookupOptionCopyWith<$Res> {
  _$ReportLookupOptionCopyWithImpl(this._self, this._then);

  final ReportLookupOption _self;
  final $Res Function(ReportLookupOption) _then;

  /// Create a copy of ReportLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? detail = freezed,
    Object? isArchived = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        detail: freezed == detail
            ? _self.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportLookupOption].
extension ReportLookupOptionPatterns on ReportLookupOption {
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
    TResult Function(_ReportLookupOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOption() when $default != null:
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
    TResult Function(_ReportLookupOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOption():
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
    TResult? Function(_ReportLookupOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOption() when $default != null:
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
    TResult Function(String id, String label, String? detail, bool isArchived)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOption() when $default != null:
        return $default(_that.id, _that.label, _that.detail, _that.isArchived);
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
    TResult Function(String id, String label, String? detail, bool isArchived)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOption():
        return $default(_that.id, _that.label, _that.detail, _that.isArchived);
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
    TResult? Function(String id, String label, String? detail, bool isArchived)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupOption() when $default != null:
        return $default(_that.id, _that.label, _that.detail, _that.isArchived);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportLookupOption implements ReportLookupOption {
  const _ReportLookupOption({
    required this.id,
    required this.label,
    this.detail,
    this.isArchived = false,
  });

  @override
  final String id;
  @override
  final String label;
  @override
  final String? detail;
  @override
  @JsonKey()
  final bool isArchived;

  /// Create a copy of ReportLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportLookupOptionCopyWith<_ReportLookupOption> get copyWith =>
      __$ReportLookupOptionCopyWithImpl<_ReportLookupOption>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportLookupOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, label, detail, isArchived);

  @override
  String toString() {
    return 'ReportLookupOption(id: $id, label: $label, detail: $detail, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class _$ReportLookupOptionCopyWith<$Res>
    implements $ReportLookupOptionCopyWith<$Res> {
  factory _$ReportLookupOptionCopyWith(
    _ReportLookupOption value,
    $Res Function(_ReportLookupOption) _then,
  ) = __$ReportLookupOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String label, String? detail, bool isArchived});
}

/// @nodoc
class __$ReportLookupOptionCopyWithImpl<$Res>
    implements _$ReportLookupOptionCopyWith<$Res> {
  __$ReportLookupOptionCopyWithImpl(this._self, this._then);

  final _ReportLookupOption _self;
  final $Res Function(_ReportLookupOption) _then;

  /// Create a copy of ReportLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? detail = freezed,
    Object? isArchived = null,
  }) {
    return _then(
      _ReportLookupOption(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        detail: freezed == detail
            ? _self.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$ReportLookupResult {
  List<ReportLookupOption> get options;
  int get totalCount;

  /// Create a copy of ReportLookupResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportLookupResultCopyWith<ReportLookupResult> get copyWith =>
      _$ReportLookupResultCopyWithImpl<ReportLookupResult>(
        this as ReportLookupResult,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportLookupResult &&
            const DeepCollectionEquality().equals(other.options, options) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(options),
    totalCount,
  );

  @override
  String toString() {
    return 'ReportLookupResult(options: $options, totalCount: $totalCount)';
  }
}

/// @nodoc
abstract mixin class $ReportLookupResultCopyWith<$Res> {
  factory $ReportLookupResultCopyWith(
    ReportLookupResult value,
    $Res Function(ReportLookupResult) _then,
  ) = _$ReportLookupResultCopyWithImpl;
  @useResult
  $Res call({List<ReportLookupOption> options, int totalCount});
}

/// @nodoc
class _$ReportLookupResultCopyWithImpl<$Res>
    implements $ReportLookupResultCopyWith<$Res> {
  _$ReportLookupResultCopyWithImpl(this._self, this._then);

  final ReportLookupResult _self;
  final $Res Function(ReportLookupResult) _then;

  /// Create a copy of ReportLookupResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? options = null, Object? totalCount = null}) {
    return _then(
      _self.copyWith(
        options: null == options
            ? _self.options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<ReportLookupOption>,
        totalCount: null == totalCount
            ? _self.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReportLookupResult].
extension ReportLookupResultPatterns on ReportLookupResult {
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
    TResult Function(_ReportLookupResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupResult() when $default != null:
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
    TResult Function(_ReportLookupResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupResult():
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
    TResult? Function(_ReportLookupResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupResult() when $default != null:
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
    TResult Function(List<ReportLookupOption> options, int totalCount)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportLookupResult() when $default != null:
        return $default(_that.options, _that.totalCount);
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
    TResult Function(List<ReportLookupOption> options, int totalCount) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupResult():
        return $default(_that.options, _that.totalCount);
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
    TResult? Function(List<ReportLookupOption> options, int totalCount)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportLookupResult() when $default != null:
        return $default(_that.options, _that.totalCount);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportLookupResult extends ReportLookupResult {
  const _ReportLookupResult({
    required final List<ReportLookupOption> options,
    required this.totalCount,
  }) : _options = options,
       super._();

  final List<ReportLookupOption> _options;
  @override
  List<ReportLookupOption> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  final int totalCount;

  /// Create a copy of ReportLookupResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportLookupResultCopyWith<_ReportLookupResult> get copyWith =>
      __$ReportLookupResultCopyWithImpl<_ReportLookupResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportLookupResult &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_options),
    totalCount,
  );

  @override
  String toString() {
    return 'ReportLookupResult(options: $options, totalCount: $totalCount)';
  }
}

/// @nodoc
abstract mixin class _$ReportLookupResultCopyWith<$Res>
    implements $ReportLookupResultCopyWith<$Res> {
  factory _$ReportLookupResultCopyWith(
    _ReportLookupResult value,
    $Res Function(_ReportLookupResult) _then,
  ) = __$ReportLookupResultCopyWithImpl;
  @override
  @useResult
  $Res call({List<ReportLookupOption> options, int totalCount});
}

/// @nodoc
class __$ReportLookupResultCopyWithImpl<$Res>
    implements _$ReportLookupResultCopyWith<$Res> {
  __$ReportLookupResultCopyWithImpl(this._self, this._then);

  final _ReportLookupResult _self;
  final $Res Function(_ReportLookupResult) _then;

  /// Create a copy of ReportLookupResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? options = null, Object? totalCount = null}) {
    return _then(
      _ReportLookupResult(
        options: null == options
            ? _self._options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<ReportLookupOption>,
        totalCount: null == totalCount
            ? _self.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
