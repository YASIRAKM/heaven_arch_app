// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fleet_lookup_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FleetLookupOption {
  String get id;
  String get name;
  String? get detail;

  /// Create a copy of FleetLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FleetLookupOptionCopyWith<FleetLookupOption> get copyWith =>
      _$FleetLookupOptionCopyWithImpl<FleetLookupOption>(
        this as FleetLookupOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FleetLookupOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.detail, detail) || other.detail == detail));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, detail);

  @override
  String toString() {
    return 'FleetLookupOption(id: $id, name: $name, detail: $detail)';
  }
}

/// @nodoc
abstract mixin class $FleetLookupOptionCopyWith<$Res> {
  factory $FleetLookupOptionCopyWith(
    FleetLookupOption value,
    $Res Function(FleetLookupOption) _then,
  ) = _$FleetLookupOptionCopyWithImpl;
  @useResult
  $Res call({String id, String name, String? detail});
}

/// @nodoc
class _$FleetLookupOptionCopyWithImpl<$Res>
    implements $FleetLookupOptionCopyWith<$Res> {
  _$FleetLookupOptionCopyWithImpl(this._self, this._then);

  final FleetLookupOption _self;
  final $Res Function(FleetLookupOption) _then;

  /// Create a copy of FleetLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? detail = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        detail: freezed == detail
            ? _self.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [FleetLookupOption].
extension FleetLookupOptionPatterns on FleetLookupOption {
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
    TResult Function(_FleetLookupOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetLookupOption() when $default != null:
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
    TResult Function(_FleetLookupOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetLookupOption():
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
    TResult? Function(_FleetLookupOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetLookupOption() when $default != null:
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
    TResult Function(String id, String name, String? detail)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FleetLookupOption() when $default != null:
        return $default(_that.id, _that.name, _that.detail);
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
    TResult Function(String id, String name, String? detail) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetLookupOption():
        return $default(_that.id, _that.name, _that.detail);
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
    TResult? Function(String id, String name, String? detail)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FleetLookupOption() when $default != null:
        return $default(_that.id, _that.name, _that.detail);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FleetLookupOption implements FleetLookupOption {
  const _FleetLookupOption({required this.id, required this.name, this.detail});

  @override
  final String id;
  @override
  final String name;
  @override
  final String? detail;

  /// Create a copy of FleetLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FleetLookupOptionCopyWith<_FleetLookupOption> get copyWith =>
      __$FleetLookupOptionCopyWithImpl<_FleetLookupOption>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FleetLookupOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.detail, detail) || other.detail == detail));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, detail);

  @override
  String toString() {
    return 'FleetLookupOption(id: $id, name: $name, detail: $detail)';
  }
}

/// @nodoc
abstract mixin class _$FleetLookupOptionCopyWith<$Res>
    implements $FleetLookupOptionCopyWith<$Res> {
  factory _$FleetLookupOptionCopyWith(
    _FleetLookupOption value,
    $Res Function(_FleetLookupOption) _then,
  ) = __$FleetLookupOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String? detail});
}

/// @nodoc
class __$FleetLookupOptionCopyWithImpl<$Res>
    implements _$FleetLookupOptionCopyWith<$Res> {
  __$FleetLookupOptionCopyWithImpl(this._self, this._then);

  final _FleetLookupOption _self;
  final $Res Function(_FleetLookupOption) _then;

  /// Create a copy of FleetLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? detail = freezed,
  }) {
    return _then(
      _FleetLookupOption(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        detail: freezed == detail
            ? _self.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
