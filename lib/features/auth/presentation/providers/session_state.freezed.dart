// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SessionState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SessionState()';
  }
}

/// @nodoc
class $SessionStateCopyWith<$Res> {
  $SessionStateCopyWith(SessionState _, $Res Function(SessionState) __);
}

/// Adds pattern-matching-related methods to [SessionState].
extension SessionStatePatterns on SessionState {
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
    TResult Function(SessionRestoring value)? restoring,
    TResult Function(SessionSignedOut value)? signedOut,
    TResult Function(SessionActive value)? active,
    TResult Function(SessionRestoreFailed value)? restoreFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SessionRestoring() when restoring != null:
        return restoring(_that);
      case SessionSignedOut() when signedOut != null:
        return signedOut(_that);
      case SessionActive() when active != null:
        return active(_that);
      case SessionRestoreFailed() when restoreFailed != null:
        return restoreFailed(_that);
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
    required TResult Function(SessionRestoring value) restoring,
    required TResult Function(SessionSignedOut value) signedOut,
    required TResult Function(SessionActive value) active,
    required TResult Function(SessionRestoreFailed value) restoreFailed,
  }) {
    final _that = this;
    switch (_that) {
      case SessionRestoring():
        return restoring(_that);
      case SessionSignedOut():
        return signedOut(_that);
      case SessionActive():
        return active(_that);
      case SessionRestoreFailed():
        return restoreFailed(_that);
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
    TResult? Function(SessionRestoring value)? restoring,
    TResult? Function(SessionSignedOut value)? signedOut,
    TResult? Function(SessionActive value)? active,
    TResult? Function(SessionRestoreFailed value)? restoreFailed,
  }) {
    final _that = this;
    switch (_that) {
      case SessionRestoring() when restoring != null:
        return restoring(_that);
      case SessionSignedOut() when signedOut != null:
        return signedOut(_that);
      case SessionActive() when active != null:
        return active(_that);
      case SessionRestoreFailed() when restoreFailed != null:
        return restoreFailed(_that);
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
    TResult Function()? restoring,
    TResult Function(SignOutReason? reason)? signedOut,
    TResult Function(Account account, bool isSigningOut)? active,
    TResult Function(Failure failure)? restoreFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SessionRestoring() when restoring != null:
        return restoring();
      case SessionSignedOut() when signedOut != null:
        return signedOut(_that.reason);
      case SessionActive() when active != null:
        return active(_that.account, _that.isSigningOut);
      case SessionRestoreFailed() when restoreFailed != null:
        return restoreFailed(_that.failure);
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
    required TResult Function() restoring,
    required TResult Function(SignOutReason? reason) signedOut,
    required TResult Function(Account account, bool isSigningOut) active,
    required TResult Function(Failure failure) restoreFailed,
  }) {
    final _that = this;
    switch (_that) {
      case SessionRestoring():
        return restoring();
      case SessionSignedOut():
        return signedOut(_that.reason);
      case SessionActive():
        return active(_that.account, _that.isSigningOut);
      case SessionRestoreFailed():
        return restoreFailed(_that.failure);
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
    TResult? Function()? restoring,
    TResult? Function(SignOutReason? reason)? signedOut,
    TResult? Function(Account account, bool isSigningOut)? active,
    TResult? Function(Failure failure)? restoreFailed,
  }) {
    final _that = this;
    switch (_that) {
      case SessionRestoring() when restoring != null:
        return restoring();
      case SessionSignedOut() when signedOut != null:
        return signedOut(_that.reason);
      case SessionActive() when active != null:
        return active(_that.account, _that.isSigningOut);
      case SessionRestoreFailed() when restoreFailed != null:
        return restoreFailed(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SessionRestoring implements SessionState {
  const SessionRestoring();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SessionRestoring);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SessionState.restoring()';
  }
}

/// @nodoc

class SessionSignedOut implements SessionState {
  const SessionSignedOut({this.reason});

  final SignOutReason? reason;

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionSignedOutCopyWith<SessionSignedOut> get copyWith =>
      _$SessionSignedOutCopyWithImpl<SessionSignedOut>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionSignedOut &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reason);

  @override
  String toString() {
    return 'SessionState.signedOut(reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $SessionSignedOutCopyWith<$Res>
    implements $SessionStateCopyWith<$Res> {
  factory $SessionSignedOutCopyWith(
    SessionSignedOut value,
    $Res Function(SessionSignedOut) _then,
  ) = _$SessionSignedOutCopyWithImpl;
  @useResult
  $Res call({SignOutReason? reason});
}

/// @nodoc
class _$SessionSignedOutCopyWithImpl<$Res>
    implements $SessionSignedOutCopyWith<$Res> {
  _$SessionSignedOutCopyWithImpl(this._self, this._then);

  final SessionSignedOut _self;
  final $Res Function(SessionSignedOut) _then;

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? reason = freezed}) {
    return _then(
      SessionSignedOut(
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as SignOutReason?,
      ),
    );
  }
}

/// @nodoc

class SessionActive implements SessionState {
  const SessionActive({required this.account, this.isSigningOut = false});

  final Account account;
  @JsonKey()
  final bool isSigningOut;

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionActiveCopyWith<SessionActive> get copyWith =>
      _$SessionActiveCopyWithImpl<SessionActive>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionActive &&
            (identical(other.account, account) || other.account == account) &&
            (identical(other.isSigningOut, isSigningOut) ||
                other.isSigningOut == isSigningOut));
  }

  @override
  int get hashCode => Object.hash(runtimeType, account, isSigningOut);

  @override
  String toString() {
    return 'SessionState.active(account: $account, isSigningOut: $isSigningOut)';
  }
}

/// @nodoc
abstract mixin class $SessionActiveCopyWith<$Res>
    implements $SessionStateCopyWith<$Res> {
  factory $SessionActiveCopyWith(
    SessionActive value,
    $Res Function(SessionActive) _then,
  ) = _$SessionActiveCopyWithImpl;
  @useResult
  $Res call({Account account, bool isSigningOut});

  $AccountCopyWith<$Res> get account;
}

/// @nodoc
class _$SessionActiveCopyWithImpl<$Res>
    implements $SessionActiveCopyWith<$Res> {
  _$SessionActiveCopyWithImpl(this._self, this._then);

  final SessionActive _self;
  final $Res Function(SessionActive) _then;

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? account = null, Object? isSigningOut = null}) {
    return _then(
      SessionActive(
        account: null == account
            ? _self.account
            : account // ignore: cast_nullable_to_non_nullable
                  as Account,
        isSigningOut: null == isSigningOut
            ? _self.isSigningOut
            : isSigningOut // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountCopyWith<$Res> get account {
    return $AccountCopyWith<$Res>(_self.account, (value) {
      return _then(_self.copyWith(account: value));
    });
  }
}

/// @nodoc

class SessionRestoreFailed implements SessionState {
  const SessionRestoreFailed({required this.failure});

  final Failure failure;

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionRestoreFailedCopyWith<SessionRestoreFailed> get copyWith =>
      _$SessionRestoreFailedCopyWithImpl<SessionRestoreFailed>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionRestoreFailed &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'SessionState.restoreFailed(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $SessionRestoreFailedCopyWith<$Res>
    implements $SessionStateCopyWith<$Res> {
  factory $SessionRestoreFailedCopyWith(
    SessionRestoreFailed value,
    $Res Function(SessionRestoreFailed) _then,
  ) = _$SessionRestoreFailedCopyWithImpl;
  @useResult
  $Res call({Failure failure});

  $FailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$SessionRestoreFailedCopyWithImpl<$Res>
    implements $SessionRestoreFailedCopyWith<$Res> {
  _$SessionRestoreFailedCopyWithImpl(this._self, this._then);

  final SessionRestoreFailed _self;
  final $Res Function(SessionRestoreFailed) _then;

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? failure = null}) {
    return _then(
      SessionRestoreFailed(
        failure: null == failure
            ? _self.failure
            : failure // ignore: cast_nullable_to_non_nullable
                  as Failure,
      ),
    );
  }

  /// Create a copy of SessionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FailureCopyWith<$Res> get failure {
    return $FailureCopyWith<$Res>(_self.failure, (value) {
      return _then(_self.copyWith(failure: value));
    });
  }
}
