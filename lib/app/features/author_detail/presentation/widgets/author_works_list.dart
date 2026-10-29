import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../explore/domain/models/book_summary.dart';

class AuthorWorksList extends StatelessWidget {
  const AuthorWorksList({
    super.key,
    required this.books,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasReachedEnd,
    required this.errorMessage,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedEnd;
  final String? errorMessage;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    if (isLoading && books.isEmpty) {
      return Center(
        child: CustomLoading(
          model: CustomLoadingModel(
            size: AppLoadingSize.medium.value,
            color: AppColors.primary,
          ),
        ),
      );
    }
    if (errorMessage != null && books.isEmpty) {
      return StatusMessage(message: errorMessage!, onRetry: onRetry);
    }
    if (books.isEmpty) {
      return const StatusMessage(message: AppStrings.authorWorksEmpty);
    }

    return Column(
      children: [
        for (var index = 0; index < books.length; index++) ...[
          if (index > 0)
            Divider(
              height: 1,
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          _AuthorWorkTile(
            book: books[index],
            onTap: () => onBookSelected(books[index]),
          ),
        ],
        if (isLoadingMore)
          Padding(
            padding: EdgeInsets.all(AppSpacing.medium.value),
            child: Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          )
        else if (errorMessage != null)
          Center(
            child: TextButton(
              onPressed: onRetryMore,
              child: CustomText(
                model: CustomTextModel(
                  text: AppStrings.profileRetry,
                  fontSize: AppFontSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          )
        else if (!hasReachedEnd && books.isNotEmpty)
          SizedBox(height: AppSpacing.large.value),
      ],
    );
  }
}

class _AuthorWorkTile extends StatelessWidget {
  const _AuthorWorkTile({required this.book, required this.onTap});

  final BookSummary book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(vertical: AppSpacing.small.value),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(AppBorderRadius.small.value),
        child: SizedBox(
          width: AppSizes.authorWorkCoverWidth,
          height: AppSizes.authorWorkCoverHeight,
          child: book.coverUrl == null
              ? _CoverPlaceholder(theme: theme)
              : CachedNetworkImage(
                  imageUrl: book.coverUrl!,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => _CoverPlaceholder(theme: theme),
                ),
        ),
      ),
      title: CustomText(
        model: CustomTextModel(
          text: book.title,
          maxLines: AppSizes.exploreCategoryBookTitleMaxLines,
          overflow: TextOverflow.ellipsis,
          fontSize: AppFontSize.medium.value,
          fontWeight: AppFontWeight.medium.value,
        ),
      ),
      subtitle: book.firstPublishYear == null
          ? null
          : CustomText(
              model: CustomTextModel(
                text: '${book.firstPublishYear}',
                fontSize: AppFontSize.small.value,
                color: AppColors.warmGray,
              ),
            ),
      trailing: const CustomIcon(
        model: CustomIconModel(
          icon: Icons.chevron_right_rounded,
          color: AppColors.warmGray,
        ),
      ),
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: theme.colorScheme.surfaceContainerHighest,
    child: Center(
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book_rounded,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}
