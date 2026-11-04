import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_opacity.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/app_dialog_actions.dart';
import '../../../../common/widgets/app_dialog_shell.dart';
import '../../../../common/widgets/custom_header.dart';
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
      return AppDialogShell(
        children: [
          CustomHeader(
            title: AppStrings.libraryRatingTitle,
            subtitle: bookTitle,
            alignment: TextAlign.center,
            titleFontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
            titleFontWeight: AppFontWeight.medium.value,
            titleColor: AppColors.warmGray,
            subtitleFontSize: Theme.of(
              context,
            ).textTheme.headlineSmall?.fontSize,
            subtitleFontWeight: AppFontWeight.bold.value,
            subtitleColor: AppColors.charcoal,
            spacing: AppSpacing.small.value,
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
          AppDialogActions(
            cancelLabel: AppStrings.libraryProgressCancel,
            confirmLabel: AppStrings.libraryRatingSave,
            confirmIcon: Icons.check_rounded,
            confirmEnabled: state.selectedRating > 0,
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () => Navigator.of(context).pop(state.selectedRating),
          ),
        ],
      );
    },
  );
}
