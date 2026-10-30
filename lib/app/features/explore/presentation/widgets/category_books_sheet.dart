import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
import '../../../../common/widgets/book_list_card.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../cubit/explore_cubit.dart';

class CategoryBooksSheet extends StatelessWidget {
  const CategoryBooksSheet({
    super.key,
    required this.title,
    required this.subjectKeys,
    required this.onBookSelected,
  });

  final String title;
  final List<String> subjectKeys;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FractionallySizedBox(
      heightFactor: AppSizes.exploreCategorySheetHeightFactor,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(AppSpacing.medium.value),
            child: Row(
              children: [
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text: title,
                      fontSize: AppFontSize.large.value,
                      fontWeight: AppFontWeight.bold.value,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const CustomIcon(
                    model: CustomIconModel(
                      icon: Icons.close,
                      color: AppColors.charcoal,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<ExploreCubit, ExploreState>(
              builder: (context, state) => switch (state.categoryBooksStatus) {
                ExploreCategoryBooksStatus.initial ||
                ExploreCategoryBooksStatus.loading => Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(
                      size: AppLoadingSize.medium.value,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                ExploreCategoryBooksStatus.success => ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.medium.value,
                  ),
                  itemCount: state.categoryBooks.length,
                  itemBuilder: (context, index) => BookListCard(
                    book: state.categoryBooks[index],
                    onTap: () => onBookSelected(state.categoryBooks[index]),
                  ),
                ),
                ExploreCategoryBooksStatus.empty => const StatusMessage(
                  message: AppStrings.exploreCategoryBooksEmpty,
                ),
                ExploreCategoryBooksStatus.failure => StatusMessage(
                  message:
                      state.categoryBooksErrorMessage ??
                      AppStrings.exploreCategoryBooksFailed,
                  onRetry: () => context.read<ExploreCubit>().loadCategoryBooks(
                    subjectKeys,
                  ),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}
