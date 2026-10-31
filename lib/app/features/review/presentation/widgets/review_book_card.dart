import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/liquid_glass_menu.dart';
import '../../../library/domain/models/library_book.dart';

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

  static const double _menuWidth = 184;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    elevation: 1,
    shadowColor: AppColors.charcoal.withValues(alpha: 0.08),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
      side: BorderSide(color: AppColors.borderGray.withValues(alpha: 0.8)),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.small.value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 52,
            height: 74,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppBorderRadius.small.value),
              child: InkWell(
                onTap: onBookSelected,
                child: book.book.coverUrl == null
                    ? const ColoredBox(
                        color: AppColors.softSage,
                        child: Icon(
                          CupertinoIcons.book,
                          color: AppColors.primary,
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: book.book.coverUrl!,
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => const ColoredBox(
                          color: AppColors.softSage,
                          child: Icon(
                            CupertinoIcons.book,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          SizedBox(width: AppSpacing.small.value),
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
                        fontWeight: FontWeight.w700,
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
                    children: [
                      const Icon(
                        CupertinoIcons.star_fill,
                        size: 14,
                        color: AppColors.mustardGold,
                      ),
                      SizedBox(width: AppSpacing.tiny.value),
                      CustomText(
                        model: CustomTextModel(
                          text: '${book.rating}/5',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.charcoal,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                  ),
                if (book.note?.trim().isNotEmpty == true)
                  CustomText(
                    model: CustomTextModel(
                      text: book.note!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGray,
                        height: 1.25,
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
