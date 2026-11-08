import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../common/models/app_snack_bar_notice.dart';
import '../../../../common/constants/app_colors.dart';
import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import 'package:biblioteca/app/features/profile/data/services/reading_goal_preferences_service.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import 'profile_state.dart';

export 'profile_state.dart';

/// Profil ekranının işlemlerini ve state geçişlerini yönetir.
class ProfileCubit extends Cubit<ProfileState> implements AppSnackBarHost {
  final StreamController<AppSnackBarNotice?> _snackBarController =
      StreamController<AppSnackBarNotice?>.broadcast();
  Timer? _snackBarTimer;
  AppSnackBarNotice? _currentSnackBar;

  @override
  Stream<AppSnackBarNotice?> get snackBarStream => _snackBarController.stream;

  @override
  AppSnackBarNotice? get currentSnackBar => _currentSnackBar;

  @override
  void showSnackBar(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    _snackBarTimer?.cancel();
    final (color, icon) = _snackBarAppearance(type);
    final notice = AppSnackBarNotice(
      message: message,
      type: type,
      color: color,
      icon: icon,
    );
    _currentSnackBar = notice;
    _snackBarController.add(notice);
    _snackBarTimer = Timer(const Duration(seconds: 2), dismissSnackBar);
  }

  (Color, IconData) _snackBarAppearance(AppSnackBarType type) => switch (type) {
    AppSnackBarType.info => (AppColors.charcoal, Icons.info_outline),
    AppSnackBarType.success => (AppColors.primary, Icons.check_circle_outline),
    AppSnackBarType.error => (AppColors.terracotta, Icons.error_outline),
  };

  @override
  void dismissSnackBar() {
    _snackBarTimer?.cancel();
    _snackBarTimer = null;
    _currentSnackBar = null;
    if (!_snackBarController.isClosed) _snackBarController.add(null);
  }

  @override
  Future<void> close() async {
    dismissSnackBar();
    await _snackBarController.close();
    await super.close();
  }

  ProfileCubit(
    ProfileRepository repository,
    ReadingGoalPreferencesService preferences, {
    String? userId,
  }) : _repository = repository,
       _preferences = preferences,
       _userId = userId,
       super(_initialState(repository, preferences, userId)) {
    load();
  }

  final ProfileRepository _repository;
  final ReadingGoalPreferencesService _preferences;
  String? _userId;
  int _loadGeneration = 0;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool get isGoalInputValid {
    final value = int.tryParse(state.goalInput);
    return value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
  }

  VoidCallback? annualGoalConfirmAction(VoidCallback action) =>
      isGoalInputValid ? action : null;

  bool get canDecreaseAnnualGoalDraft =>
      state.annualGoalDraft > ReadingGoalConstants.minimumAnnualBookGoal;

  bool get canIncreaseAnnualGoalDraft =>
      state.annualGoalDraft < ReadingGoalConstants.maximumAnnualBookGoal;

  ProfileEditContentView get editContentView =>
      switch ((state.status, state.email.isEmpty)) {
        (ProfileStatus.loading, true) => ProfileEditContentView.loading,
        (ProfileStatus.failure, true) => ProfileEditContentView.failure,
        _ => ProfileEditContentView.form,
      };

  ProfileEditNoticeView editNoticeView(ProfileState value) =>
      switch ((value.status, value.email.isEmpty)) {
        (ProfileStatus.saved, _) => ProfileEditNoticeView.success,
        (ProfileStatus.failure, _) => ProfileEditNoticeView.failure,
        _ => ProfileEditNoticeView.hidden,
      };

  ProfileHeaderBioView headerBioView(ProfileState value) =>
      value.hasBio ? ProfileHeaderBioView.visible : ProfileHeaderBioView.hidden;

  ProfileHeaderGoalView headerGoalView(bool showGoal) =>
      showGoal ? ProfileHeaderGoalView.visible : ProfileHeaderGoalView.hidden;

  ProfileGoalProgressView goalProgressView({
    required int finished,
    required int goal,
  }) => finished >= goal
      ? ProfileGoalProgressView.reached
      : ProfileGoalProgressView.inProgress;

  ProfileAvatarImageView avatarImageView(Uint8List? bytes) =>
      bytes != null && bytes.isNotEmpty
      ? ProfileAvatarImageView.photo
      : ProfileAvatarImageView.placeholder;

  ProfileAvatarDecorationView avatarDecorationView({
    required bool isUploading,
    required bool editable,
  }) => switch ((isUploading, editable)) {
    (false, false) => ProfileAvatarDecorationView.none,
    (true, false) => ProfileAvatarDecorationView.uploading,
    (false, true) => ProfileAvatarDecorationView.editable,
    (true, true) => ProfileAvatarDecorationView.uploadingEditable,
  };

  ProfileAvatarTapView avatarTapView({required bool editable}) =>
      editable && !state.isUploadingPhoto && !state.isSaving
      ? ProfileAvatarTapView.enabled
      : ProfileAvatarTapView.disabled;

  ProfilePhotoSourceSelectionView photoSourceSelectionView(
    TargetPlatform platform,
  ) => switch (platform) {
    TargetPlatform.iOS ||
    TargetPlatform.android => ProfilePhotoSourceSelectionView.sourcePicker,
    _ => ProfilePhotoSourceSelectionView.gallery,
  };

  VoidCallback? profileFormSaveAction(VoidCallback onSave) =>
      state.isUploadingPhoto ? null : onSave;

  Future<void> saveProfileForm() async {
    if (!formKey.currentState!.validate()) return;
    final form = state;
    final unchanged =
        form.formFirstName.trim() == form.firstName &&
        form.formLastName.trim() == form.lastName &&
        form.formUsername.trim() == form.username &&
        form.formBio.trim() == form.bio &&
        form.hasDisplayName;
    await saveProfile(
      firstName: form.formFirstName,
      lastName: form.formLastName,
      username: form.formUsername,
      bio: form.formBio,
    );
    if (unchanged || state.status == ProfileStatus.saved) {
      resetFormFromProfile();
    }
  }

  Future<void> reloadForUser(String? userId) async {
    if (_userId == userId) return;
    _userId = userId;
    // Invalidate any request started for the previous signed-in account.
    _loadGeneration++;
    final cached = userId == null ? null : _repository.cachedProfile(userId);
    final goal = _cachedGoal(_preferences, userId);
    emit(
      cached == null
          ? ProfileState(
              status: ProfileStatus.loading,
              annualReadingGoal: goal,
              annualGoalDraft: goal,
            )
          : ProfileState.fromProfile(cached),
    );
    await load();
  }

  static ProfileState _initialState(
    ProfileRepository repository,
    ReadingGoalPreferencesService preferences,
    String? userId,
  ) {
    final cached = userId == null ? null : repository.cachedProfile(userId);
    if (cached != null) return ProfileState.fromProfile(cached);

    final goal = _cachedGoal(preferences, userId);
    return ProfileState(
      status: ProfileStatus.loading,
      annualReadingGoal: goal,
      annualGoalDraft: goal,
    );
  }

  static int _cachedGoal(
    ReadingGoalPreferencesService preferences,
    String? userId,
  ) {
    if (userId == null) return ReadingGoalConstants.defaultAnnualBookGoal;
    return preferences.readingGoalForUser(userId) ??
        ReadingGoalConstants.defaultAnnualBookGoal;
  }

  Future<void> load() async {
    final generation = ++_loadGeneration;
    final showingProfile = _hasProfile(state);
    if (!showingProfile) {
      emit(state.copyWith(status: ProfileStatus.loading, errorMessage: null));
    }

    final result = await _repository.loadProfile();
    if (isClosed || generation != _loadGeneration) return;
    switch (result) {
      case Success(:final value):
        final goal =
            value.annualReadingGoal ??
            ReadingGoalConstants.defaultAnnualBookGoal;
        emit(_profileState(value, fallbackAnnualReadingGoal: goal));
        await _rememberGoal(goal);
        if (isClosed || generation != _loadGeneration) return;
        if (value.annualReadingGoal == null) {
          final saved = await _repository.updateAnnualReadingGoal(goal);
          if (isClosed || generation != _loadGeneration) return;
          if (saved case Success(:final value)) {
            emit(_profileState(value, fallbackAnnualReadingGoal: goal));
          }
        }
      case Error(:final failure):
        if (showingProfile) return;
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  bool _hasProfile(ProfileState value) {
    return value.email.isNotEmpty ||
        value.username.isNotEmpty ||
        value.firstName.isNotEmpty ||
        value.lastName.isNotEmpty;
  }

  Future<void> saveProfile({
    required String firstName,
    required String lastName,
    required String username,
    required String bio,
  }) async {
    if (state.isSaving || state.isUploadingPhoto) return;

    final trimmedFirstName = firstName.trim();
    final trimmedLastName = lastName.trim();
    final trimmedUsername = username.trim();
    final trimmedBio = bio.trim();
    final unchanged =
        trimmedFirstName == state.firstName &&
        trimmedLastName == state.lastName &&
        trimmedUsername == state.username &&
        trimmedBio == state.bio &&
        state.hasDisplayName;
    if (unchanged) return;

    emit(state.copyWith(status: ProfileStatus.saving, errorMessage: null));

    final result = await _repository.updateProfile(
      firstName: trimmedFirstName,
      lastName: trimmedLastName,
      username: trimmedUsername,
      bio: trimmedBio,
    );
    switch (result) {
      case Success(:final value):
        emit(_profileState(value, status: ProfileStatus.saved));
      case Error(:final failure):
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  void updateFirstName(String value) =>
      emit(state.copyWith(formFirstName: value, isFormDirty: true));

  void updateLastName(String value) =>
      emit(state.copyWith(formLastName: value, isFormDirty: true));

  void updateUsername(String value) =>
      emit(state.copyWith(formUsername: value, isFormDirty: true));

  void updateBio(String value) =>
      emit(state.copyWith(formBio: value, isFormDirty: true));

  void resetFormFromProfile() {
    emit(
      state.copyWith(
        formFirstName: state.firstName,
        formLastName: state.lastName,
        formUsername: state.username,
        formBio: state.bio,
        isFormDirty: false,
        formRevision: state.formRevision + 1,
      ),
    );
  }

  void beginAnnualGoalEdit() {
    final goal = state.annualReadingGoal;
    emit(
      state.copyWith(
        annualGoalDraft: goal,
        goalInput: '$goal',
        goalInputRevision: state.goalInputRevision + 1,
      ),
    );
  }

  void selectAnnualGoalDraft(int value) {
    final goal = value
        .clamp(
          ReadingGoalConstants.minimumAnnualBookGoal,
          ReadingGoalConstants.maximumAnnualBookGoal,
        )
        .toInt();
    emit(
      state.copyWith(
        annualGoalDraft: goal,
        goalInput: '$goal',
        goalInputRevision: state.goalInputRevision + 1,
      ),
    );
  }

  void updateAnnualGoalInput(String input) {
    final value = int.tryParse(input);
    final validValue =
        value != null &&
            value >= ReadingGoalConstants.minimumAnnualBookGoal &&
            value <= ReadingGoalConstants.maximumAnnualBookGoal
        ? value
        : null;
    emit(
      state.copyWith(
        annualGoalDraft: validValue ?? state.annualGoalDraft,
        goalInput: input,
      ),
    );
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
        await _rememberGoal(nextGoal);
        emit(
          _profileState(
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

    final previousPhotoBytes = state.photoBytes;
    emit(
      state.copyWith(
        status: ProfileStatus.uploadingPhoto,
        photoBytes: bytes,
        errorMessage: null,
      ),
    );

    final result = await _repository.updatePhoto(bytes);
    switch (result) {
      case Success(:final value):
        emit(_profileState(value, status: ProfileStatus.saved));
        return true;
      case Error(:final failure):
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            photoBytes: previousPhotoBytes,
            errorMessage: _photoMessage(failure),
          ),
        );
        return false;
    }
  }

  Future<void> pickAndUploadPhoto(ImageSource? source) async {
    if (source == null) return;
    try {
      final picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: AppSizes.profilePhotoMaxWidth,
        imageQuality: AppSizes.profilePhotoQuality,
      );
      if (isClosed) return;
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (isClosed) return;
      if (bytes.isEmpty) return;
      await uploadPhoto(bytes);
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: AppStrings.profilePhotoPickFailed,
        ),
      );
    }
  }

  Future<void> _rememberGoal(int goal) async {
    final userId = _userId;
    if (userId == null) return;
    await _preferences.setReadingGoalForUser(userId, goal);
  }

  ProfileState _profileState(
    UserProfile profile, {
    ProfileStatus status = ProfileStatus.ready,
    int? fallbackAnnualReadingGoal,
  }) {
    final next = ProfileState.fromProfile(
      profile,
      status: status,
      fallbackAnnualReadingGoal:
          fallbackAnnualReadingGoal ??
          ReadingGoalConstants.defaultAnnualBookGoal,
    );
    final goalInput = state.goalInput;
    final goalInputRevision = state.goalInputRevision;
    if (state.isFormDirty) {
      return next.copyWith(
        formFirstName: state.formFirstName,
        formLastName: state.formLastName,
        formUsername: state.formUsername,
        formBio: state.formBio,
        isFormDirty: true,
        formRevision: state.formRevision,
        goalInput: goalInput,
        goalInputRevision: goalInputRevision,
      );
    }
    final synced =
        status == ProfileStatus.ready || status == ProfileStatus.saved;
    return next.copyWith(
      formRevision: synced ? state.formRevision + 1 : state.formRevision,
      goalInput: goalInput,
      goalInputRevision: goalInputRevision,
    );
  }

  String _photoMessage(Failure failure) {
    if (failure is UnknownFailure) return AppStrings.profilePhotoUploadFailed;
    return FailureMessage.of(failure);
  }
}
