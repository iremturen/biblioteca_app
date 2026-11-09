part of '../profile_presentation_imports.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.onSettings});

  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return DefaultTabController(
      length: 2,
      child: CustomScaffold(
        constrainBody: true,
        appBar: CustomAppBar(
          model: CustomAppBarModel(
            title: const CustomAppBarTitle(text: AppStrings.profileTitle),

            centerTitle: true,

            bottom: const CustomAppBarDivider(),

            actions: [
              Padding(
                padding: EdgeInsets.only(right: AppSpacing.medium.value),
                child: CustomIcon(
                  model: CustomIconModel(
                    icon: CupertinoIcons.settings,
                    size: AppFontSize.extraLarge.value,
                    color: colorScheme.onSurface,
                    tooltip: AppStrings.settingsTitle,
                    onPressed: onSettings,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, profile) =>
              BlocBuilder<LibraryCubit, LibraryState>(
                builder: (context, library) =>
                    ProfilePageContent(profile: profile, library: library),
              ),
        ),
      ),
    );
  }
}
