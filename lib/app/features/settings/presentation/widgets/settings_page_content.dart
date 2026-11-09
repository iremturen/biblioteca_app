part of '../settings_presentation_imports.dart';

class SettingsPageContent extends StatelessWidget {
  const SettingsPageContent({super.key, required this.model});

  final SettingsPageModel model;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: EdgeInsets.all(AppSpacing.medium.value),
    child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: DeviceSize.contentWidth(context)),
        child: Column(
          spacing: AppSpacing.large.value,
          children: [
            SettingsProfileSection(
              annualGoal: model.profileState.annualReadingGoal,
              onEditProfile: model.onEditProfile,
              onEditReadingGoal: model.onEditReadingGoal,
            ),
            SettingsAccountInfoSection(model: model.accountInfo),
            SettingsSupportSection(
              onHelpCenter: model.onHelpCenter,
              onTerms: model.onTerms,
              onPrivacyPolicy: model.onPrivacyPolicy,
              onContact: model.onContact,
            ),
            SettingsAccountActionsSection(
              onSignOut: model.onSignOut,
              onDeleteAccount: model.onDeleteAccount,
              destructiveColor: Theme.of(context).colorScheme.error,
            ),
          ],
        ),
      ),
    ),
  );
}
