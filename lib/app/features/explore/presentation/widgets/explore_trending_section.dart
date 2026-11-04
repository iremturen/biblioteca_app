import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_cover.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../../common/widgets/status_message.dart';
import '../../domain/models/trending_period.dart';
import '../cubit/explore_cubit.dart';

class ExploreTrendingSection extends StatelessWidget {
  const ExploreTrendingSection({super.key, required this.onBookSelected});

  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExploreCubit, ExploreState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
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

//notum:neden listview ve seperator
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.exploreTrendingSectionHeight,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.medium.value),
        itemBuilder: (context, index) => ExploreTrendingBookCard(
          book: books[index],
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
    required this.onTap,
  });

  final BookSummary book;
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
            BookCover(
              imageUrl: book.coverUrl,
              width: AppSizes.exploreTrendingCardWidth,
              height: AppSizes.exploreTrendingCoverHeight,
              borderRadius: AppBorderRadius.medium.value,
              icon: Icons.menu_book,
              iconSize: AppSizes.bookCoverPlaceholderIconSize,
              showLoadingIndicator: true,
              loadingSize: AppLoadingSize.medium.value,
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
