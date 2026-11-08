part of '../profile_presentation_imports.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  Future<void> _save(BuildContext context) async {
    FocusScope.of(context).unfocus();
    await context.read<ProfileCubit>().saveProfileForm();
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<ProfileCubit, ProfileState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.firstName != current.firstName ||
            previous.lastName != current.lastName ||
            previous.username != current.username ||
            previous.bio != current.bio ||
            previous.email != current.email,
        listener: _showStatus,
        child: CustomScaffold(
          constrainBody: true,
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              title: CustomAppBarTitle(text: AppStrings.settingsEditProfile),

              centerTitle: true,

              leading: CustomAppBarBackButton(),

              bottom: CustomAppBarDivider(),
            ),
          ),
          body: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) => ProfileEditContent(
              onRetry: context.read<ProfileCubit>().load,
              onSave: () => _save(context),
            ),
          ),
        ),
      );

  void _showStatus(BuildContext context, ProfileState state) {
    final cubit = context.read<ProfileCubit>();
    final notice = cubit.editNoticeView(state);
    final actions = <ProfileEditNoticeView, VoidCallback>{
      ProfileEditNoticeView.hidden: () {},
      ProfileEditNoticeView.success: () =>
          AppSnackBar.show(context, message: AppStrings.profileUpdated),
      ProfileEditNoticeView.failure: () => AppSnackBar.show(
        context,
        message: state.errorMessage ?? AppStrings.authErrorUnknown,
      ),
    };
    actions[notice]!();
  }
}
