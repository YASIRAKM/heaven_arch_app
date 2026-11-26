// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_removal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientRemovalModel {
  bool get deleted;
  bool get archived;

  /// Create a copy of ClientRemovalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientRemovalModelCopyWith<ClientRemovalModel> get copyWith =>
      _$ClientRemovalModelCopyWithImpl<ClientRemovalModel>(
        this as ClientRemovalModel,
        _$identity,
      );

  /// Serializes this ClientRemovalModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientRemovalModel &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.archived, archived) ||
                other.archived == archived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, archived);

  @override
  String toString() {
    return 'ClientRemovalModel(deleted: $deleted, archived: $archived)';
  }
}

/// @nodoc
abstract mixin class $ClientRemovalModelCopyWith<$Res> {
  factory $ClientRemovalModelCopyWith(
    ClientRemovalModel value,
    $Res Function(ClientRemovalModel) _then,
  ) = _$ClientRemovalModelCopyWithImpl;
  @useResult
  $Res call({bool deleted, bool archived});
}

/// @nodoc
class _$ClientRemovalModelCopyWithImpl<$Res>
    implements $ClientRemovalModelCopyWith<$Res> {
  _$ClientRemovalModelCopyWithImpl(this._self, this._then);

  final ClientRemovalModel _self;
  final $Res Function(ClientRemovalModel) _then;

  /// Create a copy of ClientRemovalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? archived = null}) {
    return _then(
      _self.copyWith(
        deleted: null == deleted
            ? _self.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        archived: null == archived
            ? _self.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClientRemovalModel].
extension ClientRemovalModelPatterns on ClientRemovalModel {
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
    TResult Function(_ClientRemovalModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientRemovalModel() when $default != null:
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
    TResult Function(_ClientRemovalModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientRemovalModel():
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
    TResult? Function(_ClientRemovalModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientRemovalModel() when $default != null:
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
    TResult Function(bool deleted, bool archived)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientRemovalModel() when $default != null:
        return $default(_that.deleted, _that.archived);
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
    TResult Function(bool deleted, bool archived) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientRemovalModel():
        return $default(_that.deleted, _that.archived);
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
    TResult? Function(bool deleted, bool archived)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientRemovalModel() when $default != null:
        return $default(_that.deleted, _that.archived);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ClientRemovalModel extends ClientRemovalModel {
  const _ClientRemovalModel({required this.deleted, required this.archived})
    : super._();
  factory _ClientRemovalModel.fromJson(Map<String, dynamic> json) =>
      _$ClientRemovalModelFromJson(json);

  @override
  final bool deleted;
  @override
  final bool archived;

  /// Create a copy of ClientRemovalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientRemovalModelCopyWith<_ClientRemovalModel> get copyWith =>
      __$ClientRemovalModelCopyWithImpl<_ClientRemovalModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClientRemovalModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientRemovalModel &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.archived, archived) ||
                other.archived == archived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, archived);

  @override
  String toString() {
    return 'ClientRemovalModel(deleted: $deleted, archived: $archived)';
  }
}

/// @nodoc
abstract mixin class _$ClientRemovalModelCopyWith<$Res>
    implements $ClientRemovalModelCopyWith<$Res> {
  factory _$ClientRemovalModelCopyWith(
    _ClientRemovalModel value,
    $Res Function(_ClientRemovalModel) _then,
  ) = __$ClientRemovalModelCopyWithImpl;
  @override
  @useResult
  $Res call({bool deleted, bool archived});
}

/// @nodoc
class __$ClientRemovalModelCopyWithImpl<$Res>
    implements _$ClientRemovalModelCopyWith<$Res> {
  __$ClientRemovalModelCopyWithImpl(this._self, this._then);

  final _ClientRemovalModel _self;
  final $Res Function(_ClientRemovalModel) _then;

  /// Create a copy of ClientRemovalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? deleted = null, Object? archived = null}) {
    return _then(
      _ClientRemovalModel(
        deleted: null == deleted
            ? _self.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        archived: null == archived
            ? _self.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
