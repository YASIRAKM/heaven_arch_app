// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorOption {
  String get id;
  String get name;
  bool get isArchived;

  /// Create a copy of VendorOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorOptionCopyWith<VendorOption> get copyWith =>
      _$VendorOptionCopyWithImpl<VendorOption>(
        this as VendorOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isArchived);

  @override
  String toString() {
    return 'VendorOption(id: $id, name: $name, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class $VendorOptionCopyWith<$Res> {
  factory $VendorOptionCopyWith(
    VendorOption value,
    $Res Function(VendorOption) _then,
  ) = _$VendorOptionCopyWithImpl;
  @useResult
  $Res call({String id, String name, bool isArchived});
}

/// @nodoc
class _$VendorOptionCopyWithImpl<$Res> implements $VendorOptionCopyWith<$Res> {
  _$VendorOptionCopyWithImpl(this._self, this._then);

  final VendorOption _self;
  final $Res Function(VendorOption) _then;

  /// Create a copy of VendorOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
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
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorOption].
extension VendorOptionPatterns on VendorOption {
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
    TResult Function(_VendorOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorOption() when $default != null:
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
    TResult Function(_VendorOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorOption():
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
    TResult? Function(_VendorOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorOption() when $default != null:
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
    TResult Function(String id, String name, bool isArchived)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorOption() when $default != null:
        return $default(_that.id, _that.name, _that.isArchived);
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
    TResult Function(String id, String name, bool isArchived) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorOption():
        return $default(_that.id, _that.name, _that.isArchived);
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
    TResult? Function(String id, String name, bool isArchived)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorOption() when $default != null:
        return $default(_that.id, _that.name, _that.isArchived);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VendorOption implements VendorOption {
  const _VendorOption({
    required this.id,
    required this.name,
    required this.isArchived,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final bool isArchived;

  /// Create a copy of VendorOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorOptionCopyWith<_VendorOption> get copyWith =>
      __$VendorOptionCopyWithImpl<_VendorOption>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isArchived);

  @override
  String toString() {
    return 'VendorOption(id: $id, name: $name, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class _$VendorOptionCopyWith<$Res>
    implements $VendorOptionCopyWith<$Res> {
  factory _$VendorOptionCopyWith(
    _VendorOption value,
    $Res Function(_VendorOption) _then,
  ) = __$VendorOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, bool isArchived});
}

/// @nodoc
class __$VendorOptionCopyWithImpl<$Res>
    implements _$VendorOptionCopyWith<$Res> {
  __$VendorOptionCopyWithImpl(this._self, this._then);

  final _VendorOption _self;
  final $Res Function(_VendorOption) _then;

  /// Create a copy of VendorOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
  }) {
    return _then(
      _VendorOption(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        isArchived: null == isArchived
            ? _self.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
