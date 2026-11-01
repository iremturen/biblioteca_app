import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_loading_size.dart';
import '../../../core/constants/app_opacity.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../cubit/reading_goal_dialog_cubit.dart';
import 'reading_goal_editor.dart';

class ReadingGoalDialog extends StatelessWidget {
  const ReadingGoalDialog._();

  static Future<int?> show(BuildContext context, {required int goal}) {
    return showDialog<int>(
      context: context,
      builder: (_) => BlocProvider(
        create: (_) => ReadingGoalDialogCubit(goal),
        child: const ReadingGoalDialog._(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadingGoalDialogCubit, ReadingGoalDialogState>(
      builder: (context, state) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
        child: SingleChildScrollView(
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
                      text: AppStrings.profileReadingGoalDialogTitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.charcoal,
                            fontWeight: AppFontWeight.bold.value,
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
                    input: state.input,
                    inputRevision: state.inputRevision,
                    goal: state.goal,
                    isValid: state.isValid,
                    decorated: false,
                    onInputChanged: context
                        .read<ReadingGoalDialogCubit>()
                        .updateInput,
                    onGoalSelected: context
                        .read<ReadingGoalDialogCubit>()
                        .selectGoal,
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
                          child: const CustomText(
                            model: CustomTextModel(
                              text: AppStrings.libraryProgressCancel,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: FilledButton(
                          onPressed: state.isValid
                              ? () => Navigator.of(context).pop(state.goal)
                              : null,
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
                          child: const CustomText(
                            model: CustomTextModel(
                              text: AppStrings.profileSave,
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
      ),
    );
  }
}
