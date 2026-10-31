import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/constants/device_size_constants.dart';
import '../../../../../core/constants/app_border_radius.dart';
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
import '../../../author_detail/domain/models/author_reference.dart';

class BookDetailHeader extends StatelessWidget {
  const BookDetailHeader({
    super.key,
    required this.title,
    required this.authors,
    required this.onAuthorSelected,
    required this.coverUrl,
    required this.firstPublishDate,
  });

  final String title;
  final List<AuthorReference> authors;
  final ValueChanged<AuthorReference> onAuthorSelected;
  final String? coverUrl;
  final String? firstPublishDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact =
            constraints.maxWidth < DeviceSizeConstants.compactWidthBreakpoint;
        final coverWidth = isCompact
            ? DeviceSizeConstants.compactBookCoverWidth
            : AppSizes.bookDetailCoverWidth;
        final coverHeight = isCompact
            ? DeviceSizeConstants.compactBookCoverHeight
            : AppSizes.bookDetailCoverHeight;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: isCompact ? AppSpacing.small.value : AppSpacing.large.value,
          children: [
            Container(
              width: coverWidth,
              height: coverHeight,
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.medium.value,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.coverShadow,
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: coverUrl == null
                  ? _CoverPlaceholder(theme: theme)
                  : CachedNetworkImage(
                      imageUrl: coverUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => _CoverPlaceholder(theme: theme),
                      errorWidget: (_, _, _) => _CoverPlaceholder(theme: theme),
                    ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: AppSpacing.small.value),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.small.value,
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: title,
                        fontSize: AppFontSize.large.value,
                        fontWeight: AppFontWeight.bold.value,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (authors.isEmpty)
                      CustomText(
                        model: CustomTextModel(
                          text: AppStrings.exploreUnknownAuthor,
                          fontSize: AppFontSize.medium.value,
                          color: AppColors.warmGray,
                        ),
                      )
                    else
                      Wrap(
                        spacing: AppSpacing.small.value,
                        runSpacing: AppSpacing.small.value,
                        children: [
                          for (final author in authors.take(1))
                            author.authorId.isEmpty
                                ? CustomText(
                                    model: CustomTextModel(
                                      text: author.name,
                                      fontSize: AppFontSize.medium.value,
                                      color: AppColors.warmGray,
                                    ),
                                  )
                                : CustomChip(
                                    label: author.name,
                                    backgroundColor: AppColors.mustardGold
                                        .withValues(alpha: 0.16),
                                    textColor: AppColors.mustardGold,
                                    borderColor: AppColors.mustardGold,
                                    onTap: () => onAuthorSelected(author),
                                  ),
                          if (authors.length > 1)
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.mustardGold,
                                textStyle: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.mustardGold,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.small.value,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                              onPressed: () => _showAllAuthors(context),
                              child: const Text(
                                AppStrings.bookDetailShowAllAuthors,
                              ),
                            ),
                        ],
                      ),
                    if (firstPublishDate != null)
                      CustomChip(
                        label:
                            '${AppStrings.bookDetailPublished} · $firstPublishDate',
                        backgroundColor: AppColors.softSage,
                        textColor: AppColors.primary,
                        borderColor: AppColors.primary,
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAllAuthors(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.large.value),
          child: ListView(
            shrinkWrap: true,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.medium.value,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: AppStrings.bookDetailAuthors,
                      fontSize: AppFontSize.large.value,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                  Wrap(
                    spacing: AppSpacing.small.value,
                    runSpacing: AppSpacing.small.value,
                    children: [
                      for (final author in authors)
                        if (author.authorId.isEmpty)
                          CustomChip(
                            label: author.name,
                            backgroundColor: AppColors.mustardGold.withValues(
                              alpha: 0.16,
                            ),
                            textColor: AppColors.mustardGold,
                            borderColor: AppColors.mustardGold,
                          )
                        else
                          CustomChip(
                            label: author.name,
                            backgroundColor: AppColors.mustardGold.withValues(
                              alpha: 0.16,
                            ),
                            textColor: AppColors.mustardGold,
                            borderColor: AppColors.mustardGold,
                            onTap: () {
                              Navigator.of(sheetContext).pop();
                              onAuthorSelected(author);
                            },
                          ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      color: theme.colorScheme.surfaceContainerHighest,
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
