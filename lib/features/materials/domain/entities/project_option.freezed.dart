// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectOption {
  String get id;
  String get name;
  String get clientName;

  /// Create a copy of ProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectOptionCopyWith<ProjectOption> get copyWith =>
      _$ProjectOptionCopyWithImpl<ProjectOption>(
        this as ProjectOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, clientName);

  @override
  String toString() {
    return 'ProjectOption(id: $id, name: $name, clientName: $clientName)';
  }
}

/// @nodoc
abstract mixin class $ProjectOptionCopyWith<$Res> {
  factory $ProjectOptionCopyWith(
    ProjectOption value,
    $Res Function(ProjectOption) _then,
  ) = _$ProjectOptionCopyWithImpl;
  @useResult
  $Res call({String id, String name, String clientName});
}

/// @nodoc
class _$ProjectOptionCopyWithImpl<$Res>
    implements $ProjectOptionCopyWith<$Res> {
  _$ProjectOptionCopyWithImpl(this._self, this._then);

  final ProjectOption _self;
  final $Res Function(ProjectOption) _then;

  /// Create a copy of ProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientName = null,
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
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectOption].
extension ProjectOptionPatterns on ProjectOption {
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
    TResult Function(_ProjectOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectOption() when $default != null:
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
    TResult Function(_ProjectOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectOption():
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
    TResult? Function(_ProjectOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectOption() when $default != null:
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
    TResult Function(String id, String name, String clientName)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectOption() when $default != null:
        return $default(_that.id, _that.name, _that.clientName);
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
    TResult Function(String id, String name, String clientName) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectOption():
        return $default(_that.id, _that.name, _that.clientName);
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
    TResult? Function(String id, String name, String clientName)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectOption() when $default != null:
        return $default(_that.id, _that.name, _that.clientName);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectOption implements ProjectOption {
  const _ProjectOption({
    required this.id,
    required this.name,
    required this.clientName,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final String clientName;

  /// Create a copy of ProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectOptionCopyWith<_ProjectOption> get copyWith =>
      __$ProjectOptionCopyWithImpl<_ProjectOption>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, clientName);

  @override
  String toString() {
    return 'ProjectOption(id: $id, name: $name, clientName: $clientName)';
  }
}

/// @nodoc
abstract mixin class _$ProjectOptionCopyWith<$Res>
    implements $ProjectOptionCopyWith<$Res> {
  factory _$ProjectOptionCopyWith(
    _ProjectOption value,
    $Res Function(_ProjectOption) _then,
  ) = __$ProjectOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String clientName});
}

/// @nodoc
class __$ProjectOptionCopyWithImpl<$Res>
    implements _$ProjectOptionCopyWith<$Res> {
  __$ProjectOptionCopyWithImpl(this._self, this._then);

  final _ProjectOption _self;
  final $Res Function(_ProjectOption) _then;

  /// Create a copy of ProjectOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientName = null,
  }) {
    return _then(
      _ProjectOption(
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
      ),
    );
  }
}
