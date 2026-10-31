import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/review_cubit.dart';

class BookRatingDialog extends StatelessWidget {
  const BookRatingDialog._({required this.bookTitle});

  final String bookTitle;

  static Future<int?> show(
    BuildContext context, {
    required String bookTitle,
    int? rating,
  }) async {
    final cubit = context.read<ReviewCubit>();
    cubit.beginRating(rating);
    try {
      return await showDialog<int>(
        context: context,
        builder: (_) => BookRatingDialog._(bookTitle: bookTitle),
      );
    } finally {
      cubit.clearDialog();
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<ReviewCubit, ReviewState>(
    builder: (context, state) {
      final cubit = context.read<ReviewCubit>();
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 380),
          padding: EdgeInsets.all(AppSpacing.large.value),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.borderGray.withValues(alpha: 0.8),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.charcoal.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Spacer(),
                  IconButton(
                    tooltip: AppStrings.libraryProgressCancel,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: AppColors.warmGray,
                  ),
                ],
              ),
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.libraryRatingTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.warmGray,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.small.value),
              CustomText(
                model: CustomTextModel(
                  text: bookTitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.charcoal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.medium.value),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.small.value,
                  vertical: AppSpacing.tiny.value,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderGray),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.charcoal.withValues(alpha: 0.07),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var star = 1; star <= 5; star++)
                      IconButton(
                        tooltip: '$star',
                        visualDensity: VisualDensity.compact,
                        onPressed: () => cubit.selectRating(star),
                        icon: Icon(
                          star <= state.selectedRating
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: star <= state.selectedRating
                              ? AppColors.mustardGold
                              : AppColors.warmGray,
                          size: 34,
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: AppSpacing.small.value),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: CustomText(
                  key: ValueKey(state.selectedRating),
                  model: CustomTextModel(
                    text: state.selectedRating == 0
                        ? AppStrings.libraryRatingPrompt
                        : '${state.selectedRating} / 5',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: state.selectedRating == 0
                          ? AppColors.warmGray
                          : AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.large.value),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        foregroundColor: AppColors.charcoal,
                        side: const BorderSide(color: AppColors.borderGray),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const CustomText(
                        model: CustomTextModel(
                          text: AppStrings.libraryProgressCancel,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.small.value),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: state.selectedRating == 0
                          ? null
                          : () =>
                                Navigator.of(context).pop(state.selectedRating),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        backgroundColor: AppColors.terracotta,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const CustomText(
                        model: CustomTextModel(
                          text: AppStrings.libraryRatingSave,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
