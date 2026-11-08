part of '../settings_presentation_imports.dart';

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
      await cubit.deleteAccount(password: password);
    } finally {
      passwordController.dispose();
    }
  }

  Future<void> _editAnnualReadingGoal(BuildContext context) async {
    final profileCubit = context.read<ProfileCubit>();
    profileCubit.beginAnnualGoalEdit();
    final goal = await ReadingGoalDialog.show(context, cubit: profileCubit);
    if (goal == null || !context.mounted) return;
    await profileCubit.saveAnnualReadingGoal(goal: goal);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsCubit, SettingsState>(
      listenWhen: (_, state) => state.isSignedOut,
      listener: (_, _) => onSignedOut(),
      child: BlocListener<SettingsCubit, SettingsState>(
        listenWhen: (_, state) => state.isFailure,
        listener: (context, state) => AppSnackBar.show(
          context,
          host: context.read<SettingsCubit>(),
          message: state.errorMessage ?? '',
          type: AppSnackBarType.error,
        ),
        child: CustomScaffold(
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              title: AppStrings.settingsTitle,
              centerTitle: true,
              showBackButton: true,
              showDivider: true,
            ),
          ),
          body: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, profileState) {
              return SingleChildScrollView(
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
                                icon: CupertinoIcons.pencil,
                                title: AppStrings.settingsEditProfile,
                                iconColor: AppColors.primary,
                                onTap: () =>
                                    context.push(AppRoutes.editProfile),
                              ),
                              CustomProfileCardItemModel(
                                icon: CupertinoIcons.book,
                                title: AppStrings.profileAnnualReadingGoalValue
                                    .replaceAll(
                                      '{count}',
                                      '${profileState.annualReadingGoal}',
                                    ),
                                iconColor: AppColors.primary,
                                onTap: () => _editAnnualReadingGoal(context),
                              ),
                            ],
                          ),
                        ),
                        CustomProfileCard(
                          model: CustomProfileCardModel(
                            items: [
                              CustomProfileCardItemModel(
                                icon: profileState.emailVerified
                                    ? CupertinoIcons.checkmark_seal
                                    : CupertinoIcons.exclamationmark_circle,
                                title: profileState.emailVerified
                                    ? AppStrings.profileEmailVerified
                                    : AppStrings.profileEmailNotVerified,
                                iconColor: AppColors.mustardGold,
                                showChevron: false,
                              ),
                              if (profileState.memberSince != null)
                                CustomProfileCardItemModel(
                                  icon: CupertinoIcons.calendar,
                                  title:
                                      '${AppStrings.profileMemberSince}: ${formatDate(profileState.memberSince!)}',
                                  iconColor: AppColors.mustardGold,
                                  showChevron: false,
                                ),
                            ],
                          ),
                        ),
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
                                onTap: () => context.push(AppRoutes.termsOfUse),
                              ),
                              CustomProfileCardItemModel(
                                icon: CupertinoIcons.lock_shield,
                                title: AppStrings.settingsPrivacyPolicy,
                                onTap: () =>
                                    context.push(AppRoutes.privacyPolicy),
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
                                iconColor: Theme.of(context).colorScheme.error,
                                showChevron: false,
                                onTap: () =>
                                    context.read<SettingsCubit>().signOut(),
                              ),
                              CustomProfileCardItemModel(
                                icon: CupertinoIcons.trash,
                                title: AppStrings.settingsDeleteAccount,
                                iconColor: Theme.of(context).colorScheme.error,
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
              );
            },
          ),
        ),
      ),
    );
  }
}
