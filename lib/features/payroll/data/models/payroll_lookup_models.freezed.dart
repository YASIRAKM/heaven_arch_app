// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_lookup_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollEmployeeOptionModel {
  String get id;
  String get fullName;
  String? get role;

  /// Create a copy of PayrollEmployeeOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollEmployeeOptionModelCopyWith<PayrollEmployeeOptionModel>
  get copyWith =>
      _$PayrollEmployeeOptionModelCopyWithImpl<PayrollEmployeeOptionModel>(
        this as PayrollEmployeeOptionModel,
        _$identity,
      );

  /// Serializes this PayrollEmployeeOptionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollEmployeeOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role);

  @override
  String toString() {
    return 'PayrollEmployeeOptionModel(id: $id, fullName: $fullName, role: $role)';
  }
}

/// @nodoc
abstract mixin class $PayrollEmployeeOptionModelCopyWith<$Res> {
  factory $PayrollEmployeeOptionModelCopyWith(
    PayrollEmployeeOptionModel value,
    $Res Function(PayrollEmployeeOptionModel) _then,
  ) = _$PayrollEmployeeOptionModelCopyWithImpl;
  @useResult
  $Res call({String id, String fullName, String? role});
}

/// @nodoc
class _$PayrollEmployeeOptionModelCopyWithImpl<$Res>
    implements $PayrollEmployeeOptionModelCopyWith<$Res> {
  _$PayrollEmployeeOptionModelCopyWithImpl(this._self, this._then);

  final PayrollEmployeeOptionModel _self;
  final $Res Function(PayrollEmployeeOptionModel) _then;

  /// Create a copy of PayrollEmployeeOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PayrollEmployeeOptionModel].
extension PayrollEmployeeOptionModelPatterns on PayrollEmployeeOptionModel {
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
    TResult Function(_PayrollEmployeeOptionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOptionModel() when $default != null:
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
    TResult Function(_PayrollEmployeeOptionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOptionModel():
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
    TResult? Function(_PayrollEmployeeOptionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOptionModel() when $default != null:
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
    TResult Function(String id, String fullName, String? role)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOptionModel() when $default != null:
        return $default(_that.id, _that.fullName, _that.role);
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
    TResult Function(String id, String fullName, String? role) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOptionModel():
        return $default(_that.id, _that.fullName, _that.role);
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
    TResult? Function(String id, String fullName, String? role)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollEmployeeOptionModel() when $default != null:
        return $default(_that.id, _that.fullName, _that.role);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollEmployeeOptionModel extends PayrollEmployeeOptionModel {
  const _PayrollEmployeeOptionModel({
    required this.id,
    required this.fullName,
    this.role,
  }) : super._();
  factory _PayrollEmployeeOptionModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollEmployeeOptionModelFromJson(json);

  @override
  final String id;
  @override
  final String fullName;
  @override
  final String? role;

  /// Create a copy of PayrollEmployeeOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollEmployeeOptionModelCopyWith<_PayrollEmployeeOptionModel>
  get copyWith =>
      __$PayrollEmployeeOptionModelCopyWithImpl<_PayrollEmployeeOptionModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollEmployeeOptionModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollEmployeeOptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role);

  @override
  String toString() {
    return 'PayrollEmployeeOptionModel(id: $id, fullName: $fullName, role: $role)';
  }
}

/// @nodoc
abstract mixin class _$PayrollEmployeeOptionModelCopyWith<$Res>
    implements $PayrollEmployeeOptionModelCopyWith<$Res> {
  factory _$PayrollEmployeeOptionModelCopyWith(
    _PayrollEmployeeOptionModel value,
    $Res Function(_PayrollEmployeeOptionModel) _then,
  ) = __$PayrollEmployeeOptionModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String fullName, String? role});
}

/// @nodoc
class __$PayrollEmployeeOptionModelCopyWithImpl<$Res>
    implements _$PayrollEmployeeOptionModelCopyWith<$Res> {
  __$PayrollEmployeeOptionModelCopyWithImpl(this._self, this._then);

  final _PayrollEmployeeOptionModel _self;
  final $Res Function(_PayrollEmployeeOptionModel) _then;

  /// Create a copy of PayrollEmployeeOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = freezed,
  }) {
    return _then(
      _PayrollEmployeeOptionModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$PayrollCashAccountModel {
  String get id;
  String get name;
  bool get isDefault;
  bool get isActive;

  /// Create a copy of PayrollCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollCashAccountModelCopyWith<PayrollCashAccountModel> get copyWith =>
      _$PayrollCashAccountModelCopyWithImpl<PayrollCashAccountModel>(
        this as PayrollCashAccountModel,
        _$identity,
      );

  /// Serializes this PayrollCashAccountModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollCashAccountModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isDefault, isActive);

  @override
  String toString() {
    return 'PayrollCashAccountModel(id: $id, name: $name, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $PayrollCashAccountModelCopyWith<$Res> {
  factory $PayrollCashAccountModelCopyWith(
    PayrollCashAccountModel value,
    $Res Function(PayrollCashAccountModel) _then,
  ) = _$PayrollCashAccountModelCopyWithImpl;
  @useResult
  $Res call({String id, String name, bool isDefault, bool isActive});
}

/// @nodoc
class _$PayrollCashAccountModelCopyWithImpl<$Res>
    implements $PayrollCashAccountModelCopyWith<$Res> {
  _$PayrollCashAccountModelCopyWithImpl(this._self, this._then);

  final PayrollCashAccountModel _self;
  final $Res Function(PayrollCashAccountModel) _then;

  /// Create a copy of PayrollCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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

/// Adds pattern-matching-related methods to [PayrollCashAccountModel].
extension PayrollCashAccountModelPatterns on PayrollCashAccountModel {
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
    TResult Function(_PayrollCashAccountModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccountModel() when $default != null:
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
    TResult Function(_PayrollCashAccountModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccountModel():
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
    TResult? Function(_PayrollCashAccountModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccountModel() when $default != null:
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
    TResult Function(String id, String name, bool isDefault, bool isActive)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccountModel() when $default != null:
        return $default(_that.id, _that.name, _that.isDefault, _that.isActive);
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
    TResult Function(String id, String name, bool isDefault, bool isActive)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccountModel():
        return $default(_that.id, _that.name, _that.isDefault, _that.isActive);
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
    TResult? Function(String id, String name, bool isDefault, bool isActive)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollCashAccountModel() when $default != null:
        return $default(_that.id, _that.name, _that.isDefault, _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollCashAccountModel extends PayrollCashAccountModel {
  const _PayrollCashAccountModel({
    required this.id,
    required this.name,
    required this.isDefault,
    required this.isActive,
  }) : super._();
  factory _PayrollCashAccountModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollCashAccountModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final bool isDefault;
  @override
  final bool isActive;

  /// Create a copy of PayrollCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollCashAccountModelCopyWith<_PayrollCashAccountModel> get copyWith =>
      __$PayrollCashAccountModelCopyWithImpl<_PayrollCashAccountModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollCashAccountModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollCashAccountModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isDefault, isActive);

  @override
  String toString() {
    return 'PayrollCashAccountModel(id: $id, name: $name, isDefault: $isDefault, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$PayrollCashAccountModelCopyWith<$Res>
    implements $PayrollCashAccountModelCopyWith<$Res> {
  factory _$PayrollCashAccountModelCopyWith(
    _PayrollCashAccountModel value,
    $Res Function(_PayrollCashAccountModel) _then,
  ) = __$PayrollCashAccountModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, bool isDefault, bool isActive});
}

/// @nodoc
class __$PayrollCashAccountModelCopyWithImpl<$Res>
    implements _$PayrollCashAccountModelCopyWith<$Res> {
  __$PayrollCashAccountModelCopyWithImpl(this._self, this._then);

  final _PayrollCashAccountModel _self;
  final $Res Function(_PayrollCashAccountModel) _then;

  /// Create a copy of PayrollCashAccountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isDefault = null,
    Object? isActive = null,
  }) {
    return _then(
      _PayrollCashAccountModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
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
