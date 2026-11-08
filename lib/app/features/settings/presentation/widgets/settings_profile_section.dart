part of '../settings_presentation_imports.dart';

class SettingsProfileSection extends StatelessWidget {
  const SettingsProfileSection({
    super.key,
    required this.annualGoal,
    required this.onEditProfile,
    required this.onEditReadingGoal,
  });

  final int annualGoal;
  final VoidCallback onEditProfile;
  final VoidCallback onEditReadingGoal;

  @override
  Widget build(BuildContext context) => SettingsActionCard(
    model: SettingsActionCardModel(
      items: [
        SettingsActionItemModel(
          icon: CupertinoIcons.pencil,
          title: AppStrings.settingsEditProfile,
          iconColor: AppColors.primary,
          onTap: onEditProfile,
        ),
        SettingsActionItemModel(
          icon: CupertinoIcons.book,
          title: AppStrings.profileAnnualReadingGoalValue.replaceAll(
            '{count}',
            '$annualGoal',
          ),
          iconColor: AppColors.primary,
          onTap: onEditReadingGoal,
        ),
      ],
    ),
  );
}
