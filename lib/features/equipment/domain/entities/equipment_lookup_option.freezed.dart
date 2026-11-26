// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_lookup_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentLookupOption {
  String get id;
  String get name;
  String? get detail;

  /// Create a copy of EquipmentLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EquipmentLookupOptionCopyWith<EquipmentLookupOption> get copyWith =>
      _$EquipmentLookupOptionCopyWithImpl<EquipmentLookupOption>(
        this as EquipmentLookupOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EquipmentLookupOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.detail, detail) || other.detail == detail));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, detail);

  @override
  String toString() {
    return 'EquipmentLookupOption(id: $id, name: $name, detail: $detail)';
  }
}

/// @nodoc
abstract mixin class $EquipmentLookupOptionCopyWith<$Res> {
  factory $EquipmentLookupOptionCopyWith(
    EquipmentLookupOption value,
    $Res Function(EquipmentLookupOption) _then,
  ) = _$EquipmentLookupOptionCopyWithImpl;
  @useResult
  $Res call({String id, String name, String? detail});
}

/// @nodoc
class _$EquipmentLookupOptionCopyWithImpl<$Res>
    implements $EquipmentLookupOptionCopyWith<$Res> {
  _$EquipmentLookupOptionCopyWithImpl(this._self, this._then);

  final EquipmentLookupOption _self;
  final $Res Function(EquipmentLookupOption) _then;

  /// Create a copy of EquipmentLookupOption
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

/// Adds pattern-matching-related methods to [EquipmentLookupOption].
extension EquipmentLookupOptionPatterns on EquipmentLookupOption {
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
    TResult Function(_EquipmentLookupOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EquipmentLookupOption() when $default != null:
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
    TResult Function(_EquipmentLookupOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EquipmentLookupOption():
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
    TResult? Function(_EquipmentLookupOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EquipmentLookupOption() when $default != null:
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
      case _EquipmentLookupOption() when $default != null:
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
      case _EquipmentLookupOption():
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
      case _EquipmentLookupOption() when $default != null:
        return $default(_that.id, _that.name, _that.detail);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EquipmentLookupOption implements EquipmentLookupOption {
  const _EquipmentLookupOption({
    required this.id,
    required this.name,
    this.detail,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final String? detail;

  /// Create a copy of EquipmentLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EquipmentLookupOptionCopyWith<_EquipmentLookupOption> get copyWith =>
      __$EquipmentLookupOptionCopyWithImpl<_EquipmentLookupOption>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EquipmentLookupOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.detail, detail) || other.detail == detail));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, detail);

  @override
  String toString() {
    return 'EquipmentLookupOption(id: $id, name: $name, detail: $detail)';
  }
}

/// @nodoc
abstract mixin class _$EquipmentLookupOptionCopyWith<$Res>
    implements $EquipmentLookupOptionCopyWith<$Res> {
  factory _$EquipmentLookupOptionCopyWith(
    _EquipmentLookupOption value,
    $Res Function(_EquipmentLookupOption) _then,
  ) = __$EquipmentLookupOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String? detail});
}

/// @nodoc
class __$EquipmentLookupOptionCopyWithImpl<$Res>
    implements _$EquipmentLookupOptionCopyWith<$Res> {
  __$EquipmentLookupOptionCopyWithImpl(this._self, this._then);

  final _EquipmentLookupOption _self;
  final $Res Function(_EquipmentLookupOption) _then;

  /// Create a copy of EquipmentLookupOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? detail = freezed,
  }) {
    return _then(
      _EquipmentLookupOption(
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
