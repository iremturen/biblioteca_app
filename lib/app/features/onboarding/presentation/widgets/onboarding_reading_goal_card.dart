import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_opacity.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/reading_goal_editor.dart';

class OnboardingReadingGoalCard extends StatelessWidget {
  const OnboardingReadingGoalCard({
    super.key,
    required this.input,
    required this.inputRevision,
    required this.goal,
    required this.isValid,
    required this.onInputChanged,
    required this.onGoalSelected,
  });

  final String input;
  final int inputRevision;
  final int goal;
  final bool isValid;
  final ValueChanged<String> onInputChanged;
  final ValueChanged<int> onGoalSelected;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.medium.value,
        AppSpacing.large.value,
        AppSpacing.medium.value,
        AppSpacing.medium.value,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        border: Border.all(color: AppColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: AppOpacity.subtle.value),
            blurRadius: AppSpacing.large.value,
            offset: Offset(0, AppSpacing.compact.value),
          ),
        ],
      ),
      child: ReadingGoalEditor(
        input: input,
        inputRevision: inputRevision,
        goal: goal,
        isValid: isValid,
        onInputChanged: onInputChanged,
        onGoalSelected: onGoalSelected,
      ),
    ),
  );
}
