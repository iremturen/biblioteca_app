import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../../common/widgets/custom_header.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import '../widgets/onboarding_reading_goal_card.dart';
import '../widgets/reading_goal_setup_footer.dart';

class ReadingGoalSetupPage extends StatelessWidget {
  const ReadingGoalSetupPage({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingCompleted) onCompleted();
      },
      builder: (context, state) {
        final isGoalValid = state.hasValidAnnualGoalInput;
        final isLoading = state is OnboardingLoading;
        final cubit = context.read<OnboardingCubit>();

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
            child: SingleChildScrollView(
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
                      Align(
                        alignment: Alignment.center,
                        child: CustomChip(
                          label: AppStrings.readingGoalStepLabel,
                          backgroundColor: AppColors.softSage,
                          textColor: AppColors.primary,
                          fontSize: AppFontSize.small,
                          fontWeight: AppFontWeight.bold,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.small.value,
                            vertical: AppSpacing.tiny.value,
                          ),
                        ),
                      ),
                      CustomHeader(
                        title: AppStrings.readingGoalWelcome,
                        subtitle: AppStrings.onboardingReadingGoalDescription,
                        alignment: TextAlign.center,
                        titleFontSize: AppFontSize.extraLarge.value,
                        titleFontWeight: AppFontWeight.bold.value,
                        subtitleFontSize: AppFontSize.medium.value,
                        spacing: AppSpacing.small.value,
                      ),
                      OnboardingReadingGoalCard(
                        input: state.annualReadingGoalInput,
                        inputRevision: state.annualGoalInputRevision,
                        goal: state.annualReadingGoal,
                        isValid: isGoalValid,
                        onInputChanged: cubit.updateAnnualReadingGoalInput,
                        onGoalSelected: cubit.chooseAnnualReadingGoal,
                      ),
                      ReadingGoalSetupFooter(
                        isLoading: isLoading,
                        onContinue: isGoalValid ? cubit.getStarted : null,
                      ),
                    ],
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
