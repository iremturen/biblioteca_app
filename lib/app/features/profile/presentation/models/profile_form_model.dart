part of '../profile_presentation_imports.dart';

class ProfileFormModel {
  const ProfileFormModel({
    required this.formKey,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.bio,
    required this.email,
    required this.revision,
    required this.onFirstNameChanged,
    required this.onLastNameChanged,
    required this.onUsernameChanged,
    required this.onBioChanged,
    required this.onSave,
    required this.isSaving,
  });

  final GlobalKey<FormState> formKey;
  final String firstName;
  final String lastName;
  final String username;
  final String bio;
  final String email;
  final int revision;
  final ValueChanged<String> onFirstNameChanged;
  final ValueChanged<String> onLastNameChanged;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onBioChanged;
  final VoidCallback? onSave;
  final bool isSaving;

  ProfileFormIdentityModel get identity => ProfileFormIdentityModel(
    firstName: firstName,
    lastName: lastName,
    username: username,
    revision: revision,
    onFirstNameChanged: onFirstNameChanged,
    onLastNameChanged: onLastNameChanged,
    onUsernameChanged: onUsernameChanged,
  );

  ProfileFormDetailsModel get details => ProfileFormDetailsModel(
    bio: bio,
    email: email,
    revision: revision,
    onBioChanged: onBioChanged,
  );
}

class ProfileFormIdentityModel {
  const ProfileFormIdentityModel({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.revision,
    required this.onFirstNameChanged,
    required this.onLastNameChanged,
    required this.onUsernameChanged,
  });

  final String firstName;
  final String lastName;
  final String username;
  final int revision;
  final ValueChanged<String> onFirstNameChanged;
  final ValueChanged<String> onLastNameChanged;
  final ValueChanged<String> onUsernameChanged;
}

class ProfileFormDetailsModel {
  const ProfileFormDetailsModel({
    required this.bio,
    required this.email,
    required this.revision,
    required this.onBioChanged,
  });

  final String bio;
  final String email;
  final int revision;
  final ValueChanged<String> onBioChanged;
}
