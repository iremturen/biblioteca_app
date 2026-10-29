import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

enum ProfileStatus {
  initial,
  loading,
  ready,
  saving,
  uploadingPhoto,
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
    this.errorMessage,
  });

  factory ProfileState.fromProfile(
    UserProfile? profile, {
    ProfileStatus status = ProfileStatus.ready,
    String? errorMessage,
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
  final String? errorMessage;

  bool get isSaving => status == ProfileStatus.saving;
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
    errorMessage,
    Object.hashAll(photoBytes ?? const <int>[]),
  );
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(ProfileRepository repository)
    : _repository = repository,
      super(const ProfileState(status: ProfileStatus.loading)) {
    load();
  }

  final ProfileRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearError: true));

    final result = await _repository.loadProfile();
    switch (result) {
      case Success(:final value):
        emit(ProfileState.fromProfile(value));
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
