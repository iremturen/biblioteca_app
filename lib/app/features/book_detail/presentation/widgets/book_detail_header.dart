import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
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
import '../../../author_detail/domain/models/author_reference.dart';
import 'book_metadata_chip.dart';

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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.large.value,
      children: [
        Container(
          width: AppSizes.bookDetailCoverWidth,
          height: AppSizes.bookDetailCoverHeight,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A000000),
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
                      for (final author in authors)
                        author.authorId.isEmpty
                            ? CustomText(
                                model: CustomTextModel(
                                  text: author.name,
                                  fontSize: AppFontSize.medium.value,
                                  color: AppColors.warmGray,
                                ),
                              )
                            : _AuthorChip(
                                author: author,
                                onPressed: () => onAuthorSelected(author),
                              ),
                    ],
                  ),
                if (firstPublishDate != null)
                  BookMetadataChip(
                    label:
                        '${AppStrings.bookDetailPublished} · $firstPublishDate',
                    backgroundColor: AppColors.softSage,
                    textColor: AppColors.primary,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AuthorChip extends StatelessWidget {
  const _AuthorChip({required this.author, required this.onPressed});

  final AuthorReference author;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => BookMetadataChip(
    label: author.name,
    backgroundColor: AppColors.mustardGold.withValues(alpha: 0.16),
    textColor: AppColors.mustardGold,
    onTap: onPressed,
  );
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
