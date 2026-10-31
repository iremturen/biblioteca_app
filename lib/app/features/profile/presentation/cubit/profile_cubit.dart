import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/reading_goal_constants.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../../core/services/preferences_service.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/repositories/profile_repository.dart';
import 'profile_state.dart';

export 'profile_state.dart';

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
    emit(state.copyWith(status: ProfileStatus.loading, errorMessage: null));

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

    emit(state.copyWith(status: ProfileStatus.saving, errorMessage: null));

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
        errorMessage: null,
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
      state.copyWith(status: ProfileStatus.uploadingPhoto, errorMessage: null),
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
