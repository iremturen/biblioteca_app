part of '../profile_presentation_imports.dart';

class ProfileHeaderModel {
  const ProfileHeaderModel({
    required this.state,
    required this.reviewCount,
    required this.bookCount,
    required this.goalCount,
    required this.finishedThisYear,
    required this.year,
    required this.bioView,
    required this.avatarImageView,
    required this.avatarDecorationView,
    required this.avatarTapView,
    required this.goalProgressView,
    this.goalView = ProfileHeaderGoalView.visible,
  });

  final ProfileState state;
  final int reviewCount;
  final int bookCount;
  final int goalCount;
  final int finishedThisYear;
  final int year;
  final ProfileHeaderBioView bioView;
  final ProfileAvatarImageView avatarImageView;
  final ProfileAvatarDecorationView avatarDecorationView;
  final ProfileAvatarTapView avatarTapView;
  final ProfileGoalProgressView goalProgressView;
  final ProfileHeaderGoalView goalView;
}
