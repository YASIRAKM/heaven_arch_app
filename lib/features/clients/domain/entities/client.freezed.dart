// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Client {
  String get id;
  String get name;
  bool get isArchived;

  /// Non-archived projects owned by this client, as counted by the server.
  int get projectCount;
  DateTime get createdAtUtc;
  DateTime get updatedAtUtc;
  String? get place;
  String? get phone;
  String? get email;
  String? get notes;

  /// Create a copy of Client
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientCopyWith<Client> get copyWith =>
      _$ClientCopyWithImpl<Client>(this as Client, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Client &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.projectCount, projectCount) ||
                other.projectCount == projectCount) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    isArchived,
    projectCount,
    createdAtUtc,
    updatedAtUtc,
    place,
    phone,
    email,
    notes,
  );

  @override
  String toString() {
    return 'Client(id: $id, name: $name, isArchived: $isArchived, projectCount: $projectCount, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, place: $place, phone: $phone, email: $email, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $ClientCopyWith<$Res> {
  factory $ClientCopyWith(Client value, $Res Function(Client) _then) =
      _$ClientCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    bool isArchived,
    int projectCount,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? place,
    String? phone,
    String? email,
    String? notes,
  });
}

/// @nodoc
class _$ClientCopyWithImpl<$Res> implements $ClientCopyWith<$Res> {
  _$ClientCopyWithImpl(this._self, this._then);

  final Client _self;
  final $Res Function(Client) _then;

  /// Create a copy of Client
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
    Object? projectCount = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? place = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? notes = freezed,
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
        projectCount: null == projectCount
            ? _self.projectCount
            : projectCount // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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

/// Adds pattern-matching-related methods to [Client].
extension ClientPatterns on Client {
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
    TResult Function(_Client value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Client() when $default != null:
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
    TResult Function(_Client value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Client():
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
    TResult? Function(_Client value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Client() when $default != null:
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
      bool isArchived,
      int projectCount,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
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
      case _Client() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.isArchived,
          _that.projectCount,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String id,
      String name,
      bool isArchived,
      int projectCount,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? place,
      String? phone,
      String? email,
      String? notes,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Client():
        return $default(
          _that.id,
          _that.name,
          _that.isArchived,
          _that.projectCount,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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
      String id,
      String name,
      bool isArchived,
      int projectCount,
      DateTime createdAtUtc,
      DateTime updatedAtUtc,
      String? place,
      String? phone,
      String? email,
      String? notes,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Client() when $default != null:
        return $default(
          _that.id,
          _that.name,
          _that.isArchived,
          _that.projectCount,
          _that.createdAtUtc,
          _that.updatedAtUtc,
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

class _Client implements Client {
  const _Client({
    required this.id,
    required this.name,
    required this.isArchived,
    required this.projectCount,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.place,
    this.phone,
    this.email,
    this.notes,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final bool isArchived;

  /// Non-archived projects owned by this client, as counted by the server.
  @override
  final int projectCount;
  @override
  final DateTime createdAtUtc;
  @override
  final DateTime updatedAtUtc;
  @override
  final String? place;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? notes;

  /// Create a copy of Client
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientCopyWith<_Client> get copyWith =>
      __$ClientCopyWithImpl<_Client>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Client &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.projectCount, projectCount) ||
                other.projectCount == projectCount) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.updatedAtUtc, updatedAtUtc) ||
                other.updatedAtUtc == updatedAtUtc) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    isArchived,
    projectCount,
    createdAtUtc,
    updatedAtUtc,
    place,
    phone,
    email,
    notes,
  );

  @override
  String toString() {
    return 'Client(id: $id, name: $name, isArchived: $isArchived, projectCount: $projectCount, createdAtUtc: $createdAtUtc, updatedAtUtc: $updatedAtUtc, place: $place, phone: $phone, email: $email, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$ClientCopyWith<$Res> implements $ClientCopyWith<$Res> {
  factory _$ClientCopyWith(_Client value, $Res Function(_Client) _then) =
      __$ClientCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    bool isArchived,
    int projectCount,
    DateTime createdAtUtc,
    DateTime updatedAtUtc,
    String? place,
    String? phone,
    String? email,
    String? notes,
  });
}

/// @nodoc
class __$ClientCopyWithImpl<$Res> implements _$ClientCopyWith<$Res> {
  __$ClientCopyWithImpl(this._self, this._then);

  final _Client _self;
  final $Res Function(_Client) _then;

  /// Create a copy of Client
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
    Object? projectCount = null,
    Object? createdAtUtc = null,
    Object? updatedAtUtc = null,
    Object? place = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _Client(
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
        projectCount: null == projectCount
            ? _self.projectCount
            : projectCount // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAtUtc: null == updatedAtUtc
            ? _self.updatedAtUtc
            : updatedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
