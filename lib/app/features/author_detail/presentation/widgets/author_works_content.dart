import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/book_list_card.dart';
import '../../../../common/widgets/status_message.dart';
import '../models/author_works_list_model.dart';

class AuthorWorksContent {
  const AuthorWorksContent({
    required this.model,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final AuthorWorksListModel model;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  List<Widget> slivers() {
    if (model.isLoading && model.books.isEmpty) {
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
    if (model.errorMessage != null && model.books.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: StatusMessage(message: model.errorMessage!, onRetry: onRetry),
        ),
      ];
    }
    if (model.books.isEmpty) {
      return const [
        SliverToBoxAdapter(
          child: StatusMessage(message: AppStrings.authorWorksEmpty),
        ),
      ];
    }

    return [
      SliverList.builder(
        itemCount: model.books.length,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(
            bottom: index == model.books.length - 1
                ? 0
                : AppSpacing.small.value,
          ),
          child: BookListCard(
            book: model.books[index],
            fallbackAuthorName: model.authorName,
            onTap: () => onBookSelected(model.books[index]),
          ),
        ),
      ),
      if (model.isLoadingMore)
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
      else if (model.errorMessage != null)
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
      else if (!model.hasReachedEnd)
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.medium.value)),
    ];
  }
}
