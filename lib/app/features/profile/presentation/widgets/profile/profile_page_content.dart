part of '../../profile_presentation_imports.dart';

class ProfilePageContent extends StatelessWidget {
  const ProfilePageContent({
    super.key,
    required this.profile,
    required this.library,
  });

  final ProfileState profile;
  final LibraryState library;

  @override
  Widget build(BuildContext context) {
    final profileCubit = context.read<ProfileCubit>();
    final libraryCubit = context.read<LibraryCubit>();
    final year = DateTime.now().year;
    final finishedThisYear = library.finishedBooksInYear(year);
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverOverlapAbsorber(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
          sliver: SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.large.value),
                  child: ProfileHeader(
                    model: ProfileHeaderModel(
                      state: profile,
                      bioView: profileCubit.headerBioView(profile),
                      avatarImageView: profileCubit.avatarImageView(
                        profile.photoBytes,
                      ),
                      avatarDecorationView: profileCubit.avatarDecorationView(
                        isUploading: false,
                        editable: false,
                      ),
                      avatarTapView: profileCubit.avatarTapView(
                        editable: false,
                      ),
                      goalProgressView: profileCubit.goalProgressView(
                        finished: finishedThisYear,
                        goal: profile.annualReadingGoal,
                      ),
                      goalView: profileCubit.headerGoalView(true),
                      reviewCount: library.reviewCount,
                      bookCount: library.books.length,
                      goalCount: profile.annualReadingGoal,
                      finishedThisYear: finishedThisYear,
                      year: year,
                    ),
                  ),
                ),
              ),
              const SliverAppBar(
                primary: false,
                pinned: true,
                toolbarHeight: 0,
                automaticallyImplyLeading: false,
                backgroundColor: AppColors.background,
                surfaceTintColor: Colors.transparent,
                scrolledUnderElevation: 0,
                bottom: ProfileTabBar(),
              ),
            ],
          ),
        ),
      ],
      body: TabBarView(
        children: [
          ProfileLibraryTab(
            view: libraryCubit.profileLibraryView,
            shelves: libraryCubit.profileShelfPresentations,
          ),
          ProfileReviewsTab(
            books: library.reviewBooks,
            view: libraryCubit.profileReviewsView,
            username: profile.username,
            displayName: profile.fullName,
            photoBytes: profile.photoBytes,
          ),
        ],
      ),
    );
  }
}
