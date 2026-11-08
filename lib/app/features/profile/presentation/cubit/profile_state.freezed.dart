// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {

 ProfileStatus get status; String get firstName; String get lastName; String get username; String get bio; String get email; bool get hasDisplayName; Uint8List? get photoBytes; bool get emailVerified; DateTime? get memberSince; int get annualReadingGoal; int get annualGoalDraft; String get goalInput; int get goalInputRevision; String get formFirstName; String get formLastName; String get formUsername; String get formBio; bool get isFormDirty; int get formRevision; String? get errorMessage;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.username, username) || other.username == username)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.email, email) || other.email == email)&&(identical(other.hasDisplayName, hasDisplayName) || other.hasDisplayName == hasDisplayName)&&const DeepCollectionEquality().equals(other.photoBytes, photoBytes)&&(identical(other.emailVerified, emailVerified) || other.emailVerified == emailVerified)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince)&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualGoalDraft, annualGoalDraft) || other.annualGoalDraft == annualGoalDraft)&&(identical(other.goalInput, goalInput) || other.goalInput == goalInput)&&(identical(other.goalInputRevision, goalInputRevision) || other.goalInputRevision == goalInputRevision)&&(identical(other.formFirstName, formFirstName) || other.formFirstName == formFirstName)&&(identical(other.formLastName, formLastName) || other.formLastName == formLastName)&&(identical(other.formUsername, formUsername) || other.formUsername == formUsername)&&(identical(other.formBio, formBio) || other.formBio == formBio)&&(identical(other.isFormDirty, isFormDirty) || other.isFormDirty == isFormDirty)&&(identical(other.formRevision, formRevision) || other.formRevision == formRevision)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,status,firstName,lastName,username,bio,email,hasDisplayName,const DeepCollectionEquality().hash(photoBytes),emailVerified,memberSince,annualReadingGoal,annualGoalDraft,goalInput,goalInputRevision,formFirstName,formLastName,formUsername,formBio,isFormDirty,formRevision,errorMessage]);

@override
String toString() {
  return 'ProfileState(status: $status, firstName: $firstName, lastName: $lastName, username: $username, bio: $bio, email: $email, hasDisplayName: $hasDisplayName, photoBytes: $photoBytes, emailVerified: $emailVerified, memberSince: $memberSince, annualReadingGoal: $annualReadingGoal, annualGoalDraft: $annualGoalDraft, goalInput: $goalInput, goalInputRevision: $goalInputRevision, formFirstName: $formFirstName, formLastName: $formLastName, formUsername: $formUsername, formBio: $formBio, isFormDirty: $isFormDirty, formRevision: $formRevision, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 ProfileStatus status, String firstName, String lastName, String username, String bio, String email, bool hasDisplayName, Uint8List? photoBytes, bool emailVerified, DateTime? memberSince, int annualReadingGoal, int annualGoalDraft, String goalInput, int goalInputRevision, String formFirstName, String formLastName, String formUsername, String formBio, bool isFormDirty, int formRevision, String? errorMessage
});




}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? firstName = null,Object? lastName = null,Object? username = null,Object? bio = null,Object? email = null,Object? hasDisplayName = null,Object? photoBytes = freezed,Object? emailVerified = null,Object? memberSince = freezed,Object? annualReadingGoal = null,Object? annualGoalDraft = null,Object? goalInput = null,Object? goalInputRevision = null,Object? formFirstName = null,Object? formLastName = null,Object? formUsername = null,Object? formBio = null,Object? isFormDirty = null,Object? formRevision = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProfileStatus,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,hasDisplayName: null == hasDisplayName ? _self.hasDisplayName : hasDisplayName // ignore: cast_nullable_to_non_nullable
as bool,photoBytes: freezed == photoBytes ? _self.photoBytes : photoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,emailVerified: null == emailVerified ? _self.emailVerified : emailVerified // ignore: cast_nullable_to_non_nullable
as bool,memberSince: freezed == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as DateTime?,annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualGoalDraft: null == annualGoalDraft ? _self.annualGoalDraft : annualGoalDraft // ignore: cast_nullable_to_non_nullable
as int,goalInput: null == goalInput ? _self.goalInput : goalInput // ignore: cast_nullable_to_non_nullable
as String,goalInputRevision: null == goalInputRevision ? _self.goalInputRevision : goalInputRevision // ignore: cast_nullable_to_non_nullable
as int,formFirstName: null == formFirstName ? _self.formFirstName : formFirstName // ignore: cast_nullable_to_non_nullable
as String,formLastName: null == formLastName ? _self.formLastName : formLastName // ignore: cast_nullable_to_non_nullable
as String,formUsername: null == formUsername ? _self.formUsername : formUsername // ignore: cast_nullable_to_non_nullable
as String,formBio: null == formBio ? _self.formBio : formBio // ignore: cast_nullable_to_non_nullable
as String,isFormDirty: null == isFormDirty ? _self.isFormDirty : isFormDirty // ignore: cast_nullable_to_non_nullable
as bool,formRevision: null == formRevision ? _self.formRevision : formRevision // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfileStatus status,  String firstName,  String lastName,  String username,  String bio,  String email,  bool hasDisplayName,  Uint8List? photoBytes,  bool emailVerified,  DateTime? memberSince,  int annualReadingGoal,  int annualGoalDraft,  String goalInput,  int goalInputRevision,  String formFirstName,  String formLastName,  String formUsername,  String formBio,  bool isFormDirty,  int formRevision,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.firstName,_that.lastName,_that.username,_that.bio,_that.email,_that.hasDisplayName,_that.photoBytes,_that.emailVerified,_that.memberSince,_that.annualReadingGoal,_that.annualGoalDraft,_that.goalInput,_that.goalInputRevision,_that.formFirstName,_that.formLastName,_that.formUsername,_that.formBio,_that.isFormDirty,_that.formRevision,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfileStatus status,  String firstName,  String lastName,  String username,  String bio,  String email,  bool hasDisplayName,  Uint8List? photoBytes,  bool emailVerified,  DateTime? memberSince,  int annualReadingGoal,  int annualGoalDraft,  String goalInput,  int goalInputRevision,  String formFirstName,  String formLastName,  String formUsername,  String formBio,  bool isFormDirty,  int formRevision,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.status,_that.firstName,_that.lastName,_that.username,_that.bio,_that.email,_that.hasDisplayName,_that.photoBytes,_that.emailVerified,_that.memberSince,_that.annualReadingGoal,_that.annualGoalDraft,_that.goalInput,_that.goalInputRevision,_that.formFirstName,_that.formLastName,_that.formUsername,_that.formBio,_that.isFormDirty,_that.formRevision,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfileStatus status,  String firstName,  String lastName,  String username,  String bio,  String email,  bool hasDisplayName,  Uint8List? photoBytes,  bool emailVerified,  DateTime? memberSince,  int annualReadingGoal,  int annualGoalDraft,  String goalInput,  int goalInputRevision,  String formFirstName,  String formLastName,  String formUsername,  String formBio,  bool isFormDirty,  int formRevision,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.firstName,_that.lastName,_that.username,_that.bio,_that.email,_that.hasDisplayName,_that.photoBytes,_that.emailVerified,_that.memberSince,_that.annualReadingGoal,_that.annualGoalDraft,_that.goalInput,_that.goalInputRevision,_that.formFirstName,_that.formLastName,_that.formUsername,_that.formBio,_that.isFormDirty,_that.formRevision,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState extends ProfileState {
  const _ProfileState({this.status = ProfileStatus.initial, this.firstName = '', this.lastName = '', this.username = '', this.bio = '', this.email = '', this.hasDisplayName = false, this.photoBytes, this.emailVerified = false, this.memberSince, this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal, this.annualGoalDraft = ReadingGoalConstants.defaultAnnualBookGoal, this.goalInput = '', this.goalInputRevision = 0, this.formFirstName = '', this.formLastName = '', this.formUsername = '', this.formBio = '', this.isFormDirty = false, this.formRevision = 0, this.errorMessage}): super._();
  

@override@JsonKey() final  ProfileStatus status;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override@JsonKey() final  String username;
@override@JsonKey() final  String bio;
@override@JsonKey() final  String email;
@override@JsonKey() final  bool hasDisplayName;
@override final  Uint8List? photoBytes;
@override@JsonKey() final  bool emailVerified;
@override final  DateTime? memberSince;
@override@JsonKey() final  int annualReadingGoal;
@override@JsonKey() final  int annualGoalDraft;
@override@JsonKey() final  String goalInput;
@override@JsonKey() final  int goalInputRevision;
@override@JsonKey() final  String formFirstName;
@override@JsonKey() final  String formLastName;
@override@JsonKey() final  String formUsername;
@override@JsonKey() final  String formBio;
@override@JsonKey() final  bool isFormDirty;
@override@JsonKey() final  int formRevision;
@override final  String? errorMessage;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.username, username) || other.username == username)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.email, email) || other.email == email)&&(identical(other.hasDisplayName, hasDisplayName) || other.hasDisplayName == hasDisplayName)&&const DeepCollectionEquality().equals(other.photoBytes, photoBytes)&&(identical(other.emailVerified, emailVerified) || other.emailVerified == emailVerified)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince)&&(identical(other.annualReadingGoal, annualReadingGoal) || other.annualReadingGoal == annualReadingGoal)&&(identical(other.annualGoalDraft, annualGoalDraft) || other.annualGoalDraft == annualGoalDraft)&&(identical(other.goalInput, goalInput) || other.goalInput == goalInput)&&(identical(other.goalInputRevision, goalInputRevision) || other.goalInputRevision == goalInputRevision)&&(identical(other.formFirstName, formFirstName) || other.formFirstName == formFirstName)&&(identical(other.formLastName, formLastName) || other.formLastName == formLastName)&&(identical(other.formUsername, formUsername) || other.formUsername == formUsername)&&(identical(other.formBio, formBio) || other.formBio == formBio)&&(identical(other.isFormDirty, isFormDirty) || other.isFormDirty == isFormDirty)&&(identical(other.formRevision, formRevision) || other.formRevision == formRevision)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,status,firstName,lastName,username,bio,email,hasDisplayName,const DeepCollectionEquality().hash(photoBytes),emailVerified,memberSince,annualReadingGoal,annualGoalDraft,goalInput,goalInputRevision,formFirstName,formLastName,formUsername,formBio,isFormDirty,formRevision,errorMessage]);

@override
String toString() {
  return 'ProfileState(status: $status, firstName: $firstName, lastName: $lastName, username: $username, bio: $bio, email: $email, hasDisplayName: $hasDisplayName, photoBytes: $photoBytes, emailVerified: $emailVerified, memberSince: $memberSince, annualReadingGoal: $annualReadingGoal, annualGoalDraft: $annualGoalDraft, goalInput: $goalInput, goalInputRevision: $goalInputRevision, formFirstName: $formFirstName, formLastName: $formLastName, formUsername: $formUsername, formBio: $formBio, isFormDirty: $isFormDirty, formRevision: $formRevision, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 ProfileStatus status, String firstName, String lastName, String username, String bio, String email, bool hasDisplayName, Uint8List? photoBytes, bool emailVerified, DateTime? memberSince, int annualReadingGoal, int annualGoalDraft, String goalInput, int goalInputRevision, String formFirstName, String formLastName, String formUsername, String formBio, bool isFormDirty, int formRevision, String? errorMessage
});




}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? firstName = null,Object? lastName = null,Object? username = null,Object? bio = null,Object? email = null,Object? hasDisplayName = null,Object? photoBytes = freezed,Object? emailVerified = null,Object? memberSince = freezed,Object? annualReadingGoal = null,Object? annualGoalDraft = null,Object? goalInput = null,Object? goalInputRevision = null,Object? formFirstName = null,Object? formLastName = null,Object? formUsername = null,Object? formBio = null,Object? isFormDirty = null,Object? formRevision = null,Object? errorMessage = freezed,}) {
  return _then(_ProfileState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProfileStatus,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,hasDisplayName: null == hasDisplayName ? _self.hasDisplayName : hasDisplayName // ignore: cast_nullable_to_non_nullable
as bool,photoBytes: freezed == photoBytes ? _self.photoBytes : photoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,emailVerified: null == emailVerified ? _self.emailVerified : emailVerified // ignore: cast_nullable_to_non_nullable
as bool,memberSince: freezed == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as DateTime?,annualReadingGoal: null == annualReadingGoal ? _self.annualReadingGoal : annualReadingGoal // ignore: cast_nullable_to_non_nullable
as int,annualGoalDraft: null == annualGoalDraft ? _self.annualGoalDraft : annualGoalDraft // ignore: cast_nullable_to_non_nullable
as int,goalInput: null == goalInput ? _self.goalInput : goalInput // ignore: cast_nullable_to_non_nullable
as String,goalInputRevision: null == goalInputRevision ? _self.goalInputRevision : goalInputRevision // ignore: cast_nullable_to_non_nullable
as int,formFirstName: null == formFirstName ? _self.formFirstName : formFirstName // ignore: cast_nullable_to_non_nullable
as String,formLastName: null == formLastName ? _self.formLastName : formLastName // ignore: cast_nullable_to_non_nullable
as String,formUsername: null == formUsername ? _self.formUsername : formUsername // ignore: cast_nullable_to_non_nullable
as String,formBio: null == formBio ? _self.formBio : formBio // ignore: cast_nullable_to_non_nullable
as String,isFormDirty: null == isFormDirty ? _self.isFormDirty : isFormDirty // ignore: cast_nullable_to_non_nullable
as bool,formRevision: null == formRevision ? _self.formRevision : formRevision // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
