part of '../../profile_presentation_imports.dart';

class ProfileReviewsTab extends StatelessWidget {
  const ProfileReviewsTab({
    super.key,
    required this.books,
    required this.view,
    required this.username,
    required this.displayName,
    required this.photoBytes,
  });

  final List<LibraryBook> books;
  final ProfileReviewsView view;
  final String username;
  final String displayName;
  final Uint8List? photoBytes;

  @override
  Widget build(BuildContext context) {
    final content = <ProfileReviewsView, Widget>{
      ProfileReviewsView.empty: const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.profileReviewsEmpty,
              color: AppColors.warmGray,
            ),
          ),
        ),
      ),
      ProfileReviewsView.reviews: SliverPadding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.large.value,
          AppSpacing.medium.value,
          AppSpacing.large.value,
          AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
        ),
        sliver: SliverList.separated(
          itemCount: books.length,
          separatorBuilder: (_, _) =>
              SizedBox(height: AppSpacing.compact.value),
          itemBuilder: (context, index) => _ReviewTile(
            book: books[index],
            username: username,
            displayName: displayName,
            photoBytes: photoBytes,
          ),
        ),
      ),
    }[view]!;

    return CustomScrollView(
      key: const PageStorageKey('profile-reviews'),
      slivers: [
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        content,
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
    required this.book,
    required this.username,
    required this.displayName,
    required this.photoBytes,
  });

  final LibraryBook book;
  final String username;
  final String displayName;
  final Uint8List? photoBytes;

  @override
  Widget build(BuildContext context) => BookReviewCard(
    book: book,
    username: username,
    displayName: displayName,
    photoBytes: photoBytes,
  );
}
