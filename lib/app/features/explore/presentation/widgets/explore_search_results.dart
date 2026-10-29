import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';
import '../../domain/models/book_summary.dart';
import '../cubit/explore_cubit.dart';

class ExploreSearchResults extends StatelessWidget {
  const ExploreSearchResults({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onRetryNextPage,
    required this.onBookSelected,
  });

  final ExploreState state;
  final VoidCallback onRetry;
  final VoidCallback onRetryNextPage;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return switch (state.searchStatus) {
      ExploreSearchStatus.idle => _message(
        AppStrings.exploreSearchMinCharacters,
      ),
      ExploreSearchStatus.waiting ||
      ExploreSearchStatus.loading => _loading(context),
      ExploreSearchStatus.empty => _message(AppStrings.exploreSearchEmpty),
      ExploreSearchStatus.failure => _message(
        state.searchErrorMessage ?? AppStrings.exploreSearchFailed,
        onRetry: onRetry,
      ),
      ExploreSearchStatus.success => _results(context),
    };
  }

  Widget _results(BuildContext context) {
    final hasFooter = state.isLoadingMore || state.loadMoreError;
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollUpdateNotification &&
            notification.metrics.axis == Axis.vertical &&
            notification.metrics.extentAfter <
                AppSizes.exploreSearchPaginationThreshold) {
          context.read<ExploreCubit>().loadNextSearchPage();
        }
        return false;
      },
      child: ListView.builder(
        padding: EdgeInsets.only(
          left: AppSpacing.medium.value,
          right: AppSpacing.medium.value,
          bottom:
              AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
        ),
        itemCount: state.searchBooks.length + (hasFooter ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= state.searchBooks.length) {
            if (state.isLoadingMore) return _loading(context, compact: true);
            return Center(
              child: TextButton(
                onPressed: onRetryNextPage,
                child: CustomText(
                  model: CustomTextModel(
                    text: AppStrings.profileRetry,
                    fontSize: AppFontSize.small.value,
                  ),
                ),
              ),
            );
          }
          final book = state.searchBooks[index];
          return _SearchBookRow(book: book, onTap: () => onBookSelected(book));
        },
      ),
    );
  }

  Widget _loading(BuildContext context, {bool compact = false}) {
    final size = compact
        ? AppLoadingSize.small.value
        : AppLoadingSize.medium.value;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: CustomLoading(
          model: CustomLoadingModel(size: size, color: AppColors.primary),
        ),
      ),
    );
  }

  Widget _message(String message, {VoidCallback? onRetry}) {
    return StatusMessage(
      message: message,
      onRetry: onRetry,
      messageColor: AppColors.warmGray,
    );
  }
}

class _SearchBookRow extends StatelessWidget {
  const _SearchBookRow({required this.book, required this.onTap});

  final BookSummary book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.exploreSearchRowHorizontalPadding,
        vertical: AppSizes.exploreSearchRowVerticalPadding,
      ),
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
                      ? _placeholder(theme)
                      : CachedNetworkImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.cover,
                          placeholder: (_, _) => _loadingCover(theme),
                          errorWidget: (_, _, _) => _placeholder(theme),
                        ),
                ),
              ),
              Expanded(
                child: Column(
                  spacing: AppSpacing.medium.value,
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
                        text: book.authorNames.isEmpty
                            ? AppStrings.exploreUnknownAuthor
                            : book.authorNames.join(', '),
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

  Widget _placeholder(ThemeData theme) => CustomContainer(
    model: CustomContainerModel(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );

  Widget _loadingCover(ThemeData theme) => CustomContainer(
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
