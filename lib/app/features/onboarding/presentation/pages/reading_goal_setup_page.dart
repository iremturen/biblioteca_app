part of '../onboarding_presentation_imports.dart';

class ReadingGoalSetupPage extends StatelessWidget {
  const ReadingGoalSetupPage({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listenWhen: (_, current) =>
          context.read<OnboardingCubit>().isCompletedState(current),
      listener: (_, _) => onCompleted(),
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();

        return CustomScaffold(
          backgroundColor: AppColors.background,
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              leading: CustomAppBarBackButton(),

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
                          model: CustomChipModel(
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
                      ),
                      CustomHeader(
                        model: CustomHeaderModel(
                          title: AppStrings.readingGoalWelcome,
                          subtitle: AppStrings.onboardingReadingGoalDescription,
                          alignment: TextAlign.center,
                          titleFontSize: AppFontSize.extraLarge.value,
                          titleFontWeight: AppFontWeight.bold.value,
                          subtitleFontSize: AppFontSize.medium.value,
                          spacing: AppSpacing.small.value,
                        ),
                      ),
                      OnboardingReadingGoalCard(
                        input: state.annualReadingGoalInput,
                        inputRevision: state.annualGoalInputRevision,
                        isValid: cubit.hasValidAnnualGoalInput,
                        canDecrease: cubit.canDecreaseAnnualGoal,
                        canIncrease: cubit.canIncreaseAnnualGoal,
                        onInputChanged: cubit.updateAnnualReadingGoalInput,
                        onDecrease: cubit.decreaseAnnualReadingGoal,
                        onIncrease: cubit.increaseAnnualReadingGoal,
                      ),
                      ReadingGoalSetupFooter(
                        isLoading: cubit.isLoading,
                        onContinue: cubit.continueAction,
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
