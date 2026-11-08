part of '../../profile_presentation_imports.dart';

class ProfileLibraryTab extends StatelessWidget {
  const ProfileLibraryTab({
    super.key,
    required this.view,
    required this.shelves,
  });

  final ProfileLibraryView view;
  final List<ProfileLibraryShelfPresentation> shelves;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: const PageStorageKey('profile-library'),
      slivers: [
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        SliverPadding(
          padding: EdgeInsets.only(
            top: AppSpacing.medium.value,
            bottom:
                AppSizes.navBarContentClearance +
                MediaQuery.viewPaddingOf(context).bottom,
          ),
          sliver: SliverToBoxAdapter(
            child: ProfileLibrarySection(view: view, shelves: shelves),
          ),
        ),
      ],
    );
  }
}
