import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_opacity.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import 'app_dialog_actions.dart';
import 'app_dialog_shell.dart';
import 'custom_header.dart';

class BookRatingDialog extends StatelessWidget {
  const BookRatingDialog({
    super.key,
    required this.bookTitle,
    required this.confirmAction,
    this.rating,
  });

  final String bookTitle;
  final VoidCallback? Function(int rating, VoidCallback action) confirmAction;
  final int? rating;

  static VoidCallback? _alwaysConfirm(int rating, VoidCallback action) =>
      action;

  static Future<int?> show(
    BuildContext context, {
    required String bookTitle,
    VoidCallback? Function(int rating, VoidCallback action) confirmAction =
        _alwaysConfirm,
    int? rating,
  }) => showDialog<int>(
    context: context,
    builder: (_) => BookRatingDialog(
      bookTitle: bookTitle,
      rating: rating,
      confirmAction: confirmAction,
    ),
  );

  @override
  Widget build(BuildContext context) {
    var selectedRating = rating ?? 0;
    return StatefulBuilder(
      builder: (context, setState) => AppDialogShell(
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
                  for (var star = 1; star <= AppSizes.ratingStarCount; star++)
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
                          onPressed: () =>
                              setState(() => selectedRating = star),
                          icon: Icon(
                            star <= selectedRating
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: star <= selectedRating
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
              key: ValueKey(selectedRating),
              model: CustomTextModel(
                text: selectedRating == 0
                    ? AppStrings.libraryRatingPrompt
                    : AppStrings.ratingOutOfFiveSpaced.replaceAll(
                        '{rating}',
                        '$selectedRating',
                      ),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: selectedRating == 0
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
            confirmContent: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.small.value,
                children: [
                  const CustomIcon(
                    model: CustomIconModel(icon: Icons.check_rounded),
                  ),
                  const CustomText(
                    model: CustomTextModel(text: AppStrings.libraryRatingSave),
                  ),
                ],
              ),
            ),
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: confirmAction(
              selectedRating,
              () => Navigator.of(context).pop(selectedRating),
            ),
          ),
        ],
      ),
    );
  }
}
