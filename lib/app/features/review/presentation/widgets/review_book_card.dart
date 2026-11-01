import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_cover.dart';
import '../../../../common/widgets/liquid_glass_menu.dart';
import '../../../library/domain/models/library_book.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';

class ReviewBookCard extends StatelessWidget {
  const ReviewBookCard({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onBookSelected,
    required this.onEditNote,
    required this.onEditRating,
  });

  final LibraryBook book;
  final bool isBusy;
  final VoidCallback onBookSelected;
  final VoidCallback onEditNote;
  final VoidCallback onEditRating;

  static const double _menuWidth = AppSizes.reviewOptionsMenuWidth;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    elevation: AppSizes.reviewCardElevation,
    shadowColor: AppColors.charcoal.withValues(
      alpha: AppOpacity.subtle.value,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
      side: BorderSide(
        color: AppColors.borderGray.withValues(alpha: AppOpacity.strong.value),
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.small.value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppSpacing.small.value,
        children: [
          BookCover(
            imageUrl: book.book.coverUrl,
            width: AppSizes.reviewCoverWidth,
            height: AppSizes.reviewCoverHeight,
            borderRadius: AppBorderRadius.small.value,
            icon: CupertinoIcons.book,
            iconColor: AppColors.primary,
            backgroundColor: AppColors.softSage,
            onTap: onBookSelected,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.tiny.value,
              children: [
                InkWell(
                  onTap: onBookSelected,
                  child: CustomText(
                    model: CustomTextModel(
                      text: book.book.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.charcoal,
                        fontWeight: AppFontWeight.bold.value,
                      ),
                    ),
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: book.book.authorNames.isEmpty
                        ? AppStrings.exploreUnknownAuthor
                        : book.book.authorNames.join(', '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.warmGray),
                  ),
                ),
                if (book.rating != null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.tiny.value,
                    children: [
                      CustomIcon(
                        model: CustomIconModel(
                          icon: CupertinoIcons.star_fill,
                          size: AppFontSize.regular.value,
                          color: AppColors.mustardGold,
                        ),
                      ),
                      CustomText(
                        model: CustomTextModel(
                          text: AppStrings.ratingOutOfFive.replaceAll(
                            '{rating}',
                            '${book.rating}',
                          ),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.charcoal,
                                fontWeight: AppFontWeight.medium.value,
                              ),
                        ),
                      ),
                    ],
                  ),
                if (book.note?.trim().isNotEmpty == true)
                  CustomText(
                    model: CustomTextModel(
                      text: book.note!,
                      maxLines: AppSizes.reviewNoteMaxLines,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGray,
                        height: AppSizes.reviewNoteLineHeight,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          LiquidGlassMenu(
            menuWidth: _menuWidth,
            alignment: AlignmentDirectional.bottomEnd,
            alignmentOffset: const Offset(-_menuWidth, 0),
            menuChildren: [
              if (book.rating != null ||
                  book.shelf == LibraryShelfStatus.finished)
                LiquidGlassMenuItem(
                  label: book.rating == null
                      ? AppStrings.libraryRateBook
                      : AppStrings.reviewEditRating,
                  icon: CupertinoIcons.star,
                  onPressed: isBusy ? null : onEditRating,
                ),
              LiquidGlassMenuItem(
                label: book.note?.trim().isNotEmpty == true
                    ? AppStrings.libraryEditNote
                    : AppStrings.libraryAddNote,
                icon: CupertinoIcons.pencil,
                onPressed: isBusy ? null : onEditNote,
              ),
            ],
            triggerBuilder: (context, controller) => IconButton(
              tooltip: AppStrings.reviewEdit,
              onPressed: isBusy
                  ? null
                  : () => controller.isOpen
                        ? controller.close()
                        : controller.open(),
              icon: const Icon(CupertinoIcons.ellipsis_vertical),
              color: AppColors.charcoal,
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
    ),
  );
}
