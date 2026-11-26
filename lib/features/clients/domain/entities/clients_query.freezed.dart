// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clients_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientsQuery {
  PageRequest get page;
  bool get includeArchived;

  /// Create a copy of ClientsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientsQueryCopyWith<ClientsQuery> get copyWith =>
      _$ClientsQueryCopyWithImpl<ClientsQuery>(
        this as ClientsQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientsQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.includeArchived, includeArchived) ||
                other.includeArchived == includeArchived));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, includeArchived);

  @override
  String toString() {
    return 'ClientsQuery(page: $page, includeArchived: $includeArchived)';
  }
}

/// @nodoc
abstract mixin class $ClientsQueryCopyWith<$Res> {
  factory $ClientsQueryCopyWith(
    ClientsQuery value,
    $Res Function(ClientsQuery) _then,
  ) = _$ClientsQueryCopyWithImpl;
  @useResult
  $Res call({PageRequest page, bool includeArchived});
}

/// @nodoc
class _$ClientsQueryCopyWithImpl<$Res> implements $ClientsQueryCopyWith<$Res> {
  _$ClientsQueryCopyWithImpl(this._self, this._then);

  final ClientsQuery _self;
  final $Res Function(ClientsQuery) _then;

  /// Create a copy of ClientsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? page = null, Object? includeArchived = null}) {
    return _then(
      _self.copyWith(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        includeArchived: null == includeArchived
            ? _self.includeArchived
            : includeArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClientsQuery].
extension ClientsQueryPatterns on ClientsQuery {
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
    TResult Function(_ClientsQuery value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientsQuery() when $default != null:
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
    TResult Function(_ClientsQuery value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientsQuery():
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
    TResult? Function(_ClientsQuery value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientsQuery() when $default != null:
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
    TResult Function(PageRequest page, bool includeArchived)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientsQuery() when $default != null:
        return $default(_that.page, _that.includeArchived);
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
    TResult Function(PageRequest page, bool includeArchived) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientsQuery():
        return $default(_that.page, _that.includeArchived);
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
    TResult? Function(PageRequest page, bool includeArchived)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientsQuery() when $default != null:
        return $default(_that.page, _that.includeArchived);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ClientsQuery implements ClientsQuery {
  const _ClientsQuery({
    this.page = const PageRequest(),
    this.includeArchived = false,
  });

  @override
  @JsonKey()
  final PageRequest page;
  @override
  @JsonKey()
  final bool includeArchived;

  /// Create a copy of ClientsQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientsQueryCopyWith<_ClientsQuery> get copyWith =>
      __$ClientsQueryCopyWithImpl<_ClientsQuery>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientsQuery &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.includeArchived, includeArchived) ||
                other.includeArchived == includeArchived));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, includeArchived);

  @override
  String toString() {
    return 'ClientsQuery(page: $page, includeArchived: $includeArchived)';
  }
}

/// @nodoc
abstract mixin class _$ClientsQueryCopyWith<$Res>
    implements $ClientsQueryCopyWith<$Res> {
  factory _$ClientsQueryCopyWith(
    _ClientsQuery value,
    $Res Function(_ClientsQuery) _then,
  ) = __$ClientsQueryCopyWithImpl;
  @override
  @useResult
  $Res call({PageRequest page, bool includeArchived});
}

/// @nodoc
class __$ClientsQueryCopyWithImpl<$Res>
    implements _$ClientsQueryCopyWith<$Res> {
  __$ClientsQueryCopyWithImpl(this._self, this._then);

  final _ClientsQuery _self;
  final $Res Function(_ClientsQuery) _then;

  /// Create a copy of ClientsQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? page = null, Object? includeArchived = null}) {
    return _then(
      _ClientsQuery(
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as PageRequest,
        includeArchived: null == includeArchived
            ? _self.includeArchived
            : includeArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
