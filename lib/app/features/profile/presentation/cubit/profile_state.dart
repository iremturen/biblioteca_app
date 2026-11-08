import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';
import '../../domain/models/user_profile.dart';

part 'profile_state.freezed.dart';

enum ProfileStatus {
  initial,
  loading,
  ready,
  saving,
  uploadingPhoto,
  savingGoal,
  goalSaved,
  saved,
  failure,
}

enum ProfileEditContentView { loading, failure, form }

enum ProfileEditNoticeView { hidden, success, failure }

enum ProfileHeaderBioView { hidden, visible }

enum ProfileHeaderGoalView { hidden, visible }

enum ProfileAvatarImageView { photo, placeholder }

enum ProfileAvatarDecorationView {
  none,
  uploading,
  editable,
  uploadingEditable,
}

enum ProfileAvatarTapView { enabled, disabled }

enum ProfileGoalProgressView { inProgress, reached }

enum ProfilePhotoSourceSelectionView { sourcePicker, gallery }

/// Profil ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class ProfileState with _$ProfileState {
  const ProfileState._();

  const factory ProfileState({
    @Default(ProfileStatus.initial) ProfileStatus status,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String username,
    @Default('') String bio,
    @Default('') String email,
    @Default(false) bool hasDisplayName,
    Uint8List? photoBytes,
    @Default(false) bool emailVerified,
    DateTime? memberSince,
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualReadingGoal,
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualGoalDraft,
    @Default('') String goalInput,
    @Default(0) int goalInputRevision,
    @Default('') String formFirstName,
    @Default('') String formLastName,
    @Default('') String formUsername,
    @Default('') String formBio,
    @Default(false) bool isFormDirty,
    @Default(0) int formRevision,
    String? errorMessage,
  }) = _ProfileState;

  factory ProfileState.fromProfile(
    UserProfile? profile, {
    ProfileStatus status = ProfileStatus.ready,
    String? errorMessage,
    int fallbackAnnualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal,
  }) {
    if (profile == null) {
      return ProfileState(status: status, errorMessage: errorMessage);
    }

    return ProfileState(
      status: status,
      firstName: profile.firstName,
      lastName: profile.lastName,
      username: profile.username,
      bio: profile.bio,
      email: profile.email,
      hasDisplayName: profile.hasDisplayName,
      photoBytes: profile.photoBytes,
      emailVerified: profile.emailVerified,
      memberSince: profile.memberSince,
      annualReadingGoal: profile.annualReadingGoal ?? fallbackAnnualReadingGoal,
      annualGoalDraft: profile.annualReadingGoal ?? fallbackAnnualReadingGoal,
      formFirstName: profile.firstName,
      formLastName: profile.lastName,
      formUsername: profile.username,
      formBio: profile.bio,
      errorMessage: errorMessage,
    );
  }

  bool get isSaving =>
      status == ProfileStatus.saving || status == ProfileStatus.savingGoal;
  bool get isUploadingPhoto => status == ProfileStatus.uploadingPhoto;

  bool get hasBio => bio.isNotEmpty;

  String get fullName => '$firstName $lastName'.trim();
}
