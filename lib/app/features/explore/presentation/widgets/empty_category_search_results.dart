import 'package:flutter/material.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import '../cubit/explore_cubit.dart';

class EmptyCategorySearchResults extends StatelessWidget {
  const EmptyCategorySearchResults({
    super.key,
    required this.view,
    required this.onLoadMore,
  });

  final EmptyCategorySearchView view;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    return <EmptyCategorySearchView, Widget>{
      EmptyCategorySearchView.empty: const StatusMessage(
        message: AppStrings.exploreSearchEmpty,
      ),
      EmptyCategorySearchView.loading: Center(
        child: CustomLoading(
          model: CustomLoadingModel(
            size: AppLoadingSize.medium.value,
            color: AppColors.primary,
          ),
        ),
      ),
      EmptyCategorySearchView.failure: StatusMessage(
        message: AppStrings.exploreCategoryBooksFailed,
        onRetry: onLoadMore,
      ),
    }[view]!;
  }
}
