// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingState {

 int get annualReadingGoal; String get annualReadingGoalInput; int get annualGoalInputRevision;
/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingStateCopyWith<OnboardingState> get copyWith => _$OnboardingStateCopyWithImpl<OnboardingState>(this as OnboardingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingState&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualReadingGoalInput, annualReadingGoalInput) || other.annualReadingGoalInput == annualReadingGoalInput)&&(identical(other.annualGoalInputRevision, annualGoalInputRevision) || other.annualGoalInputRevision == annualGoalInputRevision));
}


@override
int get hashCode => Object.hash(runtimeType,annualReadingGoal,annualReadingGoalInput,annualGoalInputRevision);

@override
String toString() {
  return 'OnboardingState(annualReadingGoal: $annualReadingGoal, annualReadingGoalInput: $annualReadingGoalInput, annualGoalInputRevision: $annualGoalInputRevision)';
}


}

/// @nodoc
abstract mixin class $OnboardingStateCopyWith<$Res>  {
  factory $OnboardingStateCopyWith(OnboardingState value, $Res Function(OnboardingState) _then) = _$OnboardingStateCopyWithImpl;
@useResult
$Res call({
 int annualReadingGoal, String annualReadingGoalInput, int annualGoalInputRevision
});




}
/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._self, this._then);

  final OnboardingState _self;
  final $Res Function(OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? annualReadingGoal = null,Object? annualReadingGoalInput = null,Object? annualGoalInputRevision = null,}) {
  return _then(_self.copyWith(
annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualReadingGoalInput: null == annualReadingGoalInput ? _self.annualReadingGoalInput : annualReadingGoalInput // ignore: cast_nullable_to_non_nullable
as String,annualGoalInputRevision: null == annualGoalInputRevision ? _self.annualGoalInputRevision : annualGoalInputRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingState].
extension OnboardingStatePatterns on OnboardingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OnboardingInitial value)?  initial,TResult Function( OnboardingLoading value)?  loading,TResult Function( OnboardingRequired value)?  required,TResult Function( OnboardingCompleted value)?  completed,TResult Function( OnboardingError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OnboardingInitial() when initial != null:
return initial(_that);case OnboardingLoading() when loading != null:
return loading(_that);case OnboardingRequired() when required != null:
return required(_that);case OnboardingCompleted() when completed != null:
return completed(_that);case OnboardingError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OnboardingInitial value)  initial,required TResult Function( OnboardingLoading value)  loading,required TResult Function( OnboardingRequired value)  required,required TResult Function( OnboardingCompleted value)  completed,required TResult Function( OnboardingError value)  error,}){
final _that = this;
switch (_that) {
case OnboardingInitial():
return initial(_that);case OnboardingLoading():
return loading(_that);case OnboardingRequired():
return required(_that);case OnboardingCompleted():
return completed(_that);case OnboardingError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OnboardingInitial value)?  initial,TResult? Function( OnboardingLoading value)?  loading,TResult? Function( OnboardingRequired value)?  required,TResult? Function( OnboardingCompleted value)?  completed,TResult? Function( OnboardingError value)?  error,}){
final _that = this;
switch (_that) {
case OnboardingInitial() when initial != null:
return initial(_that);case OnboardingLoading() when loading != null:
return loading(_that);case OnboardingRequired() when required != null:
return required(_that);case OnboardingCompleted() when completed != null:
return completed(_that);case OnboardingError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  initial,TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  loading,TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  required,TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  completed,TResult Function( Object error,  int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OnboardingInitial() when initial != null:
return initial(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingLoading() when loading != null:
return loading(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingRequired() when required != null:
return required(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingCompleted() when completed != null:
return completed(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingError() when error != null:
return error(_that.error,_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)  initial,required TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)  loading,required TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)  required,required TResult Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)  completed,required TResult Function( Object error,  int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)  error,}) {final _that = this;
switch (_that) {
case OnboardingInitial():
return initial(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingLoading():
return loading(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingRequired():
return required(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingCompleted():
return completed(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingError():
return error(_that.error,_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  initial,TResult? Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  loading,TResult? Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  required,TResult? Function( int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  completed,TResult? Function( Object error,  int annualReadingGoal,  String annualReadingGoalInput,  int annualGoalInputRevision)?  error,}) {final _that = this;
switch (_that) {
case OnboardingInitial() when initial != null:
return initial(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingLoading() when loading != null:
return loading(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingRequired() when required != null:
return required(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingCompleted() when completed != null:
return completed(_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case OnboardingError() when error != null:
return error(_that.error,_that.annualReadingGoal,_that.annualReadingGoalInput,_that.annualGoalInputRevision);case _:
  return null;

}
}

}

/// @nodoc


class OnboardingInitial extends OnboardingState {
  const OnboardingInitial({this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal, this.annualReadingGoalInput = _defaultGoalInput, this.annualGoalInputRevision = 0}): super._();
  

@override@JsonKey() final  int annualReadingGoal;
@override@JsonKey() final  String annualReadingGoalInput;
@override@JsonKey() final  int annualGoalInputRevision;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingInitialCopyWith<OnboardingInitial> get copyWith => _$OnboardingInitialCopyWithImpl<OnboardingInitial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingInitial&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualReadingGoalInput, annualReadingGoalInput) || other.annualReadingGoalInput == annualReadingGoalInput)&&(identical(other.annualGoalInputRevision, annualGoalInputRevision) || other.annualGoalInputRevision == annualGoalInputRevision));
}


@override
int get hashCode => Object.hash(runtimeType,annualReadingGoal,annualReadingGoalInput,annualGoalInputRevision);

@override
String toString() {
  return 'OnboardingState.initial(annualReadingGoal: $annualReadingGoal, annualReadingGoalInput: $annualReadingGoalInput, annualGoalInputRevision: $annualGoalInputRevision)';
}


}

/// @nodoc
abstract mixin class $OnboardingInitialCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory $OnboardingInitialCopyWith(OnboardingInitial value, $Res Function(OnboardingInitial) _then) = _$OnboardingInitialCopyWithImpl;
@override @useResult
$Res call({
 int annualReadingGoal, String annualReadingGoalInput, int annualGoalInputRevision
});




}
/// @nodoc
class _$OnboardingInitialCopyWithImpl<$Res>
    implements $OnboardingInitialCopyWith<$Res> {
  _$OnboardingInitialCopyWithImpl(this._self, this._then);

  final OnboardingInitial _self;
  final $Res Function(OnboardingInitial) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? annualReadingGoal = null,Object? annualReadingGoalInput = null,Object? annualGoalInputRevision = null,}) {
  return _then(OnboardingInitial(
annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualReadingGoalInput: null == annualReadingGoalInput ? _self.annualReadingGoalInput : annualReadingGoalInput // ignore: cast_nullable_to_non_nullable
as String,annualGoalInputRevision: null == annualGoalInputRevision ? _self.annualGoalInputRevision : annualGoalInputRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class OnboardingLoading extends OnboardingState {
  const OnboardingLoading({this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal, this.annualReadingGoalInput = _defaultGoalInput, this.annualGoalInputRevision = 0}): super._();
  

@override@JsonKey() final  int annualReadingGoal;
@override@JsonKey() final  String annualReadingGoalInput;
@override@JsonKey() final  int annualGoalInputRevision;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingLoadingCopyWith<OnboardingLoading> get copyWith => _$OnboardingLoadingCopyWithImpl<OnboardingLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingLoading&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualReadingGoalInput, annualReadingGoalInput) || other.annualReadingGoalInput == annualReadingGoalInput)&&(identical(other.annualGoalInputRevision, annualGoalInputRevision) || other.annualGoalInputRevision == annualGoalInputRevision));
}


@override
int get hashCode => Object.hash(runtimeType,annualReadingGoal,annualReadingGoalInput,annualGoalInputRevision);

@override
String toString() {
  return 'OnboardingState.loading(annualReadingGoal: $annualReadingGoal, annualReadingGoalInput: $annualReadingGoalInput, annualGoalInputRevision: $annualGoalInputRevision)';
}


}

/// @nodoc
abstract mixin class $OnboardingLoadingCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory $OnboardingLoadingCopyWith(OnboardingLoading value, $Res Function(OnboardingLoading) _then) = _$OnboardingLoadingCopyWithImpl;
@override @useResult
$Res call({
 int annualReadingGoal, String annualReadingGoalInput, int annualGoalInputRevision
});




}
/// @nodoc
class _$OnboardingLoadingCopyWithImpl<$Res>
    implements $OnboardingLoadingCopyWith<$Res> {
  _$OnboardingLoadingCopyWithImpl(this._self, this._then);

  final OnboardingLoading _self;
  final $Res Function(OnboardingLoading) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? annualReadingGoal = null,Object? annualReadingGoalInput = null,Object? annualGoalInputRevision = null,}) {
  return _then(OnboardingLoading(
annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualReadingGoalInput: null == annualReadingGoalInput ? _self.annualReadingGoalInput : annualReadingGoalInput // ignore: cast_nullable_to_non_nullable
as String,annualGoalInputRevision: null == annualGoalInputRevision ? _self.annualGoalInputRevision : annualGoalInputRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class OnboardingRequired extends OnboardingState {
  const OnboardingRequired({this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal, this.annualReadingGoalInput = _defaultGoalInput, this.annualGoalInputRevision = 0}): super._();
  

@override@JsonKey() final  int annualReadingGoal;
@override@JsonKey() final  String annualReadingGoalInput;
@override@JsonKey() final  int annualGoalInputRevision;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingRequiredCopyWith<OnboardingRequired> get copyWith => _$OnboardingRequiredCopyWithImpl<OnboardingRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingRequired&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualReadingGoalInput, annualReadingGoalInput) || other.annualReadingGoalInput == annualReadingGoalInput)&&(identical(other.annualGoalInputRevision, annualGoalInputRevision) || other.annualGoalInputRevision == annualGoalInputRevision));
}


@override
int get hashCode => Object.hash(runtimeType,annualReadingGoal,annualReadingGoalInput,annualGoalInputRevision);

@override
String toString() {
  return 'OnboardingState.required(annualReadingGoal: $annualReadingGoal, annualReadingGoalInput: $annualReadingGoalInput, annualGoalInputRevision: $annualGoalInputRevision)';
}


}

/// @nodoc
abstract mixin class $OnboardingRequiredCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory $OnboardingRequiredCopyWith(OnboardingRequired value, $Res Function(OnboardingRequired) _then) = _$OnboardingRequiredCopyWithImpl;
@override @useResult
$Res call({
 int annualReadingGoal, String annualReadingGoalInput, int annualGoalInputRevision
});




}
/// @nodoc
class _$OnboardingRequiredCopyWithImpl<$Res>
    implements $OnboardingRequiredCopyWith<$Res> {
  _$OnboardingRequiredCopyWithImpl(this._self, this._then);

  final OnboardingRequired _self;
  final $Res Function(OnboardingRequired) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? annualReadingGoal = null,Object? annualReadingGoalInput = null,Object? annualGoalInputRevision = null,}) {
  return _then(OnboardingRequired(
annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualReadingGoalInput: null == annualReadingGoalInput ? _self.annualReadingGoalInput : annualReadingGoalInput // ignore: cast_nullable_to_non_nullable
as String,annualGoalInputRevision: null == annualGoalInputRevision ? _self.annualGoalInputRevision : annualGoalInputRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class OnboardingCompleted extends OnboardingState {
  const OnboardingCompleted({this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal, this.annualReadingGoalInput = _defaultGoalInput, this.annualGoalInputRevision = 0}): super._();
  

@override@JsonKey() final  int annualReadingGoal;
@override@JsonKey() final  String annualReadingGoalInput;
@override@JsonKey() final  int annualGoalInputRevision;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingCompletedCopyWith<OnboardingCompleted> get copyWith => _$OnboardingCompletedCopyWithImpl<OnboardingCompleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingCompleted&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualReadingGoalInput, annualReadingGoalInput) || other.annualReadingGoalInput == annualReadingGoalInput)&&(identical(other.annualGoalInputRevision, annualGoalInputRevision) || other.annualGoalInputRevision == annualGoalInputRevision));
}


@override
int get hashCode => Object.hash(runtimeType,annualReadingGoal,annualReadingGoalInput,annualGoalInputRevision);

@override
String toString() {
  return 'OnboardingState.completed(annualReadingGoal: $annualReadingGoal, annualReadingGoalInput: $annualReadingGoalInput, annualGoalInputRevision: $annualGoalInputRevision)';
}


}

/// @nodoc
abstract mixin class $OnboardingCompletedCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory $OnboardingCompletedCopyWith(OnboardingCompleted value, $Res Function(OnboardingCompleted) _then) = _$OnboardingCompletedCopyWithImpl;
@override @useResult
$Res call({
 int annualReadingGoal, String annualReadingGoalInput, int annualGoalInputRevision
});




}
/// @nodoc
class _$OnboardingCompletedCopyWithImpl<$Res>
    implements $OnboardingCompletedCopyWith<$Res> {
  _$OnboardingCompletedCopyWithImpl(this._self, this._then);

  final OnboardingCompleted _self;
  final $Res Function(OnboardingCompleted) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? annualReadingGoal = null,Object? annualReadingGoalInput = null,Object? annualGoalInputRevision = null,}) {
  return _then(OnboardingCompleted(
annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualReadingGoalInput: null == annualReadingGoalInput ? _self.annualReadingGoalInput : annualReadingGoalInput // ignore: cast_nullable_to_non_nullable
as String,annualGoalInputRevision: null == annualGoalInputRevision ? _self.annualGoalInputRevision : annualGoalInputRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class OnboardingError extends OnboardingState {
  const OnboardingError(this.error, {this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal, this.annualReadingGoalInput = _defaultGoalInput, this.annualGoalInputRevision = 0}): super._();
  

 final  Object error;
@override@JsonKey() final  int annualReadingGoal;
@override@JsonKey() final  String annualReadingGoalInput;
@override@JsonKey() final  int annualGoalInputRevision;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingErrorCopyWith<OnboardingError> get copyWith => _$OnboardingErrorCopyWithImpl<OnboardingError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingError&&const DeepCollectionEquality().equals(other.error, error)&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualReadingGoalInput, annualReadingGoalInput) || other.annualReadingGoalInput == annualReadingGoalInput)&&(identical(other.annualGoalInputRevision, annualGoalInputRevision) || other.annualGoalInputRevision == annualGoalInputRevision));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error),annualReadingGoal,annualReadingGoalInput,annualGoalInputRevision);

@override
String toString() {
  return 'OnboardingState.error(error: $error, annualReadingGoal: $annualReadingGoal, annualReadingGoalInput: $annualReadingGoalInput, annualGoalInputRevision: $annualGoalInputRevision)';
}


}

/// @nodoc
abstract mixin class $OnboardingErrorCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory $OnboardingErrorCopyWith(OnboardingError value, $Res Function(OnboardingError) _then) = _$OnboardingErrorCopyWithImpl;
@override @useResult
$Res call({
 Object error, int annualReadingGoal, String annualReadingGoalInput, int annualGoalInputRevision
});




}
/// @nodoc
class _$OnboardingErrorCopyWithImpl<$Res>
    implements $OnboardingErrorCopyWith<$Res> {
  _$OnboardingErrorCopyWithImpl(this._self, this._then);

  final OnboardingError _self;
  final $Res Function(OnboardingError) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? annualReadingGoal = null,Object? annualReadingGoalInput = null,Object? annualGoalInputRevision = null,}) {
  return _then(OnboardingError(
null == error ? _self.error : error ,annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualReadingGoalInput: null == annualReadingGoalInput ? _self.annualReadingGoalInput : annualReadingGoalInput // ignore: cast_nullable_to_non_nullable
as String,annualGoalInputRevision: null == annualGoalInputRevision ? _self.annualGoalInputRevision : annualGoalInputRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
