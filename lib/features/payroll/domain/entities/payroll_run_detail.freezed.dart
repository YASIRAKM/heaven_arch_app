// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_run_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRunDetail {
  PayrollRun get run;
  List<PayrollPayment> get payments;

  /// Create a copy of PayrollRunDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollRunDetailCopyWith<PayrollRunDetail> get copyWith =>
      _$PayrollRunDetailCopyWithImpl<PayrollRunDetail>(
        this as PayrollRunDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollRunDetail &&
            (identical(other.run, run) || other.run == run) &&
            const DeepCollectionEquality().equals(other.payments, payments));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    run,
    const DeepCollectionEquality().hash(payments),
  );

  @override
  String toString() {
    return 'PayrollRunDetail(run: $run, payments: $payments)';
  }
}

/// @nodoc
abstract mixin class $PayrollRunDetailCopyWith<$Res> {
  factory $PayrollRunDetailCopyWith(
    PayrollRunDetail value,
    $Res Function(PayrollRunDetail) _then,
  ) = _$PayrollRunDetailCopyWithImpl;
  @useResult
  $Res call({PayrollRun run, List<PayrollPayment> payments});

  $PayrollRunCopyWith<$Res> get run;
}

/// @nodoc
class _$PayrollRunDetailCopyWithImpl<$Res>
    implements $PayrollRunDetailCopyWith<$Res> {
  _$PayrollRunDetailCopyWithImpl(this._self, this._then);

  final PayrollRunDetail _self;
  final $Res Function(PayrollRunDetail) _then;

  /// Create a copy of PayrollRunDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? run = null, Object? payments = null}) {
    return _then(
      _self.copyWith(
        run: null == run
            ? _self.run
            : run // ignore: cast_nullable_to_non_nullable
                  as PayrollRun,
        payments: null == payments
            ? _self.payments
            : payments // ignore: cast_nullable_to_non_nullable
                  as List<PayrollPayment>,
      ),
    );
  }

  /// Create a copy of PayrollRunDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollRunCopyWith<$Res> get run {
    return $PayrollRunCopyWith<$Res>(_self.run, (value) {
      return _then(_self.copyWith(run: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PayrollRunDetail].
extension PayrollRunDetailPatterns on PayrollRunDetail {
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
    TResult Function(_PayrollRunDetail value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetail() when $default != null:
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
    TResult Function(_PayrollRunDetail value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetail():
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
    TResult? Function(_PayrollRunDetail value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetail() when $default != null:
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
    TResult Function(PayrollRun run, List<PayrollPayment> payments)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetail() when $default != null:
        return $default(_that.run, _that.payments);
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
    TResult Function(PayrollRun run, List<PayrollPayment> payments) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetail():
        return $default(_that.run, _that.payments);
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
    TResult? Function(PayrollRun run, List<PayrollPayment> payments)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetail() when $default != null:
        return $default(_that.run, _that.payments);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PayrollRunDetail implements PayrollRunDetail {
  const _PayrollRunDetail({
    required this.run,
    required final List<PayrollPayment> payments,
  }) : _payments = payments;

  @override
  final PayrollRun run;
  final List<PayrollPayment> _payments;
  @override
  List<PayrollPayment> get payments {
    if (_payments is EqualUnmodifiableListView) return _payments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_payments);
  }

  /// Create a copy of PayrollRunDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollRunDetailCopyWith<_PayrollRunDetail> get copyWith =>
      __$PayrollRunDetailCopyWithImpl<_PayrollRunDetail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollRunDetail &&
            (identical(other.run, run) || other.run == run) &&
            const DeepCollectionEquality().equals(other._payments, _payments));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    run,
    const DeepCollectionEquality().hash(_payments),
  );

  @override
  String toString() {
    return 'PayrollRunDetail(run: $run, payments: $payments)';
  }
}

/// @nodoc
abstract mixin class _$PayrollRunDetailCopyWith<$Res>
    implements $PayrollRunDetailCopyWith<$Res> {
  factory _$PayrollRunDetailCopyWith(
    _PayrollRunDetail value,
    $Res Function(_PayrollRunDetail) _then,
  ) = __$PayrollRunDetailCopyWithImpl;
  @override
  @useResult
  $Res call({PayrollRun run, List<PayrollPayment> payments});

  @override
  $PayrollRunCopyWith<$Res> get run;
}

/// @nodoc
class __$PayrollRunDetailCopyWithImpl<$Res>
    implements _$PayrollRunDetailCopyWith<$Res> {
  __$PayrollRunDetailCopyWithImpl(this._self, this._then);

  final _PayrollRunDetail _self;
  final $Res Function(_PayrollRunDetail) _then;

  /// Create a copy of PayrollRunDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? run = null, Object? payments = null}) {
    return _then(
      _PayrollRunDetail(
        run: null == run
            ? _self.run
            : run // ignore: cast_nullable_to_non_nullable
                  as PayrollRun,
        payments: null == payments
            ? _self._payments
            : payments // ignore: cast_nullable_to_non_nullable
                  as List<PayrollPayment>,
      ),
    );
  }

  /// Create a copy of PayrollRunDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollRunCopyWith<$Res> get run {
    return $PayrollRunCopyWith<$Res>(_self.run, (value) {
      return _then(_self.copyWith(run: value));
    });
  }
}
