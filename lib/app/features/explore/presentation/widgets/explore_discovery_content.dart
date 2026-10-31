import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/constants/device_size_constants.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/explore_category.dart';
import '../../domain/models/trending_period.dart';
import '../constants/explore_categories.dart';
import '../cubit/explore_cubit.dart';
import 'custom_category_card.dart';
import 'explore_popular_authors.dart';

class ExploreDiscoveryContent extends StatelessWidget {
  const ExploreDiscoveryContent({
    super.key,
    required this.onCategorySelected,
    required this.onBookSelected,
    required this.onAuthorSelected,
  });

  final ValueChanged<ExploreCategory> onCategorySelected;
  final ValueChanged<BookSummary> onBookSelected;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(
        top: AppSpacing.large.value,
        bottom:
            AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      children: [
        BlocBuilder<ExploreCubit, ExploreState>(
          builder: (context, state) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.large.value,
                ),
                child: Row(
                  spacing: AppSpacing.small.value,
                  children: [
                    for (final period in TrendingPeriod.values)
                      CustomChip(
                        label: _trendingFilterLabel(period),
                        fontSize: AppFontSize.medium,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.medium.value,
                          vertical: AppSpacing.small.value,
                        ),
                        backgroundColor: period == state.trendingPeriod
                            ? AppColors.primary
                            : AppColors.softSage,
                        textColor: period == state.trendingPeriod
                            ? AppColors.white
                            : AppColors.primary,
                        onTap: () => context
                            .read<ExploreCubit>()
                            .selectTrendingPeriod(period),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.large.value,
                  AppSpacing.medium.value,
                  AppSpacing.large.value,
                  AppSpacing.small.value,
                ),
                child: CustomText(
                  model: CustomTextModel(
                    text: _trendingTitle(state.trendingPeriod),
                    fontSize: AppFontSize.large.value,
                    fontWeight: AppFontWeight.bold.value,
                  ),
                ),
              ),
              switch (state.status) {
                ExploreStatus.initial ||
                ExploreStatus.loading => const ExploreTrendingLoading(),
                ExploreStatus.success => ExploreTrendingBooks(
                  books: state.trendingBooks,
                  onBookSelected: onBookSelected,
                ),
                ExploreStatus.empty => const StatusMessage(
                  message: AppStrings.exploreTrendingEmpty,
                ),
                ExploreStatus.failure => StatusMessage(
                  message:
                      state.errorMessage ??
                      FailureMessage.of(const NetworkFailure()),
                  onRetry: context.read<ExploreCubit>().load,
                ),
              },
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.large.value,
            AppSpacing.small.value,
            AppSpacing.large.value,
            AppSpacing.small.value,
          ),
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.explorePopularAuthorsTitle,
              fontSize: AppFontSize.large.value,
              fontWeight: AppFontWeight.bold.value,
            ),
          ),
        ),
        ExplorePopularAuthors(onAuthorSelected: onAuthorSelected),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.large.value,
            AppSpacing.medium.value,
            AppSpacing.large.value,
            AppSpacing.small.value,
          ),
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.exploreCategoriesTitle,
              fontSize: AppFontSize.large.value,
              fontWeight: AppFontWeight.bold.value,
            ),
          ),
        ),
        ExploreCategoryGrid(onCategorySelected: onCategorySelected),
      ],
    );
  }
}

class ExploreCategoryGrid extends StatelessWidget {
  const ExploreCategoryGrid({super.key, required this.onCategorySelected});

  final ValueChanged<ExploreCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns =
              constraints.maxWidth >= DeviceSizeConstants.wideLayoutBreakpoint
              ? DeviceSizeConstants.exploreGridWideColumnCount
              : constraints.maxWidth >=
                    DeviceSizeConstants.tabletWidthBreakpoint
              ? DeviceSizeConstants.exploreGridTabletColumnCount
              : DeviceSize.width(context) <
                    DeviceSizeConstants.compactWidthBreakpoint
              ? DeviceSizeConstants.exploreGridCompactColumnCount
              : DeviceSizeConstants.exploreGridPhoneColumnCount;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: exploreCategories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: AppSizes.exploreCategoryGridSpacing,
              mainAxisSpacing: AppSizes.exploreCategoryGridSpacing,
              childAspectRatio: AppSizes.exploreCategoryCardAspectRatio,
            ),
            itemBuilder: (context, index) {
              final category = exploreCategories[index];
              return CustomCategoryCard(
                title: exploreCategoryTitle(category.id),
                icon: _categoryIcons[category.id]!,
                backgroundColor: AppColors.terracotta,
                textColor: AppColors.white,
                onTap: () => onCategorySelected(category),
              );
            },
          );
        },
      ),
    );
  }
}

class ExploreTrendingBooks extends StatelessWidget {
  const ExploreTrendingBooks({
    super.key,
    required this.books,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final ValueChanged<BookSummary> onBookSelected;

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
        itemBuilder: (context, index) => ExploreTrendingBookCard(
          book: books[index],
          theme: theme,
          onTap: () => onBookSelected(books[index]),
        ),
      ),
    );
  }
}

class ExploreTrendingBookCard extends StatelessWidget {
  const ExploreTrendingBookCard({
    super.key,
    required this.book,
    required this.theme,
    required this.onTap,
  });

  final BookSummary book;
  final ThemeData theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.exploreTrendingCardWidth,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        child: Column(
          spacing: AppSpacing.tiny.value,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
              child: SizedBox(
                width: AppSizes.exploreTrendingCardWidth,
                height: AppSizes.exploreTrendingCoverHeight,
                child: ExploreTrendingCover(book: book, theme: theme),
              ),
            ),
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
      ),
    );
  }
}

class ExploreTrendingCover extends StatelessWidget {
  const ExploreTrendingCover({
    super.key,
    required this.book,
    required this.theme,
  });

  final BookSummary book;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (book.coverUrl == null) return _coverPlaceholder(theme);
    return CachedNetworkImage(
      imageUrl: book.coverUrl!,
      fit: BoxFit.cover,
      placeholder: (_, _) => CustomContainer(
        model: CustomContainerModel(
          color: theme.colorScheme.surfaceContainerHighest,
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

class ExploreTrendingLoading extends StatelessWidget {
  const ExploreTrendingLoading({super.key});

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

String _trendingTitle(TrendingPeriod period) => switch (period) {
  TrendingPeriod.trend => AppStrings.exploreTrendingTitle,
  TrendingPeriod.daily => AppStrings.exploreTrendingDailyTitle,
  TrendingPeriod.monthly => AppStrings.exploreTrendingMonthlyTitle,
  TrendingPeriod.yearly => AppStrings.exploreTrendingYearlyTitle,
};

String _trendingFilterLabel(TrendingPeriod period) => switch (period) {
  TrendingPeriod.trend => AppStrings.exploreTrendingFilterTrend,
  TrendingPeriod.daily => AppStrings.exploreTrendingFilterDaily,
  TrendingPeriod.monthly => AppStrings.exploreTrendingFilterMonthly,
  TrendingPeriod.yearly => AppStrings.exploreTrendingFilterYearly,
};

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
