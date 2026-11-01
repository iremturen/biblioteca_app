import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_text_field_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:biblioteca/core/widgets/custom_text_field.dart';
import 'package:biblioteca/core/models/custom_profile_card_model.dart';
import 'package:biblioteca/core/utils/device_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../profile/presentation/widgets/custom_profile_card.dart';
import '../cubit/settings_cubit.dart';

class SettingsPage extends StatelessWidget {
  final VoidCallback onSignedOut;

  const SettingsPage({super.key, required this.onSignedOut});

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<SettingsCubit>();
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const CustomText(
          model: CustomTextModel(text: AppStrings.settingsDeleteAccountTitle),
        ),
        content: const CustomText(
          model: CustomTextModel(text: AppStrings.settingsDeleteAccountMessage),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const CustomText(
              model: CustomTextModel(text: AppStrings.settingsCancel),
            ),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const CustomText(
              model: CustomTextModel(
                text: AppStrings.settingsDeleteAccountConfirm,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final passwordController = TextEditingController();
    try {
      final password = await showCupertinoDialog<String>(
        context: context,
        builder: (dialogContext) => CupertinoAlertDialog(
          title: const CustomText(
            model: CustomTextModel(
              text: AppStrings.settingsDeletePasswordTitle,
            ),
          ),
          content: Padding(
            padding: EdgeInsets.only(top: AppSpacing.small.value),
            child: CustomTextField(
              model: CustomTextFieldModel(
                controller: passwordController,
                obscureText: true,
                hint: AppStrings.settingsDeletePasswordHint,
                textInputAction: TextInputAction.done,
                fillColor: AppColors.white,
              ),
            ),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const CustomText(
                model: CustomTextModel(text: AppStrings.settingsCancel),
              ),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () =>
                  Navigator.of(dialogContext).pop(passwordController.text),
              child: const CustomText(
                model: CustomTextModel(
                  text: AppStrings.settingsDeleteAccountConfirm,
                ),
              ),
            ),
          ],
        ),
      );
      if (!context.mounted || password == null) return;
      if (password.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: CustomText(
              model: CustomTextModel(
                text: AppStrings.settingsDeletePasswordRequired,
              ),
            ),
          ),
        );
        return;
      }
      await cubit.deleteAccount(password: password);
    } finally {
      passwordController.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<SettingsCubit, SettingsState>(
      listener: (context, state) {
        if (state.status == SettingsStatus.signedOut) {
          onSignedOut();
        } else if (state.status == SettingsStatus.failure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: CustomText(
                  model: CustomTextModel(text: state.errorMessage ?? ''),
                ),
              ),
            );
        }
      },
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(
            title: AppStrings.settingsTitle,
            centerTitle: true,
            showBackButton: true,
            showDivider: true,
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.medium.value),
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: DeviceSize.contentWidth(context),
              child: Column(
                spacing: AppSpacing.large.value,
                children: [
                  CustomProfileCard(
                    model: CustomProfileCardModel(
                      items: [
                        CustomProfileCardItemModel(
                          icon: CupertinoIcons.question_circle,
                          title: AppStrings.settingsHelpCenter,
                          onTap: () {},
                        ),
                        CustomProfileCardItemModel(
                          icon: CupertinoIcons.doc_text,
                          title: AppStrings.settingsTerms,
                          onTap: () {},
                        ),
                        CustomProfileCardItemModel(
                          icon: CupertinoIcons.mail,
                          title: AppStrings.settingsContact,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  CustomProfileCard(
                    model: CustomProfileCardModel(
                      items: [
                        CustomProfileCardItemModel(
                          icon: CupertinoIcons.square_arrow_right,
                          title: AppStrings.settingsSignOut,
                          iconColor: colorScheme.error,
                          showChevron: false,
                          onTap: () => context.read<SettingsCubit>().signOut(),
                        ),
                        CustomProfileCardItemModel(
                          icon: CupertinoIcons.trash,
                          title: AppStrings.settingsDeleteAccount,
                          iconColor: colorScheme.error,
                          showChevron: false,
                          onTap: () => _confirmDelete(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
