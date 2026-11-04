import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/horizontal_filter_chips.dart';
import '../../../../common/widgets/status_message.dart';
import '../../domain/models/trending_period.dart';
import '../cubit/explore_cubit.dart';
import 'explore_trending_books.dart';

class ExploreTrendingSection extends StatelessWidget {
  const ExploreTrendingSection({super.key, required this.onBookSelected});

  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExploreCubit, ExploreState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HorizontalFilterChips<TrendingPeriod>(
            options: TrendingPeriod.values,
            selectedOption: state.trendingPeriod,
            labelBuilder: _trendingFilterLabel,
            onSelected: context.read<ExploreCubit>().selectTrendingPeriod,
            selectedBackgroundColor: AppColors.primary,
            unselectedBackgroundColor: AppColors.softSage,
            selectedTextColor: AppColors.white,
            unselectedTextColor: AppColors.primary,
            fontSize: AppFontSize.medium,
            chipPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.medium.value,
              vertical: AppSpacing.small.value,
            ),
            scrollPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.large.value,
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
            ExploreStatus.loading => SizedBox(
              height: AppSizes.exploreTrendingCoverHeight,
              child: Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.medium.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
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
