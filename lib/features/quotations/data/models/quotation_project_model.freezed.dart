// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_project_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationProjectModel {
  String get id;
  String get name;
  String get clientName;
  String? get status;

  /// Create a copy of QuotationProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationProjectModelCopyWith<QuotationProjectModel> get copyWith =>
      _$QuotationProjectModelCopyWithImpl<QuotationProjectModel>(
        this as QuotationProjectModel,
        _$identity,
      );

  /// Serializes this QuotationProjectModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationProjectModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, clientName, status);

  @override
  String toString() {
    return 'QuotationProjectModel(id: $id, name: $name, clientName: $clientName, status: $status)';
  }
}

/// @nodoc
abstract mixin class $QuotationProjectModelCopyWith<$Res> {
  factory $QuotationProjectModelCopyWith(
    QuotationProjectModel value,
    $Res Function(QuotationProjectModel) _then,
  ) = _$QuotationProjectModelCopyWithImpl;
  @useResult
  $Res call({String id, String name, String clientName, String? status});
}

/// @nodoc
class _$QuotationProjectModelCopyWithImpl<$Res>
    implements $QuotationProjectModelCopyWith<$Res> {
  _$QuotationProjectModelCopyWithImpl(this._self, this._then);

  final QuotationProjectModel _self;
  final $Res Function(QuotationProjectModel) _then;

  /// Create a copy of QuotationProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientName = null,
    Object? status = freezed,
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
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationProjectModel].
extension QuotationProjectModelPatterns on QuotationProjectModel {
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
    TResult Function(_QuotationProjectModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationProjectModel() when $default != null:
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
    TResult Function(_QuotationProjectModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProjectModel():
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
    TResult? Function(_QuotationProjectModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProjectModel() when $default != null:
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
    TResult Function(String id, String name, String clientName, String? status)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationProjectModel() when $default != null:
        return $default(_that.id, _that.name, _that.clientName, _that.status);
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
    TResult Function(String id, String name, String clientName, String? status)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProjectModel():
        return $default(_that.id, _that.name, _that.clientName, _that.status);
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
      String clientName,
      String? status,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProjectModel() when $default != null:
        return $default(_that.id, _that.name, _that.clientName, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QuotationProjectModel extends QuotationProjectModel {
  const _QuotationProjectModel({
    required this.id,
    required this.name,
    required this.clientName,
    this.status,
  }) : super._();
  factory _QuotationProjectModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationProjectModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String clientName;
  @override
  final String? status;

  /// Create a copy of QuotationProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationProjectModelCopyWith<_QuotationProjectModel> get copyWith =>
      __$QuotationProjectModelCopyWithImpl<_QuotationProjectModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$QuotationProjectModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationProjectModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, clientName, status);

  @override
  String toString() {
    return 'QuotationProjectModel(id: $id, name: $name, clientName: $clientName, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$QuotationProjectModelCopyWith<$Res>
    implements $QuotationProjectModelCopyWith<$Res> {
  factory _$QuotationProjectModelCopyWith(
    _QuotationProjectModel value,
    $Res Function(_QuotationProjectModel) _then,
  ) = __$QuotationProjectModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String clientName, String? status});
}

/// @nodoc
class __$QuotationProjectModelCopyWithImpl<$Res>
    implements _$QuotationProjectModelCopyWith<$Res> {
  __$QuotationProjectModelCopyWithImpl(this._self, this._then);

  final _QuotationProjectModel _self;
  final $Res Function(_QuotationProjectModel) _then;

  /// Create a copy of QuotationProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientName = null,
    Object? status = freezed,
  }) {
    return _then(
      _QuotationProjectModel(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _self.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
