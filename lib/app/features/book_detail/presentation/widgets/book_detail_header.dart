import 'package:flutter/material.dart';
import 'package:biblioteca/app/features/book_detail/presentation/constants/book_detail_layout_constants.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/constants/device_size_constants.dart';
import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_cover.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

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
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact =
            constraints.maxWidth < DeviceSizeConstants.compactWidthBreakpoint;
        final coverWidth = isCompact
            ? BookDetailLayoutConstants.compactCoverWidth
            : AppSizes.bookDetailCoverWidth;
        final coverHeight = isCompact
            ? BookDetailLayoutConstants.compactCoverHeight
            : AppSizes.bookDetailCoverHeight;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: isCompact ? AppSpacing.small.value : AppSpacing.large.value,
          children: [
            BookCover(
              imageUrl: coverUrl,
              width: coverWidth,
              height: coverHeight,
              borderRadius: AppBorderRadius.medium.value,
              iconSize: AppSizes.bookCoverPlaceholderIconSize,
              boxShadow: [
                BoxShadow(
                  color: AppColors.coverShadow,
                  blurRadius: AppSpacing.medium.value,
                  offset: Offset(0, AppSpacing.small.value),
                ),
              ],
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
                        maxLines: AppSizes.bookDetailTitleMaxLines,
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
                                        .withValues(
                                          alpha: AppOpacity.light.value,
                                        ),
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
                              child: const CustomText(
                                model: CustomTextModel(
                                  text: AppStrings.bookDetailShowAllAuthors,
                                ),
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
                              alpha: AppOpacity.light.value,
                            ),
                            textColor: AppColors.mustardGold,
                            borderColor: AppColors.mustardGold,
                          )
                        else
                          CustomChip(
                            label: author.name,
                            backgroundColor: AppColors.mustardGold.withValues(
                              alpha: AppOpacity.light.value,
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
