import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/book_grid_card.dart';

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
          onTap: () => onBookSelected(books[index]),
          width: AppSizes.exploreTrendingCardWidth,
          coverHeight: AppSizes.exploreTrendingCoverHeight,
          showPublishYear: true,
        ),
      ),
    );
  }
}
