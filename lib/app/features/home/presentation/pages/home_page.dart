part of '../home_presentation_imports.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSeeAllReading});

  final VoidCallback onSeeAllReading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScaffold(
      constrainBody: true,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          backgroundColor: theme.colorScheme.primary,

          centerTitle: true,

          title: CustomText(
            model: CustomTextModel(
              text: AppStrings.appTitle,
              fontSize: AppFontSize.extraLarge.value,
              color: theme.colorScheme.surface,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: BlocBuilder<LibraryCubit, LibraryState>(
          builder: (context, libraryState) {
            final currentYear = DateTime.now().year;
            final booksCompleted = libraryState.finishedBooksInYear(
              currentYear,
            );

            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.large.value,
                    AppSpacing.large.value,
                    AppSpacing.large.value,
                    0,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      BlocBuilder<ProfileCubit, ProfileState>(
                        builder: (context, profileState) =>
                            AnnualReadingGoalCard(
                              goal: profileState.annualReadingGoal,
                              booksCompleted: booksCompleted,
                              year: currentYear,
                            ),
                      ),
                      SizedBox(height: AppSpacing.large.value),
                      HomeCurrentlyReadingSection(
                        state: libraryState,
                        onSeeAll: onSeeAllReading,
                      ),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: AppSpacing.large.value),
                    child: const HomeSocialFeedSection(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height:
                        AppSizes.navBarContentClearance +
                        MediaQuery.viewPaddingOf(context).bottom,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
