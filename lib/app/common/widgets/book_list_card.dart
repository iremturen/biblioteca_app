import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_loading_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_loading_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_loading.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../../features/explore/domain/models/book_summary.dart';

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
    final theme = Theme.of(context);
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
              ClipRRect(
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.small.value,
                ),
                child: SizedBox(
                  width: AppSizes.exploreSearchBookCoverWidth,
                  height: AppSizes.exploreSearchBookCoverHeight,
                  child: book.coverUrl == null
                      ? _CoverPlaceholder(theme: theme)
                      : CachedNetworkImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.cover,
                          placeholder: (_, _) => _LoadingCover(theme: theme),
                          errorWidget: (_, _, _) =>
                              _CoverPlaceholder(theme: theme),
                        ),
                ),
              ),
              Expanded(
                child: Column(
                  spacing: AppSpacing.tiny.value,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: book.title,
                        maxLines: AppSizes.exploreSearchBookTitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                        fontSize: AppFontSize.medium.value,
                        fontWeight: AppFontWeight.bold.value,
                      ),
                    ),
                    CustomText(
                      model: CustomTextModel(
                        text: authorName,
                        maxLines: AppSizes.exploreBookTitleMaxLines,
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

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        border: Border.all(color: AppColors.borderGray),
        borderRadius: BorderRadius.circular(AppBorderRadius.small.value),
      ),
      alignment: Alignment.center,
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book_rounded,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}

class _LoadingCover extends StatelessWidget {
  const _LoadingCover({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: CustomLoading(
        model: CustomLoadingModel(
          size: AppLoadingSize.small.value,
          color: AppColors.primary,
        ),
      ),
    ),
  );
}
