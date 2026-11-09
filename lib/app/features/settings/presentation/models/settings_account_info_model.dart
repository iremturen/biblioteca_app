part of '../settings_presentation_imports.dart';

class SettingsAccountInfoModel {
  const SettingsAccountInfoModel({
    required this.emailVerificationView,
    required this.memberSinceView,
    required this.memberSinceLabel,
  });

  final SettingsEmailVerificationView emailVerificationView;
  final SettingsOptionalInfoView memberSinceView;
  final String? memberSinceLabel;
}
