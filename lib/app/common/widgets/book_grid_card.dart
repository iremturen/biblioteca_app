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
import '../domain/models/book_summary.dart';
import '../models/book_card_presentation.dart';
import 'book_cover.dart';

class BookGridCard extends StatelessWidget {
  const BookGridCard({
    super.key,
    required this.book,
    required this.presentation,
    required this.onTap,
    this.width,
    this.coverHeight,
    this.coverAspectRatio,
    this.coverBorderRadius,
    this.cardBorderRadius,
    this.titleMaxLines = AppSizes.exploreBookTitleMaxLines,
    this.showCoverLoadingIndicator = true,
    this.hasSurface = false,
    this.contentPadding = EdgeInsets.zero,
    this.coverLoadingSize,
  });

  final BookSummary book;
  final BookCardPresentation presentation;
  final VoidCallback onTap;
  final double? width;
  final double? coverHeight;
  final double? coverAspectRatio;
  final double? coverBorderRadius;
  final double? cardBorderRadius;
  final int titleMaxLines;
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
                for (final detail in presentation.details)
                  CustomText(
                    model: CustomTextModel(
                      text: detail.text,
                      fontSize: detail.fontSize,
                      color: AppColors.warmGray,
                      maxLines: detail.maxLines,
                      overflow: TextOverflow.ellipsis,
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
    return coverHeight == null
        ? Expanded(
            child: AspectRatio(
              aspectRatio:
                  coverAspectRatio ??
                  AppSizes.exploreCategoryBookCoverAspectRatio,
              child: cover,
            ),
          )
        : cover;
  }
}
