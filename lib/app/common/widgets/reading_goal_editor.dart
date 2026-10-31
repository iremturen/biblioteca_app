import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/reading_goal_constants.dart';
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

class ReadingGoalEditor extends StatelessWidget {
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

  final String input;
  final int inputRevision;
  final int goal;
  final bool isValid;
  final ValueChanged<String> onInputChanged;
  final ValueChanged<int> onGoalSelected;
  final bool decorated;

  static const double _bookWidth = 54;
  static const double _bookHeight = 72;
  static const double _stepButtonSize = 48;
  static const double _numberFieldWidth = 112;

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
      children: [
        const _GoalBook(),
        SizedBox(height: AppSpacing.medium.value),
        CustomText(
          model: CustomTextModel(
            text: AppStrings.readingGoalCardLabel,
            fontSize: AppFontSize.small.value,
            fontWeight: AppFontWeight.bold.value,
            color: AppColors.warmGray,
          ),
        ),
        SizedBox(height: AppSpacing.small.value),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _GoalStepButton(
              icon: CupertinoIcons.minus,
              tooltip: AppStrings.decreaseReadingGoal,
              enabled: canDecrease,
              onPressed: () => onGoalSelected(goal - 1),
            ),
            SizedBox(width: AppSpacing.small.value),
            SizedBox(
              width: _numberFieldWidth,
              child: CustomTextField(
                key: ValueKey(inputRevision),
                model: CustomTextFieldModel(
                  initialValue: input,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  textAlign: TextAlign.center,
                  maxLength: 3,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: onInputChanged,
                  textAlignVertical: TextAlignVertical.center,
                  textStyle: TextStyle(
                    fontSize: AppSizes.readingGoalNumberFontSize,
                    fontWeight: AppFontWeight.bold.value,
                    color: AppColors.charcoal,
                    height: 1.1,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.searchField,
                    counterText: '',
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: _numberBorder(BorderSide.none),
                    enabledBorder: _numberBorder(BorderSide.none),
                    focusedBorder: _numberBorder(
                      const BorderSide(color: AppColors.primary),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: AppSpacing.small.value),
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
              color: AppColors.primary.withValues(alpha: 0.06),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: content,
      ),
    );
  }
}

class _GoalBook extends StatelessWidget {
  const _GoalBook();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ReadingGoalEditor._bookWidth + AppSpacing.medium.value,
      height: ReadingGoalEditor._bookHeight,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 0,
            bottom: 4,
            child: Transform.rotate(
              angle: -0.14,
              child: CustomContainer(
                model: CustomContainerModel(
                  width: ReadingGoalEditor._bookWidth - 8,
                  height: ReadingGoalEditor._bookHeight - 10,
                  decoration: BoxDecoration(
                    color: AppColors.softSage,
                    borderRadius: BorderRadius.circular(
                      AppBorderRadius.medium.value,
                    ),
                  ),
                ),
              ),
            ),
          ),
          CustomContainer(
            model: CustomContainerModel(
              width: ReadingGoalEditor._bookWidth,
              height: ReadingGoalEditor._bookHeight,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.medium.value,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.22),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: CustomContainer(
                      model: CustomContainerModel(
                        width: 7,
                        decoration: BoxDecoration(
                          color: AppColors.welcomeDeepGreen,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: CustomContainer(
                        model: CustomContainerModel(
                          width: 8,
                          height: 22,
                          decoration: BoxDecoration(
                            color: AppColors.mustardGold,
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalStepButton extends StatelessWidget {
  const _GoalStepButton({
    required this.icon,
    required this.tooltip,
    required this.enabled,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final bool enabled;
  final VoidCallback onPressed;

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
