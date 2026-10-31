// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'password_visibility_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PasswordVisibilityState {

 bool get passwordVisible; bool get confirmPasswordVisible;
/// Create a copy of PasswordVisibilityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordVisibilityStateCopyWith<PasswordVisibilityState> get copyWith => _$PasswordVisibilityStateCopyWithImpl<PasswordVisibilityState>(this as PasswordVisibilityState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordVisibilityState&&(identical(other.passwordVisible, passwordVisible) || other.passwordVisible == passwordVisible)&&(identical(other.confirmPasswordVisible, confirmPasswordVisible) || other.confirmPasswordVisible == confirmPasswordVisible));
}


@override
int get hashCode => Object.hash(runtimeType,passwordVisible,confirmPasswordVisible);

@override
String toString() {
  return 'PasswordVisibilityState(passwordVisible: $passwordVisible, confirmPasswordVisible: $confirmPasswordVisible)';
}


}

/// @nodoc
abstract mixin class $PasswordVisibilityStateCopyWith<$Res>  {
  factory $PasswordVisibilityStateCopyWith(PasswordVisibilityState value, $Res Function(PasswordVisibilityState) _then) = _$PasswordVisibilityStateCopyWithImpl;
@useResult
$Res call({
 bool passwordVisible, bool confirmPasswordVisible
});




}
/// @nodoc
class _$PasswordVisibilityStateCopyWithImpl<$Res>
    implements $PasswordVisibilityStateCopyWith<$Res> {
  _$PasswordVisibilityStateCopyWithImpl(this._self, this._then);

  final PasswordVisibilityState _self;
  final $Res Function(PasswordVisibilityState) _then;

/// Create a copy of PasswordVisibilityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? passwordVisible = null,Object? confirmPasswordVisible = null,}) {
  return _then(_self.copyWith(
passwordVisible: null == passwordVisible ? _self.passwordVisible : passwordVisible // ignore: cast_nullable_to_non_nullable
as bool,confirmPasswordVisible: null == confirmPasswordVisible ? _self.confirmPasswordVisible : confirmPasswordVisible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PasswordVisibilityState].
extension PasswordVisibilityStatePatterns on PasswordVisibilityState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PasswordVisibilityState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PasswordVisibilityState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PasswordVisibilityState value)  $default,){
final _that = this;
switch (_that) {
case _PasswordVisibilityState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PasswordVisibilityState value)?  $default,){
final _that = this;
switch (_that) {
case _PasswordVisibilityState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool passwordVisible,  bool confirmPasswordVisible)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PasswordVisibilityState() when $default != null:
return $default(_that.passwordVisible,_that.confirmPasswordVisible);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool passwordVisible,  bool confirmPasswordVisible)  $default,) {final _that = this;
switch (_that) {
case _PasswordVisibilityState():
return $default(_that.passwordVisible,_that.confirmPasswordVisible);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool passwordVisible,  bool confirmPasswordVisible)?  $default,) {final _that = this;
switch (_that) {
case _PasswordVisibilityState() when $default != null:
return $default(_that.passwordVisible,_that.confirmPasswordVisible);case _:
  return null;

}
}

}

/// @nodoc


class _PasswordVisibilityState implements PasswordVisibilityState {
  const _PasswordVisibilityState({this.passwordVisible = false, this.confirmPasswordVisible = false});
  

@override@JsonKey() final  bool passwordVisible;
@override@JsonKey() final  bool confirmPasswordVisible;

/// Create a copy of PasswordVisibilityState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordVisibilityStateCopyWith<_PasswordVisibilityState> get copyWith => __$PasswordVisibilityStateCopyWithImpl<_PasswordVisibilityState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordVisibilityState&&(identical(other.passwordVisible, passwordVisible) || other.passwordVisible == passwordVisible)&&(identical(other.confirmPasswordVisible, confirmPasswordVisible) || other.confirmPasswordVisible == confirmPasswordVisible));
}


@override
int get hashCode => Object.hash(runtimeType,passwordVisible,confirmPasswordVisible);

@override
String toString() {
  return 'PasswordVisibilityState(passwordVisible: $passwordVisible, confirmPasswordVisible: $confirmPasswordVisible)';
}


}

/// @nodoc
abstract mixin class _$PasswordVisibilityStateCopyWith<$Res> implements $PasswordVisibilityStateCopyWith<$Res> {
  factory _$PasswordVisibilityStateCopyWith(_PasswordVisibilityState value, $Res Function(_PasswordVisibilityState) _then) = __$PasswordVisibilityStateCopyWithImpl;
@override @useResult
$Res call({
 bool passwordVisible, bool confirmPasswordVisible
});




}
/// @nodoc
class __$PasswordVisibilityStateCopyWithImpl<$Res>
    implements _$PasswordVisibilityStateCopyWith<$Res> {
  __$PasswordVisibilityStateCopyWithImpl(this._self, this._then);

  final _PasswordVisibilityState _self;
  final $Res Function(_PasswordVisibilityState) _then;

/// Create a copy of PasswordVisibilityState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? passwordVisible = null,Object? confirmPasswordVisible = null,}) {
  return _then(_PasswordVisibilityState(
passwordVisible: null == passwordVisible ? _self.passwordVisible : passwordVisible // ignore: cast_nullable_to_non_nullable
as bool,confirmPasswordVisible: null == confirmPasswordVisible ? _self.confirmPasswordVisible : confirmPasswordVisible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
