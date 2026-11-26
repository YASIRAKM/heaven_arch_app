// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationProject {
  String get id;
  String get name;
  String get clientName;
  bool get isClosed;

  /// Create a copy of QuotationProject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuotationProjectCopyWith<QuotationProject> get copyWith =>
      _$QuotationProjectCopyWithImpl<QuotationProject>(
        this as QuotationProject,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuotationProject &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.isClosed, isClosed) ||
                other.isClosed == isClosed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, clientName, isClosed);

  @override
  String toString() {
    return 'QuotationProject(id: $id, name: $name, clientName: $clientName, isClosed: $isClosed)';
  }
}

/// @nodoc
abstract mixin class $QuotationProjectCopyWith<$Res> {
  factory $QuotationProjectCopyWith(
    QuotationProject value,
    $Res Function(QuotationProject) _then,
  ) = _$QuotationProjectCopyWithImpl;
  @useResult
  $Res call({String id, String name, String clientName, bool isClosed});
}

/// @nodoc
class _$QuotationProjectCopyWithImpl<$Res>
    implements $QuotationProjectCopyWith<$Res> {
  _$QuotationProjectCopyWithImpl(this._self, this._then);

  final QuotationProject _self;
  final $Res Function(QuotationProject) _then;

  /// Create a copy of QuotationProject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientName = null,
    Object? isClosed = null,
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
        isClosed: null == isClosed
            ? _self.isClosed
            : isClosed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [QuotationProject].
extension QuotationProjectPatterns on QuotationProject {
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
    TResult Function(_QuotationProject value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationProject() when $default != null:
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
    TResult Function(_QuotationProject value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProject():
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
    TResult? Function(_QuotationProject value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProject() when $default != null:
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
    TResult Function(String id, String name, String clientName, bool isClosed)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QuotationProject() when $default != null:
        return $default(_that.id, _that.name, _that.clientName, _that.isClosed);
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
    TResult Function(String id, String name, String clientName, bool isClosed)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProject():
        return $default(_that.id, _that.name, _that.clientName, _that.isClosed);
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
    TResult? Function(String id, String name, String clientName, bool isClosed)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QuotationProject() when $default != null:
        return $default(_that.id, _that.name, _that.clientName, _that.isClosed);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _QuotationProject implements QuotationProject {
  const _QuotationProject({
    required this.id,
    required this.name,
    required this.clientName,
    this.isClosed = false,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final String clientName;
  @override
  @JsonKey()
  final bool isClosed;

  /// Create a copy of QuotationProject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuotationProjectCopyWith<_QuotationProject> get copyWith =>
      __$QuotationProjectCopyWithImpl<_QuotationProject>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuotationProject &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.isClosed, isClosed) ||
                other.isClosed == isClosed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, clientName, isClosed);

  @override
  String toString() {
    return 'QuotationProject(id: $id, name: $name, clientName: $clientName, isClosed: $isClosed)';
  }
}

/// @nodoc
abstract mixin class _$QuotationProjectCopyWith<$Res>
    implements $QuotationProjectCopyWith<$Res> {
  factory _$QuotationProjectCopyWith(
    _QuotationProject value,
    $Res Function(_QuotationProject) _then,
  ) = __$QuotationProjectCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String clientName, bool isClosed});
}

/// @nodoc
class __$QuotationProjectCopyWithImpl<$Res>
    implements _$QuotationProjectCopyWith<$Res> {
  __$QuotationProjectCopyWithImpl(this._self, this._then);

  final _QuotationProject _self;
  final $Res Function(_QuotationProject) _then;

  /// Create a copy of QuotationProject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? clientName = null,
    Object? isClosed = null,
  }) {
    return _then(
      _QuotationProject(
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
        isClosed: null == isClosed
            ? _self.isClosed
            : isClosed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
