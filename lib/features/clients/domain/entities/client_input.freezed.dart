// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientInput {
  String get name;
  String? get place;
  String? get phone;
  String? get email;
  String? get notes;

  /// Create a copy of ClientInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientInputCopyWith<ClientInput> get copyWith =>
      _$ClientInputCopyWithImpl<ClientInput>(this as ClientInput, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientInput &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, name, place, phone, email, notes);

  @override
  String toString() {
    return 'ClientInput(name: $name, place: $place, phone: $phone, email: $email, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $ClientInputCopyWith<$Res> {
  factory $ClientInputCopyWith(
    ClientInput value,
    $Res Function(ClientInput) _then,
  ) = _$ClientInputCopyWithImpl;
  @useResult
  $Res call({
    String name,
    String? place,
    String? phone,
    String? email,
    String? notes,
  });
}

/// @nodoc
class _$ClientInputCopyWithImpl<$Res> implements $ClientInputCopyWith<$Res> {
  _$ClientInputCopyWithImpl(this._self, this._then);

  final ClientInput _self;
  final $Res Function(ClientInput) _then;

  /// Create a copy of ClientInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? place = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _self.copyWith(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClientInput].
extension ClientInputPatterns on ClientInput {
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
    TResult Function(_ClientInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientInput() when $default != null:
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
    TResult Function(_ClientInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientInput():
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
    TResult? Function(_ClientInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientInput() when $default != null:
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
      String name,
      String? place,
      String? phone,
      String? email,
      String? notes,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientInput() when $default != null:
        return $default(
          _that.name,
          _that.place,
          _that.phone,
          _that.email,
          _that.notes,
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
      String name,
      String? place,
      String? phone,
      String? email,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientInput():
        return $default(
          _that.name,
          _that.place,
          _that.phone,
          _that.email,
          _that.notes,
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
      String name,
      String? place,
      String? phone,
      String? email,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientInput() when $default != null:
        return $default(
          _that.name,
          _that.place,
          _that.phone,
          _that.email,
          _that.notes,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ClientInput implements ClientInput {
  const _ClientInput({
    required this.name,
    this.place,
    this.phone,
    this.email,
    this.notes,
  });

  @override
  final String name;
  @override
  final String? place;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? notes;

  /// Create a copy of ClientInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientInputCopyWith<_ClientInput> get copyWith =>
      __$ClientInputCopyWithImpl<_ClientInput>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientInput &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, name, place, phone, email, notes);

  @override
  String toString() {
    return 'ClientInput(name: $name, place: $place, phone: $phone, email: $email, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$ClientInputCopyWith<$Res>
    implements $ClientInputCopyWith<$Res> {
  factory _$ClientInputCopyWith(
    _ClientInput value,
    $Res Function(_ClientInput) _then,
  ) = __$ClientInputCopyWithImpl;
  @override
  @useResult
  $Res call({
    String name,
    String? place,
    String? phone,
    String? email,
    String? notes,
  });
}

/// @nodoc
class __$ClientInputCopyWithImpl<$Res> implements _$ClientInputCopyWith<$Res> {
  __$ClientInputCopyWithImpl(this._self, this._then);

  final _ClientInput _self;
  final $Res Function(_ClientInput) _then;

  /// Create a copy of ClientInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? place = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _ClientInput(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
