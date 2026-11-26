// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Failure {
  String get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FailureCopyWith<Failure> get copyWith =>
      _$FailureCopyWithImpl<Failure>(this as Failure, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Failure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Failure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $FailureCopyWith<$Res> {
  factory $FailureCopyWith(Failure value, $Res Function(Failure) _then) =
      _$FailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$FailureCopyWithImpl<$Res> implements $FailureCopyWith<$Res> {
  _$FailureCopyWithImpl(this._self, this._then);

  final Failure _self;
  final $Res Function(Failure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _self.copyWith(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Failure].
extension FailurePatterns on Failure {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ValidationFailure value)? validation,
    TResult Function(BusinessRuleFailure value)? businessRule,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ConflictFailure value)? conflict,
    TResult Function(InvalidStateFailure value)? invalidState,
    TResult Function(RateLimitedFailure value)? rateLimited,
    TResult Function(ServerFailure value)? server,
    TResult Function(NetworkFailure value)? network,
    TResult Function(CacheFailure value)? cache,
    TResult Function(FileAccessFailure value)? fileAccess,
    TResult Function(UnexpectedFailure value)? unexpected,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ValidationFailure() when validation != null:
        return validation(_that);
      case BusinessRuleFailure() when businessRule != null:
        return businessRule(_that);
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that);
      case ForbiddenFailure() when forbidden != null:
        return forbidden(_that);
      case NotFoundFailure() when notFound != null:
        return notFound(_that);
      case ConflictFailure() when conflict != null:
        return conflict(_that);
      case InvalidStateFailure() when invalidState != null:
        return invalidState(_that);
      case RateLimitedFailure() when rateLimited != null:
        return rateLimited(_that);
      case ServerFailure() when server != null:
        return server(_that);
      case NetworkFailure() when network != null:
        return network(_that);
      case CacheFailure() when cache != null:
        return cache(_that);
      case FileAccessFailure() when fileAccess != null:
        return fileAccess(_that);
      case UnexpectedFailure() when unexpected != null:
        return unexpected(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(BusinessRuleFailure value) businessRule,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ConflictFailure value) conflict,
    required TResult Function(InvalidStateFailure value) invalidState,
    required TResult Function(RateLimitedFailure value) rateLimited,
    required TResult Function(ServerFailure value) server,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(FileAccessFailure value) fileAccess,
    required TResult Function(UnexpectedFailure value) unexpected,
  }) {
    final _that = this;
    switch (_that) {
      case ValidationFailure():
        return validation(_that);
      case BusinessRuleFailure():
        return businessRule(_that);
      case UnauthorizedFailure():
        return unauthorized(_that);
      case ForbiddenFailure():
        return forbidden(_that);
      case NotFoundFailure():
        return notFound(_that);
      case ConflictFailure():
        return conflict(_that);
      case InvalidStateFailure():
        return invalidState(_that);
      case RateLimitedFailure():
        return rateLimited(_that);
      case ServerFailure():
        return server(_that);
      case NetworkFailure():
        return network(_that);
      case CacheFailure():
        return cache(_that);
      case FileAccessFailure():
        return fileAccess(_that);
      case UnexpectedFailure():
        return unexpected(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(BusinessRuleFailure value)? businessRule,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ConflictFailure value)? conflict,
    TResult? Function(InvalidStateFailure value)? invalidState,
    TResult? Function(RateLimitedFailure value)? rateLimited,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(FileAccessFailure value)? fileAccess,
    TResult? Function(UnexpectedFailure value)? unexpected,
  }) {
    final _that = this;
    switch (_that) {
      case ValidationFailure() when validation != null:
        return validation(_that);
      case BusinessRuleFailure() when businessRule != null:
        return businessRule(_that);
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that);
      case ForbiddenFailure() when forbidden != null:
        return forbidden(_that);
      case NotFoundFailure() when notFound != null:
        return notFound(_that);
      case ConflictFailure() when conflict != null:
        return conflict(_that);
      case InvalidStateFailure() when invalidState != null:
        return invalidState(_that);
      case RateLimitedFailure() when rateLimited != null:
        return rateLimited(_that);
      case ServerFailure() when server != null:
        return server(_that);
      case NetworkFailure() when network != null:
        return network(_that);
      case CacheFailure() when cache != null:
        return cache(_that);
      case FileAccessFailure() when fileAccess != null:
        return fileAccess(_that);
      case UnexpectedFailure() when unexpected != null:
        return unexpected(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String message,
      Map<String, List<String>> fields,
      String? traceId,
    )?
    validation,
    TResult Function(String message, String? code, String? traceId)?
    businessRule,
    TResult Function(String message, String? traceId)? unauthorized,
    TResult Function(String message, String? traceId)? forbidden,
    TResult Function(String message, String? traceId)? notFound,
    TResult Function(String message, String? code, String? traceId)? conflict,
    TResult Function(String message, String? code, String? traceId)?
    invalidState,
    TResult Function(String message, String? traceId)? rateLimited,
    TResult Function(
      String message,
      int? statusCode,
      String? code,
      String? traceId,
    )?
    server,
    TResult Function(String message, NetworkErrorKind kind)? network,
    TResult Function(String message)? cache,
    TResult Function(String message)? fileAccess,
    TResult Function(String message)? unexpected,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ValidationFailure() when validation != null:
        return validation(_that.message, _that.fields, _that.traceId);
      case BusinessRuleFailure() when businessRule != null:
        return businessRule(_that.message, _that.code, _that.traceId);
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that.message, _that.traceId);
      case ForbiddenFailure() when forbidden != null:
        return forbidden(_that.message, _that.traceId);
      case NotFoundFailure() when notFound != null:
        return notFound(_that.message, _that.traceId);
      case ConflictFailure() when conflict != null:
        return conflict(_that.message, _that.code, _that.traceId);
      case InvalidStateFailure() when invalidState != null:
        return invalidState(_that.message, _that.code, _that.traceId);
      case RateLimitedFailure() when rateLimited != null:
        return rateLimited(_that.message, _that.traceId);
      case ServerFailure() when server != null:
        return server(
          _that.message,
          _that.statusCode,
          _that.code,
          _that.traceId,
        );
      case NetworkFailure() when network != null:
        return network(_that.message, _that.kind);
      case CacheFailure() when cache != null:
        return cache(_that.message);
      case FileAccessFailure() when fileAccess != null:
        return fileAccess(_that.message);
      case UnexpectedFailure() when unexpected != null:
        return unexpected(_that.message);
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
  TResult when<TResult extends Object?>({
    required TResult Function(
      String message,
      Map<String, List<String>> fields,
      String? traceId,
    )
    validation,
    required TResult Function(String message, String? code, String? traceId)
    businessRule,
    required TResult Function(String message, String? traceId) unauthorized,
    required TResult Function(String message, String? traceId) forbidden,
    required TResult Function(String message, String? traceId) notFound,
    required TResult Function(String message, String? code, String? traceId)
    conflict,
    required TResult Function(String message, String? code, String? traceId)
    invalidState,
    required TResult Function(String message, String? traceId) rateLimited,
    required TResult Function(
      String message,
      int? statusCode,
      String? code,
      String? traceId,
    )
    server,
    required TResult Function(String message, NetworkErrorKind kind) network,
    required TResult Function(String message) cache,
    required TResult Function(String message) fileAccess,
    required TResult Function(String message) unexpected,
  }) {
    final _that = this;
    switch (_that) {
      case ValidationFailure():
        return validation(_that.message, _that.fields, _that.traceId);
      case BusinessRuleFailure():
        return businessRule(_that.message, _that.code, _that.traceId);
      case UnauthorizedFailure():
        return unauthorized(_that.message, _that.traceId);
      case ForbiddenFailure():
        return forbidden(_that.message, _that.traceId);
      case NotFoundFailure():
        return notFound(_that.message, _that.traceId);
      case ConflictFailure():
        return conflict(_that.message, _that.code, _that.traceId);
      case InvalidStateFailure():
        return invalidState(_that.message, _that.code, _that.traceId);
      case RateLimitedFailure():
        return rateLimited(_that.message, _that.traceId);
      case ServerFailure():
        return server(
          _that.message,
          _that.statusCode,
          _that.code,
          _that.traceId,
        );
      case NetworkFailure():
        return network(_that.message, _that.kind);
      case CacheFailure():
        return cache(_that.message);
      case FileAccessFailure():
        return fileAccess(_that.message);
      case UnexpectedFailure():
        return unexpected(_that.message);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String message,
      Map<String, List<String>> fields,
      String? traceId,
    )?
    validation,
    TResult? Function(String message, String? code, String? traceId)?
    businessRule,
    TResult? Function(String message, String? traceId)? unauthorized,
    TResult? Function(String message, String? traceId)? forbidden,
    TResult? Function(String message, String? traceId)? notFound,
    TResult? Function(String message, String? code, String? traceId)? conflict,
    TResult? Function(String message, String? code, String? traceId)?
    invalidState,
    TResult? Function(String message, String? traceId)? rateLimited,
    TResult? Function(
      String message,
      int? statusCode,
      String? code,
      String? traceId,
    )?
    server,
    TResult? Function(String message, NetworkErrorKind kind)? network,
    TResult? Function(String message)? cache,
    TResult? Function(String message)? fileAccess,
    TResult? Function(String message)? unexpected,
  }) {
    final _that = this;
    switch (_that) {
      case ValidationFailure() when validation != null:
        return validation(_that.message, _that.fields, _that.traceId);
      case BusinessRuleFailure() when businessRule != null:
        return businessRule(_that.message, _that.code, _that.traceId);
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that.message, _that.traceId);
      case ForbiddenFailure() when forbidden != null:
        return forbidden(_that.message, _that.traceId);
      case NotFoundFailure() when notFound != null:
        return notFound(_that.message, _that.traceId);
      case ConflictFailure() when conflict != null:
        return conflict(_that.message, _that.code, _that.traceId);
      case InvalidStateFailure() when invalidState != null:
        return invalidState(_that.message, _that.code, _that.traceId);
      case RateLimitedFailure() when rateLimited != null:
        return rateLimited(_that.message, _that.traceId);
      case ServerFailure() when server != null:
        return server(
          _that.message,
          _that.statusCode,
          _that.code,
          _that.traceId,
        );
      case NetworkFailure() when network != null:
        return network(_that.message, _that.kind);
      case CacheFailure() when cache != null:
        return cache(_that.message);
      case FileAccessFailure() when fileAccess != null:
        return fileAccess(_that.message);
      case UnexpectedFailure() when unexpected != null:
        return unexpected(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ValidationFailure implements Failure {
  const ValidationFailure({
    required this.message,
    final Map<String, List<String>> fields = const <String, List<String>>{},
    this.traceId,
  }) : _fields = fields;

  @override
  final String message;
  final Map<String, List<String>> _fields;
  @JsonKey()
  Map<String, List<String>> get fields {
    if (_fields is EqualUnmodifiableMapView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_fields);
  }

  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidationFailureCopyWith<ValidationFailure> get copyWith =>
      _$ValidationFailureCopyWithImpl<ValidationFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidationFailure &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._fields, _fields) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    const DeepCollectionEquality().hash(_fields),
    traceId,
  );

  @override
  String toString() {
    return 'Failure.validation(message: $message, fields: $fields, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $ValidationFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $ValidationFailureCopyWith(
    ValidationFailure value,
    $Res Function(ValidationFailure) _then,
  ) = _$ValidationFailureCopyWithImpl;
  @override
  @useResult
  $Res call({
    String message,
    Map<String, List<String>> fields,
    String? traceId,
  });
}

/// @nodoc
class _$ValidationFailureCopyWithImpl<$Res>
    implements $ValidationFailureCopyWith<$Res> {
  _$ValidationFailureCopyWithImpl(this._self, this._then);

  final ValidationFailure _self;
  final $Res Function(ValidationFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? fields = null,
    Object? traceId = freezed,
  }) {
    return _then(
      ValidationFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        fields: null == fields
            ? _self._fields
            : fields // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<String>>,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class BusinessRuleFailure implements Failure {
  const BusinessRuleFailure({required this.message, this.code, this.traceId});

  @override
  final String message;
  final String? code;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BusinessRuleFailureCopyWith<BusinessRuleFailure> get copyWith =>
      _$BusinessRuleFailureCopyWithImpl<BusinessRuleFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BusinessRuleFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code, traceId);

  @override
  String toString() {
    return 'Failure.businessRule(message: $message, code: $code, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $BusinessRuleFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $BusinessRuleFailureCopyWith(
    BusinessRuleFailure value,
    $Res Function(BusinessRuleFailure) _then,
  ) = _$BusinessRuleFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? code, String? traceId});
}

/// @nodoc
class _$BusinessRuleFailureCopyWithImpl<$Res>
    implements $BusinessRuleFailureCopyWith<$Res> {
  _$BusinessRuleFailureCopyWithImpl(this._self, this._then);

  final BusinessRuleFailure _self;
  final $Res Function(BusinessRuleFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? code = freezed,
    Object? traceId = freezed,
  }) {
    return _then(
      BusinessRuleFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class UnauthorizedFailure implements Failure {
  const UnauthorizedFailure({
    this.message = 'Session expired. Please sign in again.',
    this.traceId,
  });

  @override
  @JsonKey()
  final String message;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnauthorizedFailureCopyWith<UnauthorizedFailure> get copyWith =>
      _$UnauthorizedFailureCopyWithImpl<UnauthorizedFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnauthorizedFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, traceId);

  @override
  String toString() {
    return 'Failure.unauthorized(message: $message, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $UnauthorizedFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $UnauthorizedFailureCopyWith(
    UnauthorizedFailure value,
    $Res Function(UnauthorizedFailure) _then,
  ) = _$UnauthorizedFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? traceId});
}

/// @nodoc
class _$UnauthorizedFailureCopyWithImpl<$Res>
    implements $UnauthorizedFailureCopyWith<$Res> {
  _$UnauthorizedFailureCopyWithImpl(this._self, this._then);

  final UnauthorizedFailure _self;
  final $Res Function(UnauthorizedFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null, Object? traceId = freezed}) {
    return _then(
      UnauthorizedFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class ForbiddenFailure implements Failure {
  const ForbiddenFailure({required this.message, this.traceId});

  @override
  final String message;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ForbiddenFailureCopyWith<ForbiddenFailure> get copyWith =>
      _$ForbiddenFailureCopyWithImpl<ForbiddenFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ForbiddenFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, traceId);

  @override
  String toString() {
    return 'Failure.forbidden(message: $message, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $ForbiddenFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $ForbiddenFailureCopyWith(
    ForbiddenFailure value,
    $Res Function(ForbiddenFailure) _then,
  ) = _$ForbiddenFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? traceId});
}

/// @nodoc
class _$ForbiddenFailureCopyWithImpl<$Res>
    implements $ForbiddenFailureCopyWith<$Res> {
  _$ForbiddenFailureCopyWithImpl(this._self, this._then);

  final ForbiddenFailure _self;
  final $Res Function(ForbiddenFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null, Object? traceId = freezed}) {
    return _then(
      ForbiddenFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class NotFoundFailure implements Failure {
  const NotFoundFailure({required this.message, this.traceId});

  @override
  final String message;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotFoundFailureCopyWith<NotFoundFailure> get copyWith =>
      _$NotFoundFailureCopyWithImpl<NotFoundFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotFoundFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, traceId);

  @override
  String toString() {
    return 'Failure.notFound(message: $message, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $NotFoundFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $NotFoundFailureCopyWith(
    NotFoundFailure value,
    $Res Function(NotFoundFailure) _then,
  ) = _$NotFoundFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? traceId});
}

/// @nodoc
class _$NotFoundFailureCopyWithImpl<$Res>
    implements $NotFoundFailureCopyWith<$Res> {
  _$NotFoundFailureCopyWithImpl(this._self, this._then);

  final NotFoundFailure _self;
  final $Res Function(NotFoundFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null, Object? traceId = freezed}) {
    return _then(
      NotFoundFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class ConflictFailure implements Failure {
  const ConflictFailure({required this.message, this.code, this.traceId});

  @override
  final String message;
  final String? code;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConflictFailureCopyWith<ConflictFailure> get copyWith =>
      _$ConflictFailureCopyWithImpl<ConflictFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConflictFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code, traceId);

  @override
  String toString() {
    return 'Failure.conflict(message: $message, code: $code, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $ConflictFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $ConflictFailureCopyWith(
    ConflictFailure value,
    $Res Function(ConflictFailure) _then,
  ) = _$ConflictFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? code, String? traceId});
}

/// @nodoc
class _$ConflictFailureCopyWithImpl<$Res>
    implements $ConflictFailureCopyWith<$Res> {
  _$ConflictFailureCopyWithImpl(this._self, this._then);

  final ConflictFailure _self;
  final $Res Function(ConflictFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? code = freezed,
    Object? traceId = freezed,
  }) {
    return _then(
      ConflictFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class InvalidStateFailure implements Failure {
  const InvalidStateFailure({required this.message, this.code, this.traceId});

  @override
  final String message;
  final String? code;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvalidStateFailureCopyWith<InvalidStateFailure> get copyWith =>
      _$InvalidStateFailureCopyWithImpl<InvalidStateFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvalidStateFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code, traceId);

  @override
  String toString() {
    return 'Failure.invalidState(message: $message, code: $code, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $InvalidStateFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $InvalidStateFailureCopyWith(
    InvalidStateFailure value,
    $Res Function(InvalidStateFailure) _then,
  ) = _$InvalidStateFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? code, String? traceId});
}

/// @nodoc
class _$InvalidStateFailureCopyWithImpl<$Res>
    implements $InvalidStateFailureCopyWith<$Res> {
  _$InvalidStateFailureCopyWithImpl(this._self, this._then);

  final InvalidStateFailure _self;
  final $Res Function(InvalidStateFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? code = freezed,
    Object? traceId = freezed,
  }) {
    return _then(
      InvalidStateFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class RateLimitedFailure implements Failure {
  const RateLimitedFailure({required this.message, this.traceId});

  @override
  final String message;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RateLimitedFailureCopyWith<RateLimitedFailure> get copyWith =>
      _$RateLimitedFailureCopyWithImpl<RateLimitedFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RateLimitedFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, traceId);

  @override
  String toString() {
    return 'Failure.rateLimited(message: $message, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $RateLimitedFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $RateLimitedFailureCopyWith(
    RateLimitedFailure value,
    $Res Function(RateLimitedFailure) _then,
  ) = _$RateLimitedFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, String? traceId});
}

/// @nodoc
class _$RateLimitedFailureCopyWithImpl<$Res>
    implements $RateLimitedFailureCopyWith<$Res> {
  _$RateLimitedFailureCopyWithImpl(this._self, this._then);

  final RateLimitedFailure _self;
  final $Res Function(RateLimitedFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null, Object? traceId = freezed}) {
    return _then(
      RateLimitedFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class ServerFailure implements Failure {
  const ServerFailure({
    required this.message,
    this.statusCode,
    this.code,
    this.traceId,
  });

  @override
  final String message;
  final int? statusCode;
  final String? code;
  final String? traceId;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ServerFailureCopyWith<ServerFailure> get copyWith =>
      _$ServerFailureCopyWithImpl<ServerFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ServerFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, statusCode, code, traceId);

  @override
  String toString() {
    return 'Failure.server(message: $message, statusCode: $statusCode, code: $code, traceId: $traceId)';
  }
}

/// @nodoc
abstract mixin class $ServerFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $ServerFailureCopyWith(
    ServerFailure value,
    $Res Function(ServerFailure) _then,
  ) = _$ServerFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, int? statusCode, String? code, String? traceId});
}

/// @nodoc
class _$ServerFailureCopyWithImpl<$Res>
    implements $ServerFailureCopyWith<$Res> {
  _$ServerFailureCopyWithImpl(this._self, this._then);

  final ServerFailure _self;
  final $Res Function(ServerFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? statusCode = freezed,
    Object? code = freezed,
    Object? traceId = freezed,
  }) {
    return _then(
      ServerFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        statusCode: freezed == statusCode
            ? _self.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        code: freezed == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        traceId: freezed == traceId
            ? _self.traceId
            : traceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class NetworkFailure implements Failure {
  const NetworkFailure({
    this.message = 'No internet connection',
    this.kind = NetworkErrorKind.noConnection,
  });

  @override
  @JsonKey()
  final String message;
  @JsonKey()
  final NetworkErrorKind kind;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkFailureCopyWith<NetworkFailure> get copyWith =>
      _$NetworkFailureCopyWithImpl<NetworkFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkFailure &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.kind, kind) || other.kind == kind));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, kind);

  @override
  String toString() {
    return 'Failure.network(message: $message, kind: $kind)';
  }
}

/// @nodoc
abstract mixin class $NetworkFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $NetworkFailureCopyWith(
    NetworkFailure value,
    $Res Function(NetworkFailure) _then,
  ) = _$NetworkFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message, NetworkErrorKind kind});
}

/// @nodoc
class _$NetworkFailureCopyWithImpl<$Res>
    implements $NetworkFailureCopyWith<$Res> {
  _$NetworkFailureCopyWithImpl(this._self, this._then);

  final NetworkFailure _self;
  final $Res Function(NetworkFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null, Object? kind = null}) {
    return _then(
      NetworkFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as NetworkErrorKind,
      ),
    );
  }
}

/// @nodoc

class CacheFailure implements Failure {
  const CacheFailure({required this.message});

  @override
  final String message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CacheFailureCopyWith<CacheFailure> get copyWith =>
      _$CacheFailureCopyWithImpl<CacheFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CacheFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Failure.cache(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CacheFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $CacheFailureCopyWith(
    CacheFailure value,
    $Res Function(CacheFailure) _then,
  ) = _$CacheFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CacheFailureCopyWithImpl<$Res> implements $CacheFailureCopyWith<$Res> {
  _$CacheFailureCopyWithImpl(this._self, this._then);

  final CacheFailure _self;
  final $Res Function(CacheFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null}) {
    return _then(
      CacheFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class FileAccessFailure implements Failure {
  const FileAccessFailure({required this.message});

  @override
  final String message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FileAccessFailureCopyWith<FileAccessFailure> get copyWith =>
      _$FileAccessFailureCopyWithImpl<FileAccessFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FileAccessFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Failure.fileAccess(message: $message)';
  }
}

/// @nodoc
abstract mixin class $FileAccessFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $FileAccessFailureCopyWith(
    FileAccessFailure value,
    $Res Function(FileAccessFailure) _then,
  ) = _$FileAccessFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$FileAccessFailureCopyWithImpl<$Res>
    implements $FileAccessFailureCopyWith<$Res> {
  _$FileAccessFailureCopyWithImpl(this._self, this._then);

  final FileAccessFailure _self;
  final $Res Function(FileAccessFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null}) {
    return _then(
      FileAccessFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class UnexpectedFailure implements Failure {
  const UnexpectedFailure({this.message = 'Something went wrong'});

  @override
  @JsonKey()
  final String message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnexpectedFailureCopyWith<UnexpectedFailure> get copyWith =>
      _$UnexpectedFailureCopyWithImpl<UnexpectedFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnexpectedFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'Failure.unexpected(message: $message)';
  }
}

/// @nodoc
abstract mixin class $UnexpectedFailureCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory $UnexpectedFailureCopyWith(
    UnexpectedFailure value,
    $Res Function(UnexpectedFailure) _then,
  ) = _$UnexpectedFailureCopyWithImpl;
  @override
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$UnexpectedFailureCopyWithImpl<$Res>
    implements $UnexpectedFailureCopyWith<$Res> {
  _$UnexpectedFailureCopyWithImpl(this._self, this._then);

  final UnexpectedFailure _self;
  final $Res Function(UnexpectedFailure) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? message = null}) {
    return _then(
      UnexpectedFailure(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
