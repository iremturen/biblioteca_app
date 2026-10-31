import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/reading_goal_constants.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import 'reading_goal_editor.dart';

class ReadingGoalDialog extends StatefulWidget {
  const ReadingGoalDialog._({required this.goal});

  final int goal;

  static Future<int?> show(BuildContext context, {required int goal}) {
    return showDialog<int>(
      context: context,
      builder: (_) => ReadingGoalDialog._(goal: goal),
    );
  }

  @override
  State<ReadingGoalDialog> createState() => _ReadingGoalDialogState();
}

class _ReadingGoalDialogState extends State<ReadingGoalDialog> {
  late int _goal = widget.goal;
  late String _input = '${widget.goal}';
  var _revision = 0;

  bool get _isValid {
    final value = int.tryParse(_input);
    return value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
  }

  void _selectGoal(int value) {
    final goal = value
        .clamp(
          ReadingGoalConstants.minimumAnnualBookGoal,
          ReadingGoalConstants.maximumAnnualBookGoal,
        )
        .toInt();
    setState(() {
      _goal = goal;
      _input = '$goal';
      _revision++;
    });
  }

  void _updateInput(String input) {
    final value = int.tryParse(input);
    final isValid =
        value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
    setState(() {
      _input = input;
      if (isValid) _goal = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
      child: SingleChildScrollView(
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
                  text: AppStrings.profileReadingGoalDialogTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.charcoal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.small.value),
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.onboardingReadingGoalDescription,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.warmGray,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.medium.value),
              ReadingGoalEditor(
                input: _input,
                inputRevision: _revision,
                goal: _goal,
                isValid: _isValid,
                decorated: false,
                onInputChanged: _updateInput,
                onGoalSelected: _selectGoal,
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
                    child: FilledButton(
                      onPressed: _isValid
                          ? () => Navigator.of(context).pop(_goal)
                          : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        backgroundColor: AppColors.terracotta,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const CustomText(
                        model: CustomTextModel(text: AppStrings.profileSave),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
