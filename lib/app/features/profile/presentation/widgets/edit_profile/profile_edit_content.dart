part of '../../profile_presentation_imports.dart';

class ProfileEditContent extends StatelessWidget {
  const ProfileEditContent({
    super.key,
    required this.onRetry,
    required this.onSave,
  });

  final VoidCallback onRetry;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final content = <ProfileEditContentView, Widget Function()>{
      ProfileEditContentView.loading: () => Center(
        child: CustomLoading(
          model: CustomLoadingModel(size: AppLoadingSize.large.value),
        ),
      ),
      ProfileEditContentView.failure: () => CustomButton(
        model: CustomButtonModel(
          text: AppStrings.profileRetry,
          onPressed: onRetry,
          backgroundColor: AppColors.terracotta,
          foregroundColor: AppColors.white,
          height: AppSizes.buttonHeight,
        ),
      ),
      ProfileEditContentView.form: () => _form(context),
    };
    return content[cubit.editContentView]!();
  }

  Widget _form(BuildContext context) {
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
            photoBytes: cubit.state.photoBytes,
            imageView: cubit.avatarImageView(cubit.state.photoBytes),
            decorationView: cubit.avatarDecorationView(
              isUploading: cubit.state.isUploadingPhoto,
              editable: true,
            ),
            tapView: cubit.avatarTapView(editable: true),
          ),
          ProfileForm(
            key: ValueKey(cubit.state.formRevision),
            model: ProfileFormModel(
              formKey: cubit.formKey,
              firstName: cubit.state.formFirstName,
              lastName: cubit.state.formLastName,
              username: cubit.state.formUsername,
              bio: cubit.state.formBio,
              email: cubit.state.email,
              revision: cubit.state.formRevision,
              onFirstNameChanged: cubit.updateFirstName,
              onLastNameChanged: cubit.updateLastName,
              onUsernameChanged: cubit.updateUsername,
              onBioChanged: cubit.updateBio,
              onSave: cubit.profileFormSaveAction(onSave),
              isSaving: cubit.state.isSaving,
            ),
          ),
        ],
      ),
    );
  }
}
