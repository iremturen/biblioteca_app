part of '../settings_presentation_imports.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.onSignedOut});

  final VoidCallback onSignedOut;

  @override
  Widget build(BuildContext context) =>
      BlocListener<SettingsCubit, SettingsState>(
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
                final cubit = context.read<SettingsCubit>();
                return SettingsPageContent(
                  model: SettingsPageModel(
                    profileState: profileState,
                    accountInfo: cubit.accountInfoFor(profileState),
                    onEditProfile: () => context.push(AppRoutes.editProfile),
                    onEditReadingGoal: () =>
                        SettingsPageActions.editAnnualReadingGoal(context),
                    onHelpCenter: () => context.push(AppRoutes.helpCenter),
                    onTerms: () => context.push(AppRoutes.termsOfUse),
                    onPrivacyPolicy: () =>
                        context.push(AppRoutes.privacyPolicy),
                    onContact: () => context.push(AppRoutes.contact),
                    onSignOut: () => context.read<SettingsCubit>().signOut(),
                    onDeleteAccount: () =>
                        SettingsPageActions.confirmDeleteAccount(context),
                  ),
                );
              },
            ),
          ),
        ),
      );
}
