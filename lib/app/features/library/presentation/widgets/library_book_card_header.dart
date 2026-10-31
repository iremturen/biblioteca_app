import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../domain/models/library_book.dart';

class LibraryBookCardHeader extends StatelessWidget {
  const LibraryBookCardHeader({
    super.key,
    required this.book,
    required this.shelfLabel,
    required this.shelfColor,
    required this.onBookSelected,
  });

  final LibraryBook book;
  final String shelfLabel;
  final Color shelfColor;
  final VoidCallback onBookSelected;

  @override
  Widget build(BuildContext context) {
    final summary = book.book;
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: AppSizes.libraryListCoverWidth,
          height: AppSizes.libraryListCoverHeight,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
            child: InkWell(
              onTap: onBookSelected,
              child: summary.coverUrl == null
                  ? _CoverPlaceholder(theme: theme)
                  : CachedNetworkImage(
                      imageUrl: summary.coverUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => _CoverPlaceholder(theme: theme),
                      errorWidget: (_, _, _) => _CoverPlaceholder(theme: theme),
                    ),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.small.value),
        Expanded(
          child: SizedBox(
            height: AppSizes.libraryListCoverHeight,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.small.value,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: summary.title,
                      maxLines: AppSizes.libraryBookTitleMaxLines,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.medium.value,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                  CustomText(
                    model: CustomTextModel(
                      text: summary.authorNames.isEmpty
                          ? AppStrings.exploreUnknownAuthor
                          : summary.authorNames.join(', '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.regular.value,
                      color: AppColors.warmGray,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: CustomChip(
                      label: shelfLabel,
                      backgroundColor: shelfColor.withValues(alpha: 0.12),
                      textColor: shelfColor,
                      fontSize: AppFontSize.tiny,
                    ),
                  ),
                  if (book.shelf == LibraryShelfStatus.finished &&
                      book.finishedAt != null)
                    CustomText(
                      model: CustomTextModel(
                        text:
                            '${AppStrings.libraryFinishedOn} ${_formatDate(book.finishedAt!)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        fontSize: AppFontSize.tiny.value,
                        color: AppColors.terracotta,
                      ),
                    ),
                  if (book.shelf == LibraryShelfStatus.finished &&
                      book.rating != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomText(
                          model: CustomTextModel(
                            text: '★' * book.rating!,
                            color: AppColors.mustardGold,
                          ),
                        ),
                        SizedBox(width: AppSpacing.tiny.value),
                        CustomText(
                          model: CustomTextModel(
                            text: '${book.rating}/5',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppColors.warmGray,
                                  fontWeight: AppFontWeight.medium.value,
                                ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        border: Border.all(color: AppColors.borderGray),
      ),
      alignment: Alignment.center,
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book_rounded,
          size: AppSizes.exploreTrendingPlaceholderIconSize,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}
