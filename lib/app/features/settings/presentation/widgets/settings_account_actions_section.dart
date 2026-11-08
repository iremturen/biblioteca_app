part of '../settings_presentation_imports.dart';

class SettingsAccountActionsSection extends StatelessWidget {
  const SettingsAccountActionsSection({
    super.key,
    required this.onSignOut,
    required this.onDeleteAccount,
    required this.destructiveColor,
  });

  final VoidCallback onSignOut;
  final VoidCallback onDeleteAccount;
  final Color destructiveColor;

  @override
  Widget build(BuildContext context) => SettingsActionCard(
    model: SettingsActionCardModel(
      items: [
        SettingsActionItemModel(
          icon: CupertinoIcons.square_arrow_right,
          title: AppStrings.settingsSignOut,
          iconColor: destructiveColor,
          showChevron: false,
          onTap: onSignOut,
        ),
        SettingsActionItemModel(
          icon: CupertinoIcons.trash,
          title: AppStrings.settingsDeleteAccount,
          iconColor: destructiveColor,
          showChevron: false,
          onTap: onDeleteAccount,
        ),
      ],
    ),
  );
}
