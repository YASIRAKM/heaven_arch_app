// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_return.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialReturn {
  String get id;
  DateTime get returnDate;
  Decimal get amount;
  String? get reason;
  List<MaterialReturnLine> get lines;
  DateTime get createdAtUtc;

  /// Create a copy of MaterialReturn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MaterialReturnCopyWith<MaterialReturn> get copyWith =>
      _$MaterialReturnCopyWithImpl<MaterialReturn>(
        this as MaterialReturn,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaterialReturn &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.returnDate, returnDate) ||
                other.returnDate == returnDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other.lines, lines) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    returnDate,
    amount,
    reason,
    const DeepCollectionEquality().hash(lines),
    createdAtUtc,
  );

  @override
  String toString() {
    return 'MaterialReturn(id: $id, returnDate: $returnDate, amount: $amount, reason: $reason, lines: $lines, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class $MaterialReturnCopyWith<$Res> {
  factory $MaterialReturnCopyWith(
    MaterialReturn value,
    $Res Function(MaterialReturn) _then,
  ) = _$MaterialReturnCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DateTime returnDate,
    Decimal amount,
    String? reason,
    List<MaterialReturnLine> lines,
    DateTime createdAtUtc,
  });
}

/// @nodoc
class _$MaterialReturnCopyWithImpl<$Res>
    implements $MaterialReturnCopyWith<$Res> {
  _$MaterialReturnCopyWithImpl(this._self, this._then);

  final MaterialReturn _self;
  final $Res Function(MaterialReturn) _then;

  /// Create a copy of MaterialReturn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? returnDate = null,
    Object? amount = null,
    Object? reason = freezed,
    Object? lines = null,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _self.copyWith(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        returnDate: null == returnDate
            ? _self.returnDate
            : returnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self.lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturnLine>,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MaterialReturn].
extension MaterialReturnPatterns on MaterialReturn {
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
    TResult Function(_MaterialReturn value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturn() when $default != null:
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
    TResult Function(_MaterialReturn value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturn():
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
    TResult? Function(_MaterialReturn value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturn() when $default != null:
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
      DateTime returnDate,
      Decimal amount,
      String? reason,
      List<MaterialReturnLine> lines,
      DateTime createdAtUtc,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MaterialReturn() when $default != null:
        return $default(
          _that.id,
          _that.returnDate,
          _that.amount,
          _that.reason,
          _that.lines,
          _that.createdAtUtc,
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
      DateTime returnDate,
      Decimal amount,
      String? reason,
      List<MaterialReturnLine> lines,
      DateTime createdAtUtc,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturn():
        return $default(
          _that.id,
          _that.returnDate,
          _that.amount,
          _that.reason,
          _that.lines,
          _that.createdAtUtc,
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
      DateTime returnDate,
      Decimal amount,
      String? reason,
      List<MaterialReturnLine> lines,
      DateTime createdAtUtc,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MaterialReturn() when $default != null:
        return $default(
          _that.id,
          _that.returnDate,
          _that.amount,
          _that.reason,
          _that.lines,
          _that.createdAtUtc,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MaterialReturn implements MaterialReturn {
  const _MaterialReturn({
    required this.id,
    required this.returnDate,
    required this.amount,
    required this.reason,
    required final List<MaterialReturnLine> lines,
    required this.createdAtUtc,
  }) : _lines = lines;

  @override
  final String id;
  @override
  final DateTime returnDate;
  @override
  final Decimal amount;
  @override
  final String? reason;
  final List<MaterialReturnLine> _lines;
  @override
  List<MaterialReturnLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  final DateTime createdAtUtc;

  /// Create a copy of MaterialReturn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MaterialReturnCopyWith<_MaterialReturn> get copyWith =>
      __$MaterialReturnCopyWithImpl<_MaterialReturn>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MaterialReturn &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.returnDate, returnDate) ||
                other.returnDate == returnDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other._lines, _lines) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    returnDate,
    amount,
    reason,
    const DeepCollectionEquality().hash(_lines),
    createdAtUtc,
  );

  @override
  String toString() {
    return 'MaterialReturn(id: $id, returnDate: $returnDate, amount: $amount, reason: $reason, lines: $lines, createdAtUtc: $createdAtUtc)';
  }
}

/// @nodoc
abstract mixin class _$MaterialReturnCopyWith<$Res>
    implements $MaterialReturnCopyWith<$Res> {
  factory _$MaterialReturnCopyWith(
    _MaterialReturn value,
    $Res Function(_MaterialReturn) _then,
  ) = __$MaterialReturnCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DateTime returnDate,
    Decimal amount,
    String? reason,
    List<MaterialReturnLine> lines,
    DateTime createdAtUtc,
  });
}

/// @nodoc
class __$MaterialReturnCopyWithImpl<$Res>
    implements _$MaterialReturnCopyWith<$Res> {
  __$MaterialReturnCopyWithImpl(this._self, this._then);

  final _MaterialReturn _self;
  final $Res Function(_MaterialReturn) _then;

  /// Create a copy of MaterialReturn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? returnDate = null,
    Object? amount = null,
    Object? reason = freezed,
    Object? lines = null,
    Object? createdAtUtc = null,
  }) {
    return _then(
      _MaterialReturn(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        returnDate: null == returnDate
            ? _self.returnDate
            : returnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        amount: null == amount
            ? _self.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as Decimal,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        lines: null == lines
            ? _self._lines
            : lines // ignore: cast_nullable_to_non_nullable
                  as List<MaterialReturnLine>,
        createdAtUtc: null == createdAtUtc
            ? _self.createdAtUtc
            : createdAtUtc // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
