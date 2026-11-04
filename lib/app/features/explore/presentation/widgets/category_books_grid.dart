import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/book_grid_card.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../constants/explore_layout_constants.dart';

class CategoryBooksGrid extends StatelessWidget {
  const CategoryBooksGrid({
    super.key,
    required this.books,
    required this.isLoadingMore,
    required this.loadMoreError,
    required this.onLoadMore,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final bool isLoadingMore;
  final bool loadMoreError;
  final VoidCallback onLoadMore;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollUpdateNotification &&
                  notification.metrics.axis == Axis.vertical &&
                  notification.metrics.extentAfter <
                      AppSizes.exploreSearchPaginationThreshold) {
                onLoadMore();
              }
              return false;
            },
            child: GridView.builder(
              padding: EdgeInsets.all(AppSpacing.medium.value),
              itemCount: books.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: ExploreLayoutConstants.categoryBooksColumnCount,
                crossAxisSpacing: AppSpacing.small.value,
                mainAxisSpacing: AppSpacing.small.value,
                childAspectRatio: AppSizes.exploreCategoryBookGridAspectRatio,
              ),
              itemBuilder: (context, index) => BookGridCard(
                book: books[index],
                onTap: () => onBookSelected(books[index]),
                coverAspectRatio: AppSizes.exploreCategoryBookCoverAspectRatio,
                coverBorderRadius: AppBorderRadius.small.value,
                cardBorderRadius: AppBorderRadius.medium.value,
                titleMaxLines: AppSizes.exploreCategoryBookTitleMaxLines,
                firstAuthorOnly: true,
                showCoverLoadingIndicator: false,
                hasSurface: true,
                contentPadding: EdgeInsets.all(AppSpacing.small.value),
              ),
            ),
          ),
        ),
        if (isLoadingMore)
          const LinearProgressIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.softSage,
          )
        else if (loadMoreError)
          CustomTextButton(
            model: CustomTextButtonModel(
              text: AppStrings.profileRetry,
              onPressed: onLoadMore,
            ),
          ),
      ],
    );
  }
}
