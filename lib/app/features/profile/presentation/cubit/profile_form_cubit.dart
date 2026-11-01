import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_state.dart';

/// Profil ekranında gösterilecek verileri ve durumları taşır.
class ProfileFormState {
  const ProfileFormState({
    this.firstName = '',
    this.lastName = '',
    this.username = '',
    this.email = '',
    this.isDirty = false,
    this.revision = 0,
  });

  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final bool isDirty;
  final int revision;

  ProfileFormState copyWith({
    String? firstName,
    String? lastName,
    String? username,
    String? email,
    bool? isDirty,
    int? revision,
  }) => ProfileFormState(
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    username: username ?? this.username,
    email: email ?? this.email,
    isDirty: isDirty ?? this.isDirty,
    revision: revision ?? this.revision,
  );
}

/// Profil ekranının işlemlerini ve state geçişlerini yönetir.
class ProfileFormCubit extends Cubit<ProfileFormState> {
  ProfileFormCubit(ProfileState profile)
    : super(
        ProfileFormState(
          firstName: profile.firstName,
          lastName: profile.lastName,
          username: profile.username,
          email: profile.email,
        ),
      );

  void updateFirstName(String value) =>
      emit(state.copyWith(firstName: value, isDirty: true));

  void updateLastName(String value) =>
      emit(state.copyWith(lastName: value, isDirty: true));

  void updateUsername(String value) =>
      emit(state.copyWith(username: value, isDirty: true));

  void syncFromProfile(ProfileState profile) {
    if (state.isDirty) return;
    emit(
      state.copyWith(
        firstName: profile.firstName,
        lastName: profile.lastName,
        username: profile.username,
        email: profile.email,
        revision: state.revision + 1,
      ),
    );
  }

  void resetFromProfile(ProfileState profile) {
    emit(
      ProfileFormState(
        firstName: profile.firstName,
        lastName: profile.lastName,
        username: profile.username,
        email: profile.email,
        revision: state.revision + 1,
      ),
    );
  }
}
