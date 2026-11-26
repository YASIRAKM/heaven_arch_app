// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_cash_account_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorCashAccountModel {
  String get id;
  String get name;
  String get type;
  bool get isDefault;
  bool get isActive;

  /// Create a copy of VendorCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VendorCashAccountModelCopyWith<VendorCashAccountModel> get copyWith =>
      _$VendorCashAccountModelCopyWithImpl<VendorCashAccountModel>(
        this as VendorCashAccountModel,
        _$identity,
      );

  /// Serializes this VendorCashAccountModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VendorCashAccountModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, isDefault, isActive);

  @override
  String toString() {
    return 'VendorCashAccountModel(id: $id, name: $name, type: $type, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $VendorCashAccountModelCopyWith<$Res> {
  factory $VendorCashAccountModelCopyWith(
    VendorCashAccountModel value,
    $Res Function(VendorCashAccountModel) _then,
  ) = _$VendorCashAccountModelCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String type,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class _$VendorCashAccountModelCopyWithImpl<$Res>
    implements $VendorCashAccountModelCopyWith<$Res> {
  _$VendorCashAccountModelCopyWithImpl(this._self, this._then);

  final VendorCashAccountModel _self;
  final $Res Function(VendorCashAccountModel) _then;

  /// Create a copy of VendorCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? isDefault = null,
    Object? isActive = null,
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
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [VendorCashAccountModel].
extension VendorCashAccountModelPatterns on VendorCashAccountModel {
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
    TResult Function(_VendorCashAccountModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccountModel() when $default != null:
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
    TResult Function(_VendorCashAccountModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccountModel():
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
    TResult? Function(_VendorCashAccountModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccountModel() when $default != null:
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
      String name,
      String type,
      bool isDefault,
      bool isActive,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccountModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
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
      String name,
      String type,
      bool isDefault,
      bool isActive,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccountModel():
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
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
      String name,
      String type,
      bool isDefault,
      bool isActive,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VendorCashAccountModel() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.type,
          _that.isDefault,
          _that.isActive,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VendorCashAccountModel extends VendorCashAccountModel {
  const _VendorCashAccountModel({
    required this.id,
    required this.name,
    required this.type,
    required this.isDefault,
    required this.isActive,
  }) : super._();
  factory _VendorCashAccountModel.fromJson(Map<String, dynamic> json) =>
      _$VendorCashAccountModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String type;
  @override
  final bool isDefault;
  @override
  final bool isActive;

  /// Create a copy of VendorCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VendorCashAccountModelCopyWith<_VendorCashAccountModel> get copyWith =>
      __$VendorCashAccountModelCopyWithImpl<_VendorCashAccountModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$VendorCashAccountModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VendorCashAccountModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, isDefault, isActive);

  @override
  String toString() {
    return 'VendorCashAccountModel(id: $id, name: $name, type: $type, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$VendorCashAccountModelCopyWith<$Res>
    implements $VendorCashAccountModelCopyWith<$Res> {
  factory _$VendorCashAccountModelCopyWith(
    _VendorCashAccountModel value,
    $Res Function(_VendorCashAccountModel) _then,
  ) = __$VendorCashAccountModelCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String type,
    bool isDefault,
    bool isActive,
  });
}

/// @nodoc
class __$VendorCashAccountModelCopyWithImpl<$Res>
    implements _$VendorCashAccountModelCopyWith<$Res> {
  __$VendorCashAccountModelCopyWithImpl(this._self, this._then);

  final _VendorCashAccountModel _self;
  final $Res Function(_VendorCashAccountModel) _then;

  /// Create a copy of VendorCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _VendorCashAccountModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        isDefault: null == isDefault
            ? _self.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
