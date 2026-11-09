part of '../settings_presentation_imports.dart';

class SettingsPageModel {
  const SettingsPageModel({
    required this.profileState,
    required this.accountInfo,
    required this.onEditProfile,
    required this.onEditReadingGoal,
    required this.onHelpCenter,
    required this.onTerms,
    required this.onPrivacyPolicy,
    required this.onContact,
    required this.onSignOut,
    required this.onDeleteAccount,
  });

  final ProfileState profileState;
  final SettingsAccountInfoModel accountInfo;
  final VoidCallback onEditProfile;
  final VoidCallback onEditReadingGoal;
  final VoidCallback onHelpCenter;
  final VoidCallback onTerms;
  final VoidCallback onPrivacyPolicy;
  final VoidCallback onContact;
  final VoidCallback onSignOut;
  final VoidCallback onDeleteAccount;
}
