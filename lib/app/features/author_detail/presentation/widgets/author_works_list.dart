import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_list_card.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';

class AuthorWorksList {
  const AuthorWorksList({
    required this.books,
    required this.authorName,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasReachedEnd,
    required this.errorMessage,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final String authorName;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedEnd;
  final String? errorMessage;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  List<Widget> slivers() {
    if (isLoading && books.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Center(
            child: CustomLoading(
              model: CustomLoadingModel(
                size: AppLoadingSize.medium.value,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ];
    }
    if (errorMessage != null && books.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: StatusMessage(message: errorMessage!, onRetry: onRetry),
        ),
      ];
    }
    if (books.isEmpty) {
      return const [
        SliverToBoxAdapter(
          child: StatusMessage(message: AppStrings.authorWorksEmpty),
        ),
      ];
    }

    return [
      SliverList.builder(
        itemCount: books.length,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(
            bottom: index == books.length - 1 ? 0 : AppSpacing.small.value,
          ),
          child: BookListCard(
            book: books[index],
            fallbackAuthorName: authorName,
            onTap: () => onBookSelected(books[index]),
          ),
        ),
      ),
      if (isLoadingMore)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.medium.value),
            child: Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        )
      else if (errorMessage != null)
        SliverToBoxAdapter(
          child: Center(
            child: CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.profileRetry,
                onPressed: onRetryMore,
                fontSize: AppFontSize.small.value,
                color: AppColors.primary,
              ),
            ),
          ),
        )
      else if (!hasReachedEnd)
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.large.value)),
    ];
  }
}
