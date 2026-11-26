// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_access.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectAssignment {
  String get userId;
  String get fullName;
  String get email;
  MemberRole get role;
  DateTime get assignedAtUtc;

  /// Create a copy of ProjectAssignment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectAssignmentCopyWith<ProjectAssignment> get copyWith =>
      _$ProjectAssignmentCopyWithImpl<ProjectAssignment>(
        this as ProjectAssignment,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectAssignment &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.assignedAtUtc, assignedAtUtc) ||
                other.assignedAtUtc == assignedAtUtc));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, fullName, email, role, assignedAtUtc);

  @override
  String toString() {
    return 'ProjectAssignment(userId: $userId, fullName: $fullName, email: $email, role: $role, assignedAtUtc: $assignedAtUtc)';
  }
}

/// @nodoc
abstract mixin class $ProjectAssignmentCopyWith<$Res> {
  factory $ProjectAssignmentCopyWith(
    ProjectAssignment value,
    $Res Function(ProjectAssignment) _then,
  ) = _$ProjectAssignmentCopyWithImpl;
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    MemberRole role,
    DateTime assignedAtUtc,
  });
}

/// @nodoc
class _$ProjectAssignmentCopyWithImpl<$Res>
    implements $ProjectAssignmentCopyWith<$Res> {
  _$ProjectAssignmentCopyWithImpl(this._self, this._then);

  final ProjectAssignment _self;
  final $Res Function(ProjectAssignment) _then;

  /// Create a copy of ProjectAssignment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? role = null,
    Object? assignedAtUtc = null,
  }) {
    return _then(
      _self.copyWith(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        assignedAtUtc: null == assignedAtUtc
            ? _self.assignedAtUtc
            : assignedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ProjectAssignment].
extension ProjectAssignmentPatterns on ProjectAssignment {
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
    TResult Function(_ProjectAssignment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectAssignment() when $default != null:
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
    TResult Function(_ProjectAssignment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAssignment():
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
    TResult? Function(_ProjectAssignment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAssignment() when $default != null:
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
      String userId,
      String fullName,
      String email,
      MemberRole role,
      DateTime assignedAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectAssignment() when $default != null:
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.assignedAtUtc,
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
      String userId,
      String fullName,
      String email,
      MemberRole role,
      DateTime assignedAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAssignment():
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.assignedAtUtc,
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
      String userId,
      String fullName,
      String email,
      MemberRole role,
      DateTime assignedAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectAssignment() when $default != null:
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.assignedAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectAssignment implements ProjectAssignment {
  const _ProjectAssignment({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    required this.assignedAtUtc,
  });

  @override
  final String userId;
  @override
  final String fullName;
  @override
  final String email;
  @override
  final MemberRole role;
  @override
  final DateTime assignedAtUtc;

  /// Create a copy of ProjectAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectAssignmentCopyWith<_ProjectAssignment> get copyWith =>
      __$ProjectAssignmentCopyWithImpl<_ProjectAssignment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectAssignment &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.assignedAtUtc, assignedAtUtc) ||
                other.assignedAtUtc == assignedAtUtc));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, fullName, email, role, assignedAtUtc);

  @override
  String toString() {
    return 'ProjectAssignment(userId: $userId, fullName: $fullName, email: $email, role: $role, assignedAtUtc: $assignedAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$ProjectAssignmentCopyWith<$Res>
    implements $ProjectAssignmentCopyWith<$Res> {
  factory _$ProjectAssignmentCopyWith(
    _ProjectAssignment value,
    $Res Function(_ProjectAssignment) _then,
  ) = __$ProjectAssignmentCopyWithImpl;
  @override
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    MemberRole role,
    DateTime assignedAtUtc,
  });
}

/// @nodoc
class __$ProjectAssignmentCopyWithImpl<$Res>
    implements _$ProjectAssignmentCopyWith<$Res> {
  __$ProjectAssignmentCopyWithImpl(this._self, this._then);

  final _ProjectAssignment _self;
  final $Res Function(_ProjectAssignment) _then;

  /// Create a copy of ProjectAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? role = null,
    Object? assignedAtUtc = null,
  }) {
    return _then(
      _ProjectAssignment(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        assignedAtUtc: null == assignedAtUtc
            ? _self.assignedAtUtc
            : assignedAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
mixin _$BusinessMember {
  String get userId;
  String get fullName;
  String get email;
  MemberRole get role;
  bool get isActive;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BusinessMemberCopyWith<BusinessMember> get copyWith =>
      _$BusinessMemberCopyWithImpl<BusinessMember>(
        this as BusinessMember,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BusinessMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, fullName, email, role, isActive);

  @override
  String toString() {
    return 'BusinessMember(userId: $userId, fullName: $fullName, email: $email, role: $role, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $BusinessMemberCopyWith<$Res> {
  factory $BusinessMemberCopyWith(
    BusinessMember value,
    $Res Function(BusinessMember) _then,
  ) = _$BusinessMemberCopyWithImpl;
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    MemberRole role,
    bool isActive,
  });
}

/// @nodoc
class _$BusinessMemberCopyWithImpl<$Res>
    implements $BusinessMemberCopyWith<$Res> {
  _$BusinessMemberCopyWithImpl(this._self, this._then);

  final BusinessMember _self;
  final $Res Function(BusinessMember) _then;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? role = null,
    Object? isActive = null,
  }) {
    return _then(
      _self.copyWith(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [BusinessMember].
extension BusinessMemberPatterns on BusinessMember {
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
    TResult Function(_BusinessMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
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
    TResult Function(_BusinessMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember():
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
    TResult? Function(_BusinessMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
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
      String userId,
      String fullName,
      String email,
      MemberRole role,
      bool isActive,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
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
      String userId,
      String fullName,
      String email,
      MemberRole role,
      bool isActive,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember():
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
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
      String userId,
      String fullName,
      String email,
      MemberRole role,
      bool isActive,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BusinessMember() when $default != null:
        return $default(
          _that.userId,
          _that.fullName,
          _that.email,
          _that.role,
          _that.isActive,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BusinessMember implements BusinessMember {
  const _BusinessMember({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    required this.isActive,
  });

  @override
  final String userId;
  @override
  final String fullName;
  @override
  final String email;
  @override
  final MemberRole role;
  @override
  final bool isActive;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BusinessMemberCopyWith<_BusinessMember> get copyWith =>
      __$BusinessMemberCopyWithImpl<_BusinessMember>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BusinessMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, fullName, email, role, isActive);

  @override
  String toString() {
    return 'BusinessMember(userId: $userId, fullName: $fullName, email: $email, role: $role, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$BusinessMemberCopyWith<$Res>
    implements $BusinessMemberCopyWith<$Res> {
  factory _$BusinessMemberCopyWith(
    _BusinessMember value,
    $Res Function(_BusinessMember) _then,
  ) = __$BusinessMemberCopyWithImpl;
  @override
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    MemberRole role,
    bool isActive,
  });
}

/// @nodoc
class __$BusinessMemberCopyWithImpl<$Res>
    implements _$BusinessMemberCopyWith<$Res> {
  __$BusinessMemberCopyWithImpl(this._self, this._then);

  final _BusinessMember _self;
  final $Res Function(_BusinessMember) _then;

  /// Create a copy of BusinessMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? role = null,
    Object? isActive = null,
  }) {
    return _then(
      _BusinessMember(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _self.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        isActive: null == isActive
            ? _self.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$ClientOption {
  String get id;
  String get name;
  bool get isArchived;
  String? get place;

  /// Create a copy of ClientOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClientOptionCopyWith<ClientOption> get copyWith =>
      _$ClientOptionCopyWithImpl<ClientOption>(
        this as ClientOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClientOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.place, place) || other.place == place));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isArchived, place);

  @override
  String toString() {
    return 'ClientOption(id: $id, name: $name, isArchived: $isArchived, place: $place)';
  }
}

/// @nodoc
abstract mixin class $ClientOptionCopyWith<$Res> {
  factory $ClientOptionCopyWith(
    ClientOption value,
    $Res Function(ClientOption) _then,
  ) = _$ClientOptionCopyWithImpl;
  @useResult
  $Res call({String id, String name, bool isArchived, String? place});
}

/// @nodoc
class _$ClientOptionCopyWithImpl<$Res> implements $ClientOptionCopyWith<$Res> {
  _$ClientOptionCopyWithImpl(this._self, this._then);

  final ClientOption _self;
  final $Res Function(ClientOption) _then;

  /// Create a copy of ClientOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
    Object? place = freezed,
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
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClientOption].
extension ClientOptionPatterns on ClientOption {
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
    TResult Function(_ClientOption value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientOption() when $default != null:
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
    TResult Function(_ClientOption value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientOption():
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
    TResult? Function(_ClientOption value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientOption() when $default != null:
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
    TResult Function(String id, String name, bool isArchived, String? place)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClientOption() when $default != null:
        return $default(_that.id, _that.name, _that.isArchived, _that.place);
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
    TResult Function(String id, String name, bool isArchived, String? place)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientOption():
        return $default(_that.id, _that.name, _that.isArchived, _that.place);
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
    TResult? Function(String id, String name, bool isArchived, String? place)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClientOption() when $default != null:
        return $default(_that.id, _that.name, _that.isArchived, _that.place);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ClientOption implements ClientOption {
  const _ClientOption({
    required this.id,
    required this.name,
    required this.isArchived,
    this.place,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final bool isArchived;
  @override
  final String? place;

  /// Create a copy of ClientOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClientOptionCopyWith<_ClientOption> get copyWith =>
      __$ClientOptionCopyWithImpl<_ClientOption>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClientOption &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.place, place) || other.place == place));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isArchived, place);

  @override
  String toString() {
    return 'ClientOption(id: $id, name: $name, isArchived: $isArchived, place: $place)';
  }
}

/// @nodoc
abstract mixin class _$ClientOptionCopyWith<$Res>
    implements $ClientOptionCopyWith<$Res> {
  factory _$ClientOptionCopyWith(
    _ClientOption value,
    $Res Function(_ClientOption) _then,
  ) = __$ClientOptionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, bool isArchived, String? place});
}

/// @nodoc
class __$ClientOptionCopyWithImpl<$Res>
    implements _$ClientOptionCopyWith<$Res> {
  __$ClientOptionCopyWithImpl(this._self, this._then);

  final _ClientOption _self;
  final $Res Function(_ClientOption) _then;

  /// Create a copy of ClientOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isArchived = null,
    Object? place = freezed,
  }) {
    return _then(
      _ClientOption(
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
        place: freezed == place
            ? _self.place
            : place // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
