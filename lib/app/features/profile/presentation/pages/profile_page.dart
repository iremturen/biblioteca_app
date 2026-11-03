import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/app/common/widgets/app_snack_bar.dart';
import 'package:biblioteca/app/common/widgets/reading_goal_dialog.dart';
import 'package:biblioteca/app/common/widgets/status_message.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_button_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_loading_model.dart';
import 'package:biblioteca/core/models/custom_profile_card_model.dart';
import 'package:biblioteca/core/widgets/custom_button.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/profile_cubit.dart';
import '../cubit/profile_form_cubit.dart';
import '../widgets/custom_profile_card.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_form.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback onSettings;

  const ProfilePage({super.key, required this.onSettings});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();

  Future<void> _save(BuildContext context) async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final profileCubit = context.read<ProfileCubit>();
    final formCubit = context.read<ProfileFormCubit>();
    final form = formCubit.state;
    final currentProfile = profileCubit.state;
    final unchanged =
        form.firstName.trim() == currentProfile.firstName &&
        form.lastName.trim() == currentProfile.lastName &&
        form.username.trim() == currentProfile.username &&
        currentProfile.hasDisplayName;
    await profileCubit.saveProfile(
      firstName: form.firstName,
      lastName: form.lastName,
      username: form.username,
    );
    if (!mounted) return;
    if (profileCubit.state.status == ProfileStatus.failure &&
        profileCubit.state.email.isEmpty) {
      AppSnackBar.show(
        context,
        host: context.read<ProfileCubit>(),
        message: profileCubit.state.errorMessage ?? AppStrings.authErrorUnknown,
        type: AppSnackBarType.error,
      );
    }
    if (unchanged || profileCubit.state.status == ProfileStatus.saved) {
      formCubit.resetFromProfile(profileCubit.state);
    }
  }

  Future<void> _editAnnualReadingGoal() async {
    final cubit = context.read<ProfileCubit>();
    final goal = await ReadingGoalDialog.show(
      context,
      goal: cubit.state.annualReadingGoal,
    );
    if (goal == null || !mounted) return;
    await cubit.saveAnnualReadingGoal(goal: goal);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocProvider<ProfileFormCubit>(
      create: (_) => ProfileFormCubit(context.read<ProfileCubit>().state),
      child: BlocListener<ProfileCubit, ProfileState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.firstName != current.firstName ||
            previous.lastName != current.lastName ||
            previous.username != current.username ||
            previous.email != current.email,
        listener: (context, state) {
          if (state.status == ProfileStatus.ready ||
              state.status == ProfileStatus.saved) {
            context.read<ProfileFormCubit>().syncFromProfile(state);
          }
          if (state.status == ProfileStatus.saved) {
            AppSnackBar.show(
              context,
              host: context.read<ProfileCubit>(),
              message: AppStrings.profileUpdated,
              type: AppSnackBarType.success,
            );
            return;
          }
          if (state.status == ProfileStatus.goalSaved) {
            AppSnackBar.show(
              context,
              host: context.read<ProfileCubit>(),
              message: AppStrings.profileReadingGoalUpdated,
              type: AppSnackBarType.success,
            );
            return;
          }
          if (state.status == ProfileStatus.failure && state.email.isNotEmpty) {
            AppSnackBar.show(
              context,
              host: context.read<ProfileCubit>(),
              message: state.errorMessage ?? '',
              type: AppSnackBarType.error,
            );
          }
        },
        child: CustomScaffold(
          constrainBody: true,
          appBar: CustomAppBar(
            model: CustomAppBarModel(
              title: AppStrings.profileTitle,
              centerTitle: true,
              showDivider: true,
              actions: [
                CustomIcon(
                  model: CustomIconModel(
                    icon: CupertinoIcons.settings,
                    size: AppFontSize.extraLarge.value,
                    color: colorScheme.onSurface,
                    tooltip: AppStrings.settingsTitle,
                    onPressed: () {
                      AppSnackBar.dismiss();
                      widget.onSettings();
                    },
                  ),
                ),
              ],
            ),
          ),
          body: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state.status == ProfileStatus.loading &&
                  state.email.isEmpty) {
                return Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(size: AppLoadingSize.large.value),
                  ),
                );
              }
              if (state.status == ProfileStatus.failure &&
                  state.email.isEmpty) {
                final retryLoad = context.read<ProfileCubit>().load;
                return StatusMessage(
                  message: state.errorMessage ?? AppStrings.authErrorUnknown,
                  onRetry: retryLoad,
                  action: CustomButton(
                    model: CustomButtonModel(
                      text: AppStrings.profileRetry,
                      onPressed: retryLoad,
                      backgroundColor: AppColors.terracotta,
                      foregroundColor: AppColors.white,
                      height: AppSizes.buttonHeight,
                    ),
                  ),
                );
              }

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.medium.value,
                  AppSpacing.medium.value,
                  AppSpacing.medium.value,
                  AppSizes.navBarContentClearance +
                      AppSizes.navBarHeight +
                      MediaQuery.viewPaddingOf(context).bottom,
                ),
                child: Column(
                  spacing: AppSpacing.large.value,
                  children: [
                    ProfileAvatar(
                      photoBytes: state.photoBytes,
                      isUploading: state.isUploadingPhoto,
                      isSaving: state.isSaving,
                    ),
                    BlocBuilder<ProfileFormCubit, ProfileFormState>(
                      builder: (context, formState) => ProfileForm(
                        key: ValueKey(formState.revision),
                        formKey: _formKey,
                        firstName: formState.firstName,
                        lastName: formState.lastName,
                        username: formState.username,
                        email: formState.email,
                        revision: formState.revision,
                        onFirstNameChanged: context
                            .read<ProfileFormCubit>()
                            .updateFirstName,
                        onLastNameChanged: context
                            .read<ProfileFormCubit>()
                            .updateLastName,
                        onUsernameChanged: context
                            .read<ProfileFormCubit>()
                            .updateUsername,
                        onSave: () => _save(context),
                        isSaving: state.isSaving,
                        isUploadingPhoto: state.isUploadingPhoto,
                      ),
                    ),
                    CustomProfileCard(
                      model: CustomProfileCardModel(
                        title: AppStrings.profileAnnualReadingGoal,
                        items: [
                          CustomProfileCardItemModel(
                            icon: CupertinoIcons.book,
                            title: AppStrings.profileAnnualReadingGoalValue
                                .replaceAll(
                                  '{count}',
                                  '${state.annualReadingGoal}',
                                ),
                            onTap: _editAnnualReadingGoal,
                          ),
                        ],
                      ),
                    ),
                    CustomProfileCard(
                      model: CustomProfileCardModel(
                        items: [
                          CustomProfileCardItemModel(
                            icon: state.emailVerified
                                ? CupertinoIcons.checkmark_seal
                                : CupertinoIcons.exclamationmark_circle,
                            title: state.emailVerified
                                ? AppStrings.profileEmailVerified
                                : AppStrings.profileEmailNotVerified,
                            showChevron: false,
                          ),
                          if (state.memberSince != null)
                            CustomProfileCardItemModel(
                              icon: CupertinoIcons.calendar,
                              title:
                                  '${AppStrings.profileMemberSince}: ${_formatDate(state.memberSince!)}',
                              showChevron: false,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }
}
