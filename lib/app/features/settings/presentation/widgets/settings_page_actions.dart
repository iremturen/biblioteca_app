part of '../settings_presentation_imports.dart';

abstract final class SettingsPageActions {
  static Future<void> editAnnualReadingGoal(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    cubit.beginAnnualGoalEdit();
    final goal = await ReadingGoalDialog.show(context, cubit: cubit);
    if (!context.mounted) return;
    final settingsCubit = context.read<SettingsCubit>();
    final resultHandlers = <SettingsDialogResultView, Future<void> Function()>{
      SettingsDialogResultView.dismissed: () async {},
      SettingsDialogResultView.confirmed: () async {
        await cubit.saveAnnualReadingGoal(goal: goal!);
      },
    };
    await resultHandlers[settingsCubit.dialogResultView(goal != null)]!();
  }

  static Future<void> confirmDeleteAccount(BuildContext context) async {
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
    if (!context.mounted) return;
    final resultHandlers = <SettingsDialogResultView, Future<void> Function()>{
      SettingsDialogResultView.dismissed: () async {},
      SettingsDialogResultView.confirmed: () =>
          _requestDeletePassword(context, cubit),
    };
    await resultHandlers[cubit.dialogResultView(confirmed)]!();
  }

  static Future<void> _requestDeletePassword(
    BuildContext context,
    SettingsCubit cubit,
  ) async {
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
      if (!context.mounted) return;
      final passwordResultHandlers =
          <SettingsDialogResultView, Future<void> Function()>{
            SettingsDialogResultView.dismissed: () async {},
            SettingsDialogResultView.confirmed: () async {
              await cubit.deleteAccount(password: password!);
            },
          };
      await passwordResultHandlers[cubit.dialogResultView(password != null)]!();
    } finally {
      passwordController.dispose();
    }
  }
}
