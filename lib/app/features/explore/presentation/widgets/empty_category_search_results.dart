import 'package:flutter/material.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';
import '../cubit/explore_state.dart';

class EmptyCategorySearchResults extends StatelessWidget {
  const EmptyCategorySearchResults({
    super.key,
    required this.view,
    required this.onLoadMore,
  });

  final EmptyCategorySearchView view;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) => <EmptyCategorySearchView, Widget>{
    EmptyCategorySearchView.empty: const StatusMessage(
      message: AppStrings.exploreSearchEmpty,
    ),
    EmptyCategorySearchView.failure: StatusMessage(
      message: AppStrings.exploreCategoryBooksFailed,
      onRetry: onLoadMore,
    ),
    EmptyCategorySearchView.loading: _EmptyCategorySearchLoader(
      onLoadMore: onLoadMore,
    ),
  }[view]!;
}

class _EmptyCategorySearchLoader extends StatelessWidget {
  const _EmptyCategorySearchLoader({required this.onLoadMore});

  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => onLoadMore());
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
