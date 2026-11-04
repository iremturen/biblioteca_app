import 'package:flutter/material.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';

class EmptyCategorySearchResults extends StatelessWidget {
  const EmptyCategorySearchResults({
    super.key,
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
