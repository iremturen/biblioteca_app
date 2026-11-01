import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/review_cubit.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';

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
        child: CustomContainer(
          model: CustomContainerModel(
            constraints: const BoxConstraints(
              maxWidth: AppSizes.dialogMaxWidth,
            ),
            padding: EdgeInsets.all(AppSpacing.large.value),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                AppBorderRadius.extraLarge.value,
              ),
              border: Border.all(
                color: AppColors.borderGray.withValues(
                  alpha: AppOpacity.strong.value,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.charcoal.withValues(
                    alpha: AppOpacity.subtle.value,
                  ),
                  blurRadius: AppSpacing.large.value,
                  offset: Offset(0, AppSpacing.compact.value),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Spacer(),
                      CustomIcon(
                        model: CustomIconModel(
                          icon: Icons.close_rounded,
                          tooltip: AppStrings.libraryProgressCancel,
                          color: AppColors.warmGray,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ],
                  ),
                  CustomText(
                    model: CustomTextModel(
                      text: AppStrings.libraryRatingTitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.warmGray,
                        fontWeight: AppFontWeight.medium.value,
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
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.charcoal,
                            fontWeight: AppFontWeight.bold.value,
                          ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.medium.value),
                  CustomContainer(
                    model: CustomContainerModel(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.small.value,
                        vertical: AppSpacing.tiny.value,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(
                          AppBorderRadius.extraLarge.value,
                        ),
                        border: Border.all(color: AppColors.borderGray),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.charcoal.withValues(
                              alpha: AppOpacity.subtle.value,
                            ),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          for (var star = 1; star <= 5; star++)
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: IconButton(
                                  tooltip: '$star',
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints.tightFor(
                                    width: AppSizes.ratingStarSize,
                                    height: AppSizes.ratingStarSize,
                                  ),
                                  onPressed: () => cubit.selectRating(star),
                                  icon: Icon(
                                    star <= state.selectedRating
                                        ? Icons.star_rounded
                                        : Icons.star_outline_rounded,
                                    color: star <= state.selectedRating
                                        ? AppColors.mustardGold
                                        : AppColors.warmGray,
                                    size: AppSizes.ratingStarSize,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.small.value),
                  AnimatedSwitcher(
                    duration: const Duration(
                      milliseconds: AppSizes.ratingAnimationMilliseconds,
                    ),
                    child: CustomText(
                      key: ValueKey(state.selectedRating),
                      model: CustomTextModel(
                        text: state.selectedRating == 0
                            ? AppStrings.libraryRatingPrompt
                            : AppStrings.ratingOutOfFiveSpaced.replaceAll(
                                '{rating}',
                                '${state.selectedRating}',
                              ),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: state.selectedRating == 0
                              ? AppColors.warmGray
                              : AppColors.primary,
                          fontWeight: AppFontWeight.medium.value,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.large.value),
                  Row(
                    spacing: AppSpacing.small.value,
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size.fromHeight(
                              AppLoadingSize.large.value,
                            ),
                            foregroundColor: AppColors.charcoal,
                            side: const BorderSide(color: AppColors.borderGray),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppBorderRadius.large.value,
                              ),
                            ),
                          ),
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: CustomText(
                              model: CustomTextModel(
                                text: AppStrings.libraryProgressCancel,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: FilledButton(
                          onPressed: state.selectedRating == 0
                              ? null
                              : () => Navigator.of(
                                  context,
                                ).pop(state.selectedRating),
                          style: FilledButton.styleFrom(
                            minimumSize: Size.fromHeight(
                              AppLoadingSize.large.value,
                            ),
                            backgroundColor: AppColors.terracotta,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppBorderRadius.large.value,
                              ),
                            ),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomIcon(
                                  model: CustomIconModel(
                                    icon: Icons.check_rounded,
                                    size: AppFontSize.medium.value,
                                  ),
                                ),
                                SizedBox(width: AppSpacing.small.value),
                                const CustomText(
                                  model: CustomTextModel(
                                    text: AppStrings.libraryRatingSave,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
