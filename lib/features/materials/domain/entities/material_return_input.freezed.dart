// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_return_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialReturnInput {
  DateTime get returnDate;
  String? get reason;
  List<ReturnLineInput> get lines;

  /// Create a copy of MaterialReturnInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialReturnInputCopyWith<MaterialReturnInput> get copyWith =>
      _$MaterialReturnInputCopyWithImpl<MaterialReturnInput>(
        this as MaterialReturnInput,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialReturnInput &&
            (identical(other.returnDate, returnDate) ||
                other.returnDate == returnDate) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other.lines, lines));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    returnDate,
    reason,
    const DeepCollectionEquality().hash(lines),
  );

  @override
  String toString() {
    return 'MaterialReturnInput(returnDate: $returnDate, reason: $reason, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $MaterialReturnInputCopyWith<$Res> {
  factory $MaterialReturnInputCopyWith(
    MaterialReturnInput value,
    $Res Function(MaterialReturnInput) _then,
  ) = _$MaterialReturnInputCopyWithImpl;
  @useResult
  $Res call({DateTime returnDate, String? reason, List<ReturnLineInput> lines});
}

/// @nodoc
class _$MaterialReturnInputCopyWithImpl<$Res>
    implements $MaterialReturnInputCopyWith<$Res> {
  _$MaterialReturnInputCopyWithImpl(this._self, this._then);

  final MaterialReturnInput _self;
  final $Res Function(MaterialReturnInput) _then;

  /// Create a copy of MaterialReturnInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? returnDate = null,
    Object? reason = freezed,
    Object? lines = null,
  }) {
    return _then(
      _self.copyWith(
        returnDate: null == returnDate
            ? _self.returnDate
            : returnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<ReturnLineInput>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialReturnInput].
extension MaterialReturnInputPatterns on MaterialReturnInput {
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
    TResult Function(_MaterialReturnInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnInput() when $default != null:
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
    TResult Function(_MaterialReturnInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnInput():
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
    TResult? Function(_MaterialReturnInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnInput() when $default != null:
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
      DateTime returnDate,
      String? reason,
      List<ReturnLineInput> lines,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnInput() when $default != null:
        return $default(_that.returnDate, _that.reason, _that.lines);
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
      DateTime returnDate,
      String? reason,
      List<ReturnLineInput> lines,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnInput():
        return $default(_that.returnDate, _that.reason, _that.lines);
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
      DateTime returnDate,
      String? reason,
      List<ReturnLineInput> lines,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturnInput() when $default != null:
        return $default(_that.returnDate, _that.reason, _that.lines);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MaterialReturnInput implements MaterialReturnInput {
  const _MaterialReturnInput({
    required this.returnDate,
    required this.reason,
    required final List<ReturnLineInput> lines,
  }) : _lines = lines;

  @override
  final DateTime returnDate;
  @override
  final String? reason;
  final List<ReturnLineInput> _lines;
  @override
  List<ReturnLineInput> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of MaterialReturnInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialReturnInputCopyWith<_MaterialReturnInput> get copyWith =>
      __$MaterialReturnInputCopyWithImpl<_MaterialReturnInput>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialReturnInput &&
            (identical(other.returnDate, returnDate) ||
                other.returnDate == returnDate) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    returnDate,
    reason,
    const DeepCollectionEquality().hash(_lines),
  );

  @override
  String toString() {
    return 'MaterialReturnInput(returnDate: $returnDate, reason: $reason, lines: $lines)';
  }
}

/// @nodoc
abstract mixin class _$MaterialReturnInputCopyWith<$Res>
    implements $MaterialReturnInputCopyWith<$Res> {
  factory _$MaterialReturnInputCopyWith(
    _MaterialReturnInput value,
    $Res Function(_MaterialReturnInput) _then,
  ) = __$MaterialReturnInputCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime returnDate, String? reason, List<ReturnLineInput> lines});
}

/// @nodoc
class __$MaterialReturnInputCopyWithImpl<$Res>
    implements _$MaterialReturnInputCopyWith<$Res> {
  __$MaterialReturnInputCopyWithImpl(this._self, this._then);

  final _MaterialReturnInput _self;
  final $Res Function(_MaterialReturnInput) _then;

  /// Create a copy of MaterialReturnInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnDate = null,
    Object? reason = freezed,
    Object? lines = null,
  }) {
    return _then(
      _MaterialReturnInput(
        returnDate: null == returnDate
            ? _self.returnDate
            : returnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<ReturnLineInput>,
      ),
    );
  }
}
