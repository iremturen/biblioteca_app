import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/constants/device_size_constants.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../domain/models/explore_category.dart';
import '../constants/explore_categories.dart';
import '../cubit/explore_cubit.dart';
import '../cubit/category_books_search_cubit.dart';

class CategoryBooksPage extends StatelessWidget {
  const CategoryBooksPage({super.key, required this.category});

  final ExploreCategory category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: exploreCategoryTitle(category.id),
          centerTitle: true,
          showBackButton: true,
          showDivider: true,
        ),
      ),
      body: Center(
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.medium.value,
                  AppSpacing.small.value,
                  AppSpacing.medium.value,
                  AppSpacing.small.value,
                ),
                child: CustomSearchBar(
                  verticalPadding: AppSpacing.small.value,
                  onChanged: context
                      .read<CategoryBooksSearchCubit>()
                      .onQueryChanged,
                ),
              ),
              Expanded(
                child: BlocBuilder<CategoryBooksSearchCubit, String>(
                  builder: (context, query) =>
                      BlocBuilder<ExploreCubit, ExploreState>(
                        builder: (context, state) {
                          final normalizedQuery = query.toLowerCase();
                          final filteredBooks = state.categoryBooks
                              .where(
                                (book) =>
                                    normalizedQuery.isEmpty ||
                                    book.title.toLowerCase().contains(
                                      normalizedQuery,
                                    ) ||
                                    book.authorNames.any(
                                      (author) => author.toLowerCase().contains(
                                        normalizedQuery,
                                      ),
                                    ),
                              )
                              .toList(growable: false);
                          return switch (state.categoryBooksStatus) {
                            ExploreCategoryBooksStatus.initial ||
                            ExploreCategoryBooksStatus.loading => Center(
                              child: CustomLoading(
                                model: CustomLoadingModel(
                                  size: AppLoadingSize.large.value,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            ExploreCategoryBooksStatus.success =>
                              filteredBooks.isEmpty
                                  ? _EmptyCategorySearchResults(
                                      query: query,
                                      isLoadingMore:
                                          state.isLoadingMoreCategoryBooks,
                                      hasReachedEnd:
                                          state.hasReachedCategoryBooksEnd,
                                      loadMoreError:
                                          state.categoryBooksLoadMoreError,
                                      onLoadMore: () => context
                                          .read<ExploreCubit>()
                                          .loadNextCategoryBooks(
                                            category.subjectKeys,
                                          ),
                                    )
                                  : _CategoryBooksGrid(
                                      books: filteredBooks,
                                      isLoadingMore:
                                          state.isLoadingMoreCategoryBooks,
                                      loadMoreError:
                                          state.categoryBooksLoadMoreError,
                                      onLoadMore: () => context
                                          .read<ExploreCubit>()
                                          .loadNextCategoryBooks(
                                            category.subjectKeys,
                                          ),
                                      onBookSelected: (book) =>
                                          _openBookDetail(context, book),
                                    ),
                            ExploreCategoryBooksStatus.empty =>
                              const StatusMessage(
                                message: AppStrings.exploreCategoryBooksEmpty,
                              ),
                            ExploreCategoryBooksStatus.failure => StatusMessage(
                              message:
                                  state.categoryBooksErrorMessage ??
                                  AppStrings.exploreCategoryBooksFailed,
                              onRetry: () => context
                                  .read<ExploreCubit>()
                                  .loadCategoryBooks(category.subjectKeys),
                            ),
                          };
                        },
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openBookDetail(BuildContext context, BookSummary book) {
    context.pushNamed<void>(
      AppRoutes.bookDetailName,
      pathParameters: {'workId': book.workId},
      extra: book,
    );
  }
}

class _CategoryBooksGrid extends StatelessWidget {
  const _CategoryBooksGrid({
    required this.books,
    required this.isLoadingMore,
    required this.loadMoreError,
    required this.onLoadMore,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final bool isLoadingMore;
  final bool loadMoreError;
  final VoidCallback onLoadMore;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollUpdateNotification &&
                  notification.metrics.axis == Axis.vertical &&
                  notification.metrics.extentAfter <
                      AppSizes.exploreSearchPaginationThreshold) {
                onLoadMore();
              }
              return false;
            },
            child: GridView.builder(
              padding: EdgeInsets.all(AppSpacing.medium.value),
              itemCount: books.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:
                    DeviceSizeConstants.exploreCategoryBooksColumnCount,
                crossAxisSpacing: AppSpacing.small.value,
                mainAxisSpacing: AppSpacing.small.value,
                childAspectRatio: AppSizes.exploreCategoryBookGridAspectRatio,
              ),
              itemBuilder: (context, index) => _CategoryBookCard(
                book: books[index],
                onTap: () => onBookSelected(books[index]),
              ),
            ),
          ),
        ),
        if (isLoadingMore)
          const LinearProgressIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.softSage,
          )
        else if (loadMoreError)
          TextButton(
            onPressed: onLoadMore,
            child: const CustomText(
              model: CustomTextModel(text: AppStrings.profileRetry),
            ),
          ),
      ],
    );
  }
}

class _EmptyCategorySearchResults extends StatelessWidget {
  const _EmptyCategorySearchResults({
    required this.query,
    required this.isLoadingMore,
    required this.hasReachedEnd,
    required this.loadMoreError,
    required this.onLoadMore,
  });

  final String query;
  final bool isLoadingMore;
  final bool hasReachedEnd;
  final bool loadMoreError;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty || hasReachedEnd) {
      return const StatusMessage(message: AppStrings.exploreSearchEmpty);
    }
    if (loadMoreError) {
      return StatusMessage(
        message: AppStrings.exploreCategoryBooksFailed,
        onRetry: onLoadMore,
      );
    }
    if (!isLoadingMore) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) onLoadMore();
      });
    }
    return Center(
      child: CustomLoading(
        model: CustomLoadingModel(
          size: AppLoadingSize.medium.value,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class _CategoryBookCard extends StatelessWidget {
  const _CategoryBookCard({required this.book, required this.onTap});

  final BookSummary book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(AppBorderRadius.medium.value);

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.small.value),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.tiny.value,
            children: [
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppBorderRadius.small.value,
                    ),
                    child: AspectRatio(
                      aspectRatio: AppSizes.exploreCategoryBookCoverAspectRatio,
                      child: book.coverUrl == null
                          ? _coverPlaceholder(theme)
                          : CachedNetworkImage(
                              imageUrl: book.coverUrl!,
                              fit: BoxFit.cover,
                              placeholder: (_, _) => _coverPlaceholder(theme),
                              errorWidget: (_, _, _) =>
                                  _coverPlaceholder(theme),
                            ),
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: book.title,
                      maxLines: AppSizes.exploreCategoryBookTitleMaxLines,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.small.value,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                  CustomText(
                    model: CustomTextModel(
                      text: book.authorNames.isEmpty
                          ? AppStrings.exploreUnknownAuthor
                          : book.authorNames.first,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.tiny.value,
                      color: AppColors.warmGray,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _coverPlaceholder(ThemeData theme) => ColoredBox(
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
