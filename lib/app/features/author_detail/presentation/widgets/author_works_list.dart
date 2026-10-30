import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_list_card.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';

class AuthorWorksList extends StatelessWidget {
  const AuthorWorksList({
    super.key,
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

  @override
  Widget build(BuildContext context) {
    if (isLoading && books.isEmpty) {
      return Center(
        child: CustomLoading(
          model: CustomLoadingModel(
            size: AppLoadingSize.medium.value,
            color: AppColors.primary,
          ),
        ),
      );
    }
    if (errorMessage != null && books.isEmpty) {
      return StatusMessage(message: errorMessage!, onRetry: onRetry);
    }
    if (books.isEmpty) {
      return const StatusMessage(message: AppStrings.authorWorksEmpty);
    }

    return Column(
      children: [
        for (var index = 0; index < books.length; index++) ...[
          BookListCard(
            book: books[index],
            fallbackAuthorName: authorName,
            onTap: () => onBookSelected(books[index]),
          ),
          if (index < books.length - 1)
            SizedBox(height: AppSpacing.small.value),
        ],
        if (isLoadingMore)
          Padding(
            padding: EdgeInsets.all(AppSpacing.medium.value),
            child: Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          )
        else if (errorMessage != null)
          Center(
            child: TextButton(
              onPressed: onRetryMore,
              child: CustomText(
                model: CustomTextModel(
                  text: AppStrings.profileRetry,
                  fontSize: AppFontSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          )
        else if (!hasReachedEnd && books.isNotEmpty)
          SizedBox(height: AppSpacing.large.value),
      ],
    );
  }
}
