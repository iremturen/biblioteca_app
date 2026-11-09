part of '../explore_presentation_imports.dart';

class ExploreTrendingBooks extends StatelessWidget {
  const ExploreTrendingBooks({
    super.key,
    required this.books,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.exploreTrendingSectionHeight,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.medium.value),
        itemBuilder: (context, index) => BookGridCard(
          book: books[index],
          presentation: context.read<ExploreCubit>().bookGridCardPresentation(
            books[index],
            includeYear: true,
          ),
          onTap: () => onBookSelected(books[index]),
          width: AppSizes.exploreTrendingCardWidth,
          coverHeight: AppSizes.exploreTrendingCoverHeight,
        ),
      ),
    );
  }
}
