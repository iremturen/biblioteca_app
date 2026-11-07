import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/app_snack_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_button_model.dart';
import 'package:biblioteca/core/models/custom_loading_model.dart';
import 'package:biblioteca/core/widgets/custom_button.dart';
import 'package:biblioteca/core/widgets/custom_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/profile_cubit.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_form.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  Future<void> _save(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final cubit = context.read<ProfileCubit>();
    if (!cubit.formKey.currentState!.validate()) return;
    final form = cubit.state;
    final unchanged =
        form.formFirstName.trim() == form.firstName &&
        form.formLastName.trim() == form.lastName &&
        form.formUsername.trim() == form.username &&
        form.formBio.trim() == form.bio &&
        form.hasDisplayName;
    await cubit.saveProfile(
      firstName: form.formFirstName,
      lastName: form.formLastName,
      username: form.formUsername,
      bio: form.formBio,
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

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.firstName != current.firstName ||
          previous.lastName != current.lastName ||
          previous.username != current.username ||
          previous.bio != current.bio ||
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
        appBar: const CustomAppBar(
          model: CustomAppBarModel(
            title: AppStrings.settingsEditProfile,
            centerTitle: true,
            showBackButton: true,
            showDivider: true,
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
              return CustomButton(
                model: CustomButtonModel(
                  text: AppStrings.profileRetry,
                  onPressed: context.read<ProfileCubit>().load,
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: AppColors.white,
                  height: AppSizes.buttonHeight,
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
                    bio: state.formBio,
                    email: state.email,
                    revision: state.formRevision,
                    onFirstNameChanged: cubit.updateFirstName,
                    onLastNameChanged: cubit.updateLastName,
                    onUsernameChanged: cubit.updateUsername,
                    onBioChanged: cubit.updateBio,
                    onSave: () => _save(context),
                    isSaving: state.isSaving,
                    isUploadingPhoto: state.isUploadingPhoto,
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
