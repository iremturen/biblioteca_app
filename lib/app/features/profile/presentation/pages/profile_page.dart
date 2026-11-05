import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/utils/format_date.dart';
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
import '../widgets/custom_profile_card.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_form.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback onSettings;

  const ProfilePage({super.key, required this.onSettings});

  Future<void> _save(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final cubit = context.read<ProfileCubit>();
    if (!cubit.formKey.currentState!.validate()) return;
    final form = cubit.state;
    final unchanged =
        form.formFirstName.trim() == form.firstName &&
        form.formLastName.trim() == form.lastName &&
        form.formUsername.trim() == form.username &&
        form.hasDisplayName;
    await cubit.saveProfile(
      firstName: form.formFirstName,
      lastName: form.formLastName,
      username: form.formUsername,
    );
    if (!context.mounted) return;
    if (cubit.state.status == ProfileStatus.failure &&
        cubit.state.email.isEmpty) {
      AppSnackBar.show(
        context,
        host: cubit,
        message: cubit.state.errorMessage ?? AppStrings.authErrorUnknown,
        type: AppSnackBarType.error,
      );
    }
    if (unchanged || cubit.state.status == ProfileStatus.saved) {
      cubit.resetFormFromProfile();
    }
  }

  Future<void> _editAnnualReadingGoal(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    cubit.beginAnnualGoalEdit();
    final goal = await ReadingGoalDialog.show(context, cubit: cubit);
    if (goal == null || !context.mounted) return;
    await cubit.saveAnnualReadingGoal(goal: goal);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.firstName != current.firstName ||
          previous.lastName != current.lastName ||
          previous.username != current.username ||
          previous.email != current.email,
      listener: (context, state) {
        final cubit = context.read<ProfileCubit>();
        if (state.status == ProfileStatus.saved) {
          AppSnackBar.show(
            context,
            host: cubit,
            message: AppStrings.profileUpdated,
            type: AppSnackBarType.success,
          );
          return;
        }
        if (state.status == ProfileStatus.goalSaved) {
          AppSnackBar.show(
            context,
            host: cubit,
            message: AppStrings.profileReadingGoalUpdated,
            type: AppSnackBarType.success,
          );
          return;
        }
        if (state.status == ProfileStatus.failure && state.email.isNotEmpty) {
          AppSnackBar.show(
            context,
            host: cubit,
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
                    onSettings();
                  },
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state.status == ProfileStatus.loading && state.email.isEmpty) {
              return Center(
                child: CustomLoading(
                  model: CustomLoadingModel(size: AppLoadingSize.large.value),
                ),
              );
            }
            if (state.status == ProfileStatus.failure && state.email.isEmpty) {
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

            final cubit = context.read<ProfileCubit>();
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
                  ProfileForm(
                    key: ValueKey(state.formRevision),
                    formKey: cubit.formKey,
                    firstName: state.formFirstName,
                    lastName: state.formLastName,
                    username: state.formUsername,
                    email: state.email,
                    revision: state.formRevision,
                    onFirstNameChanged: cubit.updateFirstName,
                    onLastNameChanged: cubit.updateLastName,
                    onUsernameChanged: cubit.updateUsername,
                    onSave: () => _save(context),
                    isSaving: state.isSaving,
                    isUploadingPhoto: state.isUploadingPhoto,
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
                          onTap: () => _editAnnualReadingGoal(context),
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
                                '${AppStrings.profileMemberSince}: ${formatDate(state.memberSince!)}',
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
    );
  }
}
