import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/reading_goal_editor.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class ReadingGoalSetupPage extends StatelessWidget {
  const ReadingGoalSetupPage({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingCompleted) onCompleted();
      },
      builder: (context, state) {
        final isGoalValid = state.hasValidAnnualGoalInput;
        final isLoading = state is OnboardingLoading;

        return CustomScaffold(
          backgroundColor: AppColors.background,
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              showBackButton: true,
              backgroundColor: AppColors.background,
            ),
          ),
          body: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.large.value,
                  AppSpacing.small.value,
                  AppSpacing.large.value,
                  AppSpacing.large.value +
                      MediaQuery.viewPaddingOf(context).bottom,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSizes.authFormMaxWidth,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.medium.value,
                      children: [
                        CustomContainer(
                          model: CustomContainerModel(
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.small.value,
                              vertical: AppSpacing.tiny.value,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.softSage,
                              borderRadius: BorderRadius.circular(
                                AppBorderRadius.circular.value,
                              ),
                            ),
                            child: CustomText(
                              model: CustomTextModel(
                                text: AppStrings.readingGoalStepLabel,
                                fontSize: AppFontSize.small.value,
                                fontWeight: AppFontWeight.bold.value,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text: AppStrings.readingGoalWelcome,
                            textAlign: TextAlign.center,
                            fontSize: AppFontSize.extraLarge.value,
                            fontWeight: AppFontWeight.bold.value,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text: AppStrings.onboardingReadingGoalDescription,
                            textAlign: TextAlign.center,
                            fontSize: AppFontSize.medium.value,
                            color: colorScheme.onSurface.withValues(
                              alpha: AppOpacity.muted.value,
                            ),
                          ),
                        ),
                        ReadingGoalEditor(
                          input: state.annualReadingGoalInput,
                          inputRevision: state.annualGoalInputRevision,
                          goal: state.annualReadingGoal,
                          isValid: isGoalValid,
                          onInputChanged: context
                              .read<OnboardingCubit>()
                              .updateAnnualReadingGoalInput,
                          onGoalSelected: context
                              .read<OnboardingCubit>()
                              .chooseAnnualReadingGoal,
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text: AppStrings.readingGoalCanChangeLater,
                            textAlign: TextAlign.center,
                            fontSize: AppFontSize.small.value,
                            color: AppColors.warmGray,
                          ),
                        ),
                        CustomButton(
                          model: CustomButtonModel(
                            text: AppStrings.readingGoalContinue,
                            icon: CupertinoIcons.arrow_right,
                            height: AppSizes.buttonHeight,
                            isExpanded: true,
                            isLoading: isLoading,
                            backgroundColor: colorScheme.primary,
                            foregroundColor: colorScheme.onPrimary,
                            onPressed: isGoalValid && !isLoading
                                ? () => context
                                      .read<OnboardingCubit>()
                                      .getStarted()
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
