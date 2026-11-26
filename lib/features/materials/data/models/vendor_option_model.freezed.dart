// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_option_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorOptionModel {
  String get id;
  String get name;
  bool get isArchived;

  /// Create a copy of VendorOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorOptionModelCopyWith<VendorOptionModel> get copyWith =>
      _$VendorOptionModelCopyWithImpl<VendorOptionModel>(
        this as VendorOptionModel,
        _$identity,
      );

  /// Serializes this VendorOptionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isArchived);

  @override
  String toString() {
    return 'VendorOptionModel(id: $id, name: $name, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class $VendorOptionModelCopyWith<$Res> {
  factory $VendorOptionModelCopyWith(
    VendorOptionModel value,
    $Res Function(VendorOptionModel) _then,
  ) = _$VendorOptionModelCopyWithImpl;
  @useResult
  $Res call({String id, String name, bool isArchived});
}

/// @nodoc
class _$VendorOptionModelCopyWithImpl<$Res>
    implements $VendorOptionModelCopyWith<$Res> {
  _$VendorOptionModelCopyWithImpl(this._self, this._then);

  final VendorOptionModel _self;
  final $Res Function(VendorOptionModel) _then;

  /// Create a copy of VendorOptionModel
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

/// Adds pattern-matching-related methods to [VendorOptionModel].
extension VendorOptionModelPatterns on VendorOptionModel {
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
    TResult Function(_VendorOptionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorOptionModel() when $default != null:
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
    TResult Function(_VendorOptionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorOptionModel():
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
    TResult? Function(_VendorOptionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorOptionModel() when $default != null:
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
      case _VendorOptionModel() when $default != null:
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
      case _VendorOptionModel():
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
      case _VendorOptionModel() when $default != null:
        return $default(_that.id, _that.name, _that.isArchived);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorOptionModel extends VendorOptionModel {
  const _VendorOptionModel({
    required this.id,
    required this.name,
    this.isArchived = false,
  }) : super._();
  factory _VendorOptionModel.fromJson(Map<String, dynamic> json) =>
      _$VendorOptionModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final bool isArchived;

  /// Create a copy of VendorOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorOptionModelCopyWith<_VendorOptionModel> get copyWith =>
      __$VendorOptionModelCopyWithImpl<_VendorOptionModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VendorOptionModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isArchived);

  @override
  String toString() {
    return 'VendorOptionModel(id: $id, name: $name, isArchived: $isArchived)';
  }
}

/// @nodoc
abstract mixin class _$VendorOptionModelCopyWith<$Res>
    implements $VendorOptionModelCopyWith<$Res> {
  factory _$VendorOptionModelCopyWith(
    _VendorOptionModel value,
    $Res Function(_VendorOptionModel) _then,
  ) = __$VendorOptionModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, bool isArchived});
}

/// @nodoc
class __$VendorOptionModelCopyWithImpl<$Res>
    implements _$VendorOptionModelCopyWith<$Res> {
  __$VendorOptionModelCopyWithImpl(this._self, this._then);

  final _VendorOptionModel _self;
  final $Res Function(_VendorOptionModel) _then;

  /// Create a copy of VendorOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
  }) {
    return _then(
      _VendorOptionModel(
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
