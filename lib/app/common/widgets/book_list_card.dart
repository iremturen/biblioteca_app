import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_loading_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../domain/models/book_summary.dart';
import 'book_cover.dart';

/// Displays a book's cover, title, author, and publication year in a tappable row.
class BookListCard extends StatelessWidget {
  const BookListCard({
    super.key,
    required this.book,
    required this.onTap,
    this.fallbackAuthorName,
  });

  final BookSummary book;
  final VoidCallback onTap;
  final String? fallbackAuthorName;

  @override
  Widget build(BuildContext context) {
    final authorName = book.authorNames.isNotEmpty
        ? book.authorNames.join(', ')
        : fallbackAuthorName ?? AppStrings.exploreUnknownAuthor;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.tiny.value),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.small.value),
          child: Row(
            spacing: AppSpacing.medium.value,
            children: [
              BookCover(
                imageUrl: book.coverUrl,
                width: AppSizes.bookListCoverWidth,
                height: AppSizes.bookListCoverHeight,
                borderRadius: AppBorderRadius.small.value,
                placeholderBorderColor: AppColors.borderGray,
                showLoadingIndicator: true,
                loadingSize: AppLoadingSize.small.value,
              ),
              Expanded(
                child: Column(
                  spacing: AppSpacing.tiny.value,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: book.title,
                        maxLines: AppSizes.bookListTitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                        fontSize: AppFontSize.medium.value,
                        fontWeight: AppFontWeight.bold.value,
                      ),
                    ),
                    CustomText(
                      model: CustomTextModel(
                        text: authorName,
                        maxLines: AppSizes.bookListAuthorMaxLines,
                        overflow: TextOverflow.ellipsis,
                        fontSize: AppFontSize.small.value,
                        color: AppColors.warmGray,
                      ),
                    ),
                    if (book.firstPublishYear != null)
                      CustomText(
                        model: CustomTextModel(
                          text: '${book.firstPublishYear}',
                          fontSize: AppFontSize.tiny.value,
                          color: AppColors.warmGray,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
