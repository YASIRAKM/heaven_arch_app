// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_run_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRunDetailModel {
  PayrollRunModel get run;
  List<PayrollPaymentModel> get payments;

  /// Create a copy of PayrollRunDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PayrollRunDetailModelCopyWith<PayrollRunDetailModel> get copyWith =>
      _$PayrollRunDetailModelCopyWithImpl<PayrollRunDetailModel>(
        this as PayrollRunDetailModel,
        _$identity,
      );

  /// Serializes this PayrollRunDetailModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PayrollRunDetailModel &&
            (identical(other.run, run) || other.run == run) &&
            const DeepCollectionEquality().equals(other.payments, payments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    run,
    const DeepCollectionEquality().hash(payments),
  );

  @override
  String toString() {
    return 'PayrollRunDetailModel(run: $run, payments: $payments)';
  }
}

/// @nodoc
abstract mixin class $PayrollRunDetailModelCopyWith<$Res> {
  factory $PayrollRunDetailModelCopyWith(
    PayrollRunDetailModel value,
    $Res Function(PayrollRunDetailModel) _then,
  ) = _$PayrollRunDetailModelCopyWithImpl;
  @useResult
  $Res call({PayrollRunModel run, List<PayrollPaymentModel> payments});

  $PayrollRunModelCopyWith<$Res> get run;
}

/// @nodoc
class _$PayrollRunDetailModelCopyWithImpl<$Res>
    implements $PayrollRunDetailModelCopyWith<$Res> {
  _$PayrollRunDetailModelCopyWithImpl(this._self, this._then);

  final PayrollRunDetailModel _self;
  final $Res Function(PayrollRunDetailModel) _then;

  /// Create a copy of PayrollRunDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? run = null, Object? payments = null}) {
    return _then(
      _self.copyWith(
        run: null == run
            ? _self.run
            : run // ignore: cast_nullable_to_non_nullable
                  as PayrollRunModel,
        payments: null == payments
            ? _self.payments
            : payments // ignore: cast_nullable_to_non_nullable
                  as List<PayrollPaymentModel>,
      ),
    );
  }

  /// Create a copy of PayrollRunDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollRunModelCopyWith<$Res> get run {
    return $PayrollRunModelCopyWith<$Res>(_self.run, (value) {
      return _then(_self.copyWith(run: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PayrollRunDetailModel].
extension PayrollRunDetailModelPatterns on PayrollRunDetailModel {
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
    TResult Function(_PayrollRunDetailModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetailModel() when $default != null:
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
    TResult Function(_PayrollRunDetailModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetailModel():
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
    TResult? Function(_PayrollRunDetailModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetailModel() when $default != null:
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
    TResult Function(PayrollRunModel run, List<PayrollPaymentModel> payments)?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetailModel() when $default != null:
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
    TResult Function(PayrollRunModel run, List<PayrollPaymentModel> payments)
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetailModel():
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
    TResult? Function(PayrollRunModel run, List<PayrollPaymentModel> payments)?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PayrollRunDetailModel() when $default != null:
        return $default(_that.run, _that.payments);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PayrollRunDetailModel extends PayrollRunDetailModel {
  const _PayrollRunDetailModel({
    required this.run,
    required final List<PayrollPaymentModel> payments,
  }) : _payments = payments,
       super._();
  factory _PayrollRunDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollRunDetailModelFromJson(json);

  @override
  final PayrollRunModel run;
  final List<PayrollPaymentModel> _payments;
  @override
  List<PayrollPaymentModel> get payments {
    if (_payments is EqualUnmodifiableListView) return _payments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_payments);
  }

  /// Create a copy of PayrollRunDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PayrollRunDetailModelCopyWith<_PayrollRunDetailModel> get copyWith =>
      __$PayrollRunDetailModelCopyWithImpl<_PayrollRunDetailModel>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PayrollRunDetailModelToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PayrollRunDetailModel &&
            (identical(other.run, run) || other.run == run) &&
            const DeepCollectionEquality().equals(other._payments, _payments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    run,
    const DeepCollectionEquality().hash(_payments),
  );

  @override
  String toString() {
    return 'PayrollRunDetailModel(run: $run, payments: $payments)';
  }
}

/// @nodoc
abstract mixin class _$PayrollRunDetailModelCopyWith<$Res>
    implements $PayrollRunDetailModelCopyWith<$Res> {
  factory _$PayrollRunDetailModelCopyWith(
    _PayrollRunDetailModel value,
    $Res Function(_PayrollRunDetailModel) _then,
  ) = __$PayrollRunDetailModelCopyWithImpl;
  @override
  @useResult
  $Res call({PayrollRunModel run, List<PayrollPaymentModel> payments});

  @override
  $PayrollRunModelCopyWith<$Res> get run;
}

/// @nodoc
class __$PayrollRunDetailModelCopyWithImpl<$Res>
    implements _$PayrollRunDetailModelCopyWith<$Res> {
  __$PayrollRunDetailModelCopyWithImpl(this._self, this._then);

  final _PayrollRunDetailModel _self;
  final $Res Function(_PayrollRunDetailModel) _then;

  /// Create a copy of PayrollRunDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? run = null, Object? payments = null}) {
    return _then(
      _PayrollRunDetailModel(
        run: null == run
            ? _self.run
            : run // ignore: cast_nullable_to_non_nullable
                  as PayrollRunModel,
        payments: null == payments
            ? _self._payments
            : payments // ignore: cast_nullable_to_non_nullable
                  as List<PayrollPaymentModel>,
      ),
    );
  }

  /// Create a copy of PayrollRunDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PayrollRunModelCopyWith<$Res> get run {
    return $PayrollRunModelCopyWith<$Res>(_self.run, (value) {
      return _then(_self.copyWith(run: value));
    });
  }
}
