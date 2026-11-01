import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'goal_book_illustration.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_loading_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_field_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

/// Yıllık hedef değerini yazma veya artırıp azaltma ile düzenletir.
class ReadingGoalEditor extends StatelessWidget {
  final String input;
  final int inputRevision;
  final int goal;
  final bool isValid;
  final ValueChanged<String> onInputChanged;
  final ValueChanged<int> onGoalSelected;
  final bool decorated;

  const ReadingGoalEditor({
    super.key,
    required this.input,
    required this.inputRevision,
    required this.goal,
    required this.isValid,
    required this.onInputChanged,
    required this.onGoalSelected,
    this.decorated = true,
  });

  static final double _stepButtonSize = AppLoadingSize.large.value;
  static const double _numberFieldWidth = AppSizes.readingGoalFieldWidth;

  static OutlineInputBorder _numberBorder(BorderSide side) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
      borderSide: side,
    );
  }

  @override
  Widget build(BuildContext context) {
    final canDecrease = goal > ReadingGoalConstants.minimumAnnualBookGoal;
    final canIncrease = goal < ReadingGoalConstants.maximumAnnualBookGoal;
    final content = Column(
      spacing: AppSpacing.medium.value,
      children: [
        const GoalBookIllustration(),
        CustomText(
          model: CustomTextModel(
            text: AppStrings.readingGoalCardLabel,
            fontSize: AppFontSize.small.value,
            fontWeight: AppFontWeight.bold.value,
            color: AppColors.warmGray,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.small.value,
          children: [
            _GoalStepButton(
              icon: CupertinoIcons.minus,
              tooltip: AppStrings.decreaseReadingGoal,
              enabled: canDecrease,
              onPressed: () => onGoalSelected(goal - 1),
            ),
            SizedBox(
              width: _numberFieldWidth,
              child: CustomTextField(
                key: ValueKey(inputRevision),
                model: CustomTextFieldModel(
                  initialValue: input,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  textAlign: TextAlign.center,
                  maxLength: AppSizes.readingGoalFieldMaxLength,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: onInputChanged,
                  textAlignVertical: TextAlignVertical.center,
                  textStyle: TextStyle(
                    fontSize: AppSizes.readingGoalNumberFontSize,
                    fontWeight: AppFontWeight.bold.value,
                    color: AppColors.charcoal,
                    height: AppSizes.readingGoalNumberLineHeight,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.searchField,
                    counterText: '',
                    contentPadding: EdgeInsets.symmetric(
                      vertical: AppSpacing.small.value,
                    ),
                    border: _numberBorder(BorderSide.none),
                    enabledBorder: _numberBorder(BorderSide.none),
                    focusedBorder: _numberBorder(
                      const BorderSide(color: AppColors.primary),
                    ),
                  ),
                ),
              ),
            ),
            _GoalStepButton(
              icon: CupertinoIcons.plus,
              tooltip: AppStrings.increaseReadingGoal,
              enabled: canIncrease,
              onPressed: () => onGoalSelected(goal + 1),
            ),
          ],
        ),
        CustomText(
          model: CustomTextModel(
            text: AppStrings.onboardingReadingGoalBooks,
            fontSize: AppFontSize.medium.value,
            color: AppColors.warmGray,
          ),
        ),
        if (!isValid) ...[
          SizedBox(height: AppSpacing.small.value),
          CustomText(
            model: CustomTextModel(
              text: AppStrings.readingGoalInvalid,
              textAlign: TextAlign.center,
              fontSize: AppFontSize.small.value,
              color: AppColors.terracotta,
            ),
          ),
        ],
      ],
    );

    if (!decorated) return content;

    return CustomContainer(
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
              color: AppColors.primary.withValues(
                alpha: AppOpacity.subtle.value,
              ),
              blurRadius: AppSpacing.large.value,
              offset: Offset(0, AppSpacing.compact.value),
            ),
          ],
        ),
        child: content,
      ),
    );
  }
}

class _GoalStepButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final bool enabled;
  final VoidCallback onPressed;

  const _GoalStepButton({
    required this.icon,
    required this.tooltip,
    required this.enabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: enabled ? onPressed : null,
        child: CustomContainer(
          model: CustomContainerModel(
            width: ReadingGoalEditor._stepButtonSize,
            height: ReadingGoalEditor._stepButtonSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: enabled ? AppColors.softSage : AppColors.searchField,
              shape: BoxShape.circle,
            ),
            child: CustomIcon(
              model: CustomIconModel(
                icon: icon,
                size: AppFontSize.large.value,
                color: enabled ? AppColors.primary : AppColors.warmGray,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
