part of '../settings_presentation_imports.dart';

class SettingsAccountInfoSection extends StatelessWidget {
  const SettingsAccountInfoSection({super.key, required this.model});

  final SettingsAccountInfoModel model;

  @override
  Widget build(BuildContext context) => SettingsActionCard(
    model: SettingsActionCardModel(
      items: [
        ...<SettingsEmailVerificationView, List<SettingsActionItemModel>>{
          SettingsEmailVerificationView.verified: [
            const SettingsActionItemModel(
              icon: CupertinoIcons.checkmark_seal,
              title: AppStrings.profileEmailVerified,
              iconColor: AppColors.mustardGold,
              showChevron: false,
            ),
          ],
          SettingsEmailVerificationView.unverified: [
            const SettingsActionItemModel(
              icon: CupertinoIcons.exclamationmark_circle,
              title: AppStrings.profileEmailNotVerified,
              iconColor: AppColors.mustardGold,
              showChevron: false,
            ),
          ],
        }[model.emailVerificationView]!,
        ...<SettingsOptionalInfoView, List<SettingsActionItemModel>>{
          SettingsOptionalInfoView.hidden: const [],
          SettingsOptionalInfoView.visible: [
            SettingsActionItemModel(
              icon: CupertinoIcons.calendar,
              title:
                  '${AppStrings.profileMemberSince}: ${model.memberSinceLabel}',
              iconColor: AppColors.mustardGold,
              showChevron: false,
            ),
          ],
        }[model.memberSinceView]!,
      ],
    ),
  );
}
