import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/reading_goal_constants.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../../core/services/preferences_service.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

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

class ProfileState {
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.firstName = '',
    this.lastName = '',
    this.username = '',
    this.email = '',
    this.hasDisplayName = false,
    this.photoBytes,
    this.emailVerified = false,
    this.memberSince,
    this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal,
    this.annualGoalDraft = ReadingGoalConstants.defaultAnnualBookGoal,
    this.errorMessage,
  });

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
      email: profile.email,
      hasDisplayName: profile.hasDisplayName,
      photoBytes: profile.photoBytes,
      emailVerified: profile.emailVerified,
      memberSince: profile.memberSince,
      annualReadingGoal: profile.annualReadingGoal ?? fallbackAnnualReadingGoal,
      annualGoalDraft: profile.annualReadingGoal ?? fallbackAnnualReadingGoal,
      errorMessage: errorMessage,
    );
  }

  final ProfileStatus status;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final bool hasDisplayName;
  final Uint8List? photoBytes;
  final bool emailVerified;
  final DateTime? memberSince;
  final int annualReadingGoal;
  final int annualGoalDraft;
  final String? errorMessage;

  bool get isSaving =>
      status == ProfileStatus.saving || status == ProfileStatus.savingGoal;
  bool get isUploadingPhoto => status == ProfileStatus.uploadingPhoto;

  ProfileState copyWith({
    ProfileStatus? status,
    String? firstName,
    String? lastName,
    String? username,
    String? email,
    bool? hasDisplayName,
    Uint8List? photoBytes,
    bool? emailVerified,
    DateTime? memberSince,
    int? annualReadingGoal,
    int? annualGoalDraft,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      username: username ?? this.username,
      email: email ?? this.email,
      hasDisplayName: hasDisplayName ?? this.hasDisplayName,
      photoBytes: photoBytes ?? this.photoBytes,
      emailVerified: emailVerified ?? this.emailVerified,
      memberSince: memberSince ?? this.memberSince,
      annualReadingGoal: annualReadingGoal ?? this.annualReadingGoal,
      annualGoalDraft: annualGoalDraft ?? this.annualGoalDraft,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ProfileState &&
        status == other.status &&
        firstName == other.firstName &&
        lastName == other.lastName &&
        username == other.username &&
        email == other.email &&
        hasDisplayName == other.hasDisplayName &&
        listEquals(photoBytes, other.photoBytes) &&
        emailVerified == other.emailVerified &&
        memberSince == other.memberSince &&
        annualReadingGoal == other.annualReadingGoal &&
        annualGoalDraft == other.annualGoalDraft &&
        errorMessage == other.errorMessage;
  }

  @override
  int get hashCode => Object.hash(
    status,
    firstName,
    lastName,
    username,
    email,
    hasDisplayName,
    emailVerified,
    memberSince,
    annualReadingGoal,
    annualGoalDraft,
    errorMessage,
    Object.hashAll(photoBytes ?? const <int>[]),
  );
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(ProfileRepository repository, PreferencesService preferences)
    : _repository = repository,
      _preferences = preferences,
      super(
        ProfileState(
          status: ProfileStatus.loading,
          annualReadingGoal: preferences.annualReadingGoal,
          annualGoalDraft: preferences.annualReadingGoal,
        ),
      ) {
    load();
  }

  final ProfileRepository _repository;
  final PreferencesService _preferences;

  Future<void> load() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearError: true));

    final result = await _repository.loadProfile();
    switch (result) {
      case Success(:final value):
        final initialGoal =
            value.annualReadingGoal ?? _preferences.annualReadingGoal;
        emit(
          ProfileState.fromProfile(
            value,
            fallbackAnnualReadingGoal: initialGoal,
          ),
        );
        await _preferences.setAnnualReadingGoal(initialGoal);
        if (value.annualReadingGoal == null) {
          final saved = await _repository.updateAnnualReadingGoal(initialGoal);
          if (isClosed) return;
          if (saved case Success(:final value)) {
            emit(
              ProfileState.fromProfile(
                value,
                fallbackAnnualReadingGoal: initialGoal,
              ),
            );
          }
        }
      case Error(:final failure):
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> saveProfile({
    required String firstName,
    required String lastName,
    required String username,
  }) async {
    if (state.isSaving || state.isUploadingPhoto) return;

    final trimmedFirstName = firstName.trim();
    final trimmedLastName = lastName.trim();
    final trimmedUsername = username.trim();
    final unchanged =
        trimmedFirstName == state.firstName &&
        trimmedLastName == state.lastName &&
        trimmedUsername == state.username &&
        state.hasDisplayName;
    if (unchanged) return;

    emit(state.copyWith(status: ProfileStatus.saving, clearError: true));

    final result = await _repository.updateProfile(
      firstName: trimmedFirstName,
      lastName: trimmedLastName,
      username: trimmedUsername,
    );
    switch (result) {
      case Success(:final value):
        emit(ProfileState.fromProfile(value, status: ProfileStatus.saved));
      case Error(:final failure):
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  void beginAnnualGoalEdit() {
    emit(state.copyWith(annualGoalDraft: state.annualReadingGoal));
  }

  void adjustAnnualGoalDraft(int change) {
    final goal = (state.annualGoalDraft + change)
        .clamp(
          ReadingGoalConstants.minimumAnnualBookGoal,
          ReadingGoalConstants.maximumAnnualBookGoal,
        )
        .toInt();
    emit(state.copyWith(annualGoalDraft: goal));
  }

  Future<bool> saveAnnualReadingGoal({int? goal}) async {
    if (state.isSaving || state.isUploadingPhoto) return false;
    final nextGoal = (goal ?? state.annualGoalDraft)
        .clamp(
          ReadingGoalConstants.minimumAnnualBookGoal,
          ReadingGoalConstants.maximumAnnualBookGoal,
        )
        .toInt();
    if (nextGoal == state.annualReadingGoal) return true;

    emit(
      state.copyWith(
        status: ProfileStatus.savingGoal,
        annualGoalDraft: nextGoal,
        clearError: true,
      ),
    );
    final result = await _repository.updateAnnualReadingGoal(nextGoal);
    switch (result) {
      case Success(:final value):
        await _preferences.setAnnualReadingGoal(nextGoal);
        emit(
          ProfileState.fromProfile(
            value,
            status: ProfileStatus.goalSaved,
            fallbackAnnualReadingGoal: nextGoal,
          ),
        );
        return true;
      case Error(:final failure):
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
        return false;
    }
  }

  Future<bool> uploadPhoto(Uint8List bytes) async {
    if (bytes.isEmpty || state.isSaving || state.isUploadingPhoto) return false;

    emit(
      state.copyWith(status: ProfileStatus.uploadingPhoto, clearError: true),
    );

    final result = await _repository.updatePhoto(bytes);
    switch (result) {
      case Success(:final value):
        emit(ProfileState.fromProfile(value, status: ProfileStatus.saved));
        return true;
      case Error(:final failure):
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: _photoMessage(failure),
          ),
        );
        return false;
    }
  }

  String _photoMessage(Failure failure) {
    if (failure is UnknownFailure) return AppStrings.profilePhotoUploadFailed;
    return FailureMessage.of(failure);
  }
}
