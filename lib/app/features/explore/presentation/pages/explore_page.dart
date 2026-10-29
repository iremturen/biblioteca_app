import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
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
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../domain/models/book_summary.dart';
import '../../domain/models/explore_category.dart';
import '../constants/explore_categories.dart';
import '../cubit/explore_cubit.dart';
import '../widgets/category_books_sheet.dart';
import '../widgets/custom_category_card.dart';
import '../widgets/explore_search_results.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final _searchController = TextEditingController();
  final _searchScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _searchScrollController.addListener(_handleSearchScroll);
  }

  @override
  void dispose() {
    _searchScrollController
      ..removeListener(_handleSearchScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    final cubit = context.read<ExploreCubit>();
    final query = value.trim();
    if (query != cubit.state.searchQuery &&
        _searchScrollController.hasClients) {
      _searchScrollController.jumpTo(0);
    }
    cubit.onSearchChanged(value);
  }

  void _handleSearchScroll() {
    if (!_searchScrollController.hasClients) return;
    final position = _searchScrollController.position;
    if (position.extentAfter < AppSizes.exploreSearchPaginationThreshold) {
      context.read<ExploreCubit>().loadNextSearchPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(
          title: AppStrings.navExplore,
          centerTitle: true,
          showDivider: true,
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.large.value,
                AppSpacing.medium.value,
                AppSpacing.large.value,
                AppSpacing.medium.value,
              ),
              child: CustomSearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
              ),
            ),
            Expanded(
              child: BlocBuilder<ExploreCubit, ExploreState>(
                builder: (context, state) {
                  if (state.searchQuery.isNotEmpty) {
                    return ExploreSearchResults(
                      state: state,
                      scrollController: _searchScrollController,
                      onRetry: context.read<ExploreCubit>().retrySearch,
                      onRetryNextPage: context
                          .read<ExploreCubit>()
                          .loadNextSearchPage,
                    );
                  }
                  return _buildDiscoveryContent(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoveryContent(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        0,
        AppSpacing.large.value,
        0,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
          child: Row(
            children: [
              Expanded(
                child: CustomText(
                  model: CustomTextModel(
                    text: AppStrings.exploreTrendingTitle,
                    fontSize: AppFontSize.large.value,
                    fontWeight: AppFontWeight.bold.value,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.medium.value),
        BlocBuilder<ExploreCubit, ExploreState>(
          builder: (context, state) => switch (state.status) {
            ExploreStatus.initial ||
            ExploreStatus.loading => const _TrendingLoading(),
            ExploreStatus.success => _TrendingBooks(books: state.trendingBooks),
            ExploreStatus.empty => const _ExploreMessage(
              message: AppStrings.exploreTrendingEmpty,
            ),
            ExploreStatus.failure => _ExploreMessage(
              message:
                  state.errorMessage ??
                  FailureMessage.of(const NetworkFailure()),
              retry: () => context.read<ExploreCubit>().load(),
            ),
          },
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.exploreCategoriesTitle,
              fontSize: AppFontSize.large.value,
              fontWeight: AppFontWeight.bold.value,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.medium.value),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: exploreCategories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: AppSizes.exploreCategoryGridColumns,
              crossAxisSpacing: AppSizes.exploreCategoryGridSpacing,
              mainAxisSpacing: AppSizes.exploreCategoryGridSpacing,
              childAspectRatio: AppSizes.exploreCategoryCardAspectRatio,
            ),
            itemBuilder: (context, index) {
              final category = exploreCategories[index];
              final colorIndex = index % AppSizes.exploreCategoryColorCount;
              return CustomCategoryCard(
                title: exploreCategoryTitle(category.id),
                icon: _categoryIcons[category.id]!,
                backgroundColor: switch (colorIndex) {
                  0 => AppColors.primary,
                  1 => AppColors.mustardGold,
                  2 => AppColors.terracotta,
                  _ => AppColors.warmBrown,
                },
                textColor: AppColors.white,
                onTap: () => _openCategory(context, category),
              );
            },
          ),
        ),
      ],
    );
  }

  void _openCategory(BuildContext context, ExploreCategory category) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => CategoryBooksSheet(
        title: exploreCategoryTitle(category.id),
        loadBooks: () => context.read<ExploreCubit>().loadCategoryBooks(
          category.subjectKeys,
        ),
      ),
    );
  }
}

const _categoryIcons = <String, IconData>{
  'fiction': Icons.auto_stories,
  'nonfiction': Icons.menu_book,
  'self_help': Icons.psychology_alt,
  'classics': Icons.account_balance,
  'mystery': Icons.search,
  'science_fantasy': Icons.rocket_launch,
  'children': Icons.toys,
  'young_adult': Icons.school,
};

class _TrendingBooks extends StatelessWidget {
  const _TrendingBooks({required this.books});

  final List<BookSummary> books;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: AppSizes.exploreTrendingSectionHeight,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.medium.value),
        itemBuilder: (context, index) {
          final book = books[index];
          return SizedBox(
            width: AppSizes.exploreTrendingCardWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppBorderRadius.medium.value,
                  ),
                  child: SizedBox(
                    width: AppSizes.exploreTrendingCardWidth,
                    height: AppSizes.exploreTrendingCoverHeight,
                    child: book.coverUrl == null
                        ? _coverPlaceholder(theme)
                        : CachedNetworkImage(
                            imageUrl: book.coverUrl!,
                            fit: BoxFit.cover,
                            placeholder: (_, _) => CustomContainer(
                              model: CustomContainerModel(
                                color:
                                    theme.colorScheme.surfaceContainerHighest,
                                alignment: Alignment.center,
                                child: CustomLoading(
                                  model: CustomLoadingModel(
                                    size: AppLoadingSize.medium.value,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            errorWidget: (_, _, _) => _coverPlaceholder(theme),
                          ),
                  ),
                ),
                SizedBox(height: AppSpacing.small.value),
                CustomText(
                  model: CustomTextModel(
                    text: book.title,
                    maxLines: AppSizes.exploreBookTitleMaxLines,
                    overflow: TextOverflow.ellipsis,
                    fontSize: AppFontSize.small.value,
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
                    fontSize: AppFontSize.tiny.value,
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
          );
        },
      ),
    );
  }

  Widget _coverPlaceholder(ThemeData theme) => CustomContainer(
    model: CustomContainerModel(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book,
          size: AppSizes.exploreTrendingPlaceholderIconSize,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}

class _TrendingLoading extends StatelessWidget {
  const _TrendingLoading();

  @override
  Widget build(BuildContext context) => SizedBox(
    height: AppSizes.exploreTrendingCoverHeight,
    child: Center(
      child: CustomLoading(
        model: CustomLoadingModel(
          size: AppLoadingSize.medium.value,
          color: AppColors.primary,
        ),
      ),
    ),
  );
}

class _ExploreMessage extends StatelessWidget {
  const _ExploreMessage({required this.message, this.retry});

  final String message;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.all(AppSpacing.large.value),
      child: Column(
        children: [
          CustomText(
            model: CustomTextModel(
              text: message,
              textAlign: TextAlign.center,
              fontSize: AppFontSize.medium.value,
              color: theme.colorScheme.onSurface,
            ),
          ),
          if (retry != null) ...[
            SizedBox(height: AppSpacing.small.value),
            TextButton(
              onPressed: retry,
              child: CustomText(
                model: CustomTextModel(
                  text: AppStrings.profileRetry,
                  fontSize: AppFontSize.small.value,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
