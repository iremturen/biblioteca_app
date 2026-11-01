import 'package:flutter/cupertino.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

/// Okuma hedefini artırıp azaltmak için kullanılan seçim kontrolüdür.
class AnnualReadingGoalPicker extends StatelessWidget {
  const AnnualReadingGoalPicker({
    super.key,
    required this.goal,
    required this.onDecrease,
    required this.onIncrease,
  });

  final int goal;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      model: CustomContainerModel(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.small.value,
          vertical: AppSpacing.tiny.value,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          border: Border.all(color: AppColors.borderGray),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomIcon(
              model: CustomIconModel(
                icon: CupertinoIcons.minus_circle,
                color: AppColors.terracotta,
                onPressed: onDecrease,
                tooltip: AppStrings.decreaseReadingGoal,
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(
                  model: CustomTextModel(
                    text: '$goal',
                    fontSize: AppFontSize.large.value,
                    fontWeight: FontWeight.bold,
                    color: AppColors.charcoal,
                  ),
                ),
                const CustomText(
                  model: CustomTextModel(
                    text: AppStrings.onboardingReadingGoalBooks,
                    color: AppColors.warmGray,
                  ),
                ),
              ],
            ),
            CustomIcon(
              model: CustomIconModel(
                icon: CupertinoIcons.plus_circle,
                color: AppColors.terracotta,
                onPressed: onIncrease,
                tooltip: AppStrings.increaseReadingGoal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
