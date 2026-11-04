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

class BookGridCard extends StatelessWidget {
  const BookGridCard({
    super.key,
    required this.book,
    required this.onTap,
    this.width,
    this.coverHeight,
    this.coverAspectRatio,
    this.coverBorderRadius,
    this.cardBorderRadius,
    this.titleMaxLines = AppSizes.exploreBookTitleMaxLines,
    this.authorMaxLines = 1,
    this.firstAuthorOnly = false,
    this.showPublishYear = false,
    this.showCoverLoadingIndicator = true,
    this.hasSurface = false,
    this.contentPadding = EdgeInsets.zero,
    this.coverLoadingSize,
  });

  final BookSummary book;
  final VoidCallback onTap;
  final double? width;
  final double? coverHeight;
  final double? coverAspectRatio;
  final double? coverBorderRadius;
  final double? cardBorderRadius;
  final int titleMaxLines;
  final int authorMaxLines;
  final bool firstAuthorOnly;
  final bool showPublishYear;
  final bool showCoverLoadingIndicator;
  final bool hasSurface;
  final EdgeInsetsGeometry contentPadding;
  final double? coverLoadingSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(
      cardBorderRadius ?? AppBorderRadius.medium.value,
    );
    return SizedBox(
      width: width,
      child: Material(
        color: hasSurface ? theme.colorScheme.surface : AppColors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: contentPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.tiny.value,
              children: [
                _buildCover(),
                CustomText(
                  model: CustomTextModel(
                    text: book.title,
                    maxLines: titleMaxLines,
                    overflow: TextOverflow.ellipsis,
                    fontSize: AppFontSize.small.value,
                    fontWeight: AppFontWeight.bold.value,
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: _authorName,
                    maxLines: authorMaxLines,
                    overflow: TextOverflow.ellipsis,
                    fontSize: AppFontSize.tiny.value,
                    color: AppColors.warmGray,
                  ),
                ),
                if (showPublishYear && book.firstPublishYear != null)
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
        ),
      ),
    );
  }

  Widget _buildCover() {
    final cover = BookCover(
      imageUrl: book.coverUrl,
      width: width ?? double.infinity,
      height: coverHeight,
      borderRadius: coverBorderRadius ?? AppBorderRadius.medium.value,
      icon: Icons.menu_book,
      iconSize: AppSizes.bookCoverPlaceholderIconSize,
      showLoadingIndicator: showCoverLoadingIndicator,
      loadingSize: coverLoadingSize ?? AppLoadingSize.medium.value,
    );

    if (coverHeight != null) return cover;
    return Expanded(
      child: AspectRatio(
        aspectRatio:
            coverAspectRatio ?? AppSizes.exploreCategoryBookCoverAspectRatio,
        child: cover,
      ),
    );
  }

  String get _authorName {
    if (book.authorNames.isEmpty) return AppStrings.exploreUnknownAuthor;
    return firstAuthorOnly ? book.authorNames.first : book.authorNames.join(', ');
  }
}
