part of '../settings_presentation_imports.dart';

class SettingsSupportSection extends StatelessWidget {
  const SettingsSupportSection({
    super.key,
    required this.onHelpCenter,
    required this.onTerms,
    required this.onPrivacyPolicy,
    required this.onContact,
  });

  final VoidCallback onHelpCenter;
  final VoidCallback onTerms;
  final VoidCallback onPrivacyPolicy;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) => SettingsActionCard(
    model: SettingsActionCardModel(
      items: [
        SettingsActionItemModel(
          icon: CupertinoIcons.question_circle,
          title: AppStrings.settingsHelpCenter,
          onTap: onHelpCenter,
        ),
        SettingsActionItemModel(
          icon: CupertinoIcons.doc_text,
          title: AppStrings.settingsTerms,
          onTap: onTerms,
        ),
        SettingsActionItemModel(
          icon: CupertinoIcons.lock_shield,
          title: AppStrings.settingsPrivacyPolicy,
          onTap: onPrivacyPolicy,
        ),
        SettingsActionItemModel(
          icon: CupertinoIcons.mail,
          title: AppStrings.settingsContact,
          onTap: onContact,
        ),
      ],
    ),
  );
}
