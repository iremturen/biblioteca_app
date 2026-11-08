part of '../onboarding_presentation_imports.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listenWhen: (_, current) =>
          context.read<OnboardingCubit>().isCompletedState(current),
      listener: (_, _) => onCompleted(),
      builder: (context, _) => CustomScaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final animationHeight =
                  (constraints.maxHeight *
                          AppSizes.onboardingAnimationHeightFactor)
                      .clamp(
                        AppSizes.onboardingAnimationMinHeight,
                        AppSizes.onboardingAnimationMaxHeight,
                      );

              return SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.large.value),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight:
                        constraints.maxHeight - AppSpacing.large.value * 2,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpacing.extraLarge.value,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRect(
                          child: Align(
                            alignment: Alignment.topCenter,
                            heightFactor:
                                AppSizes.onboardingAnimationVisibleFactor,
                            child: Lottie.asset(
                              AppAssets.onboardingAnimation,
                              height: animationHeight,
                            ),
                          ),
                        ),
                        CustomHeader(
                          model: CustomHeaderModel(
                            title:
                                '${AppStrings.onboardingTitleBrand}${AppStrings.onboardingTitleSuffix}',
                            titleSpans: [
                              TextSpan(
                                text: AppStrings.onboardingTitleBrand,
                                style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const TextSpan(
                                text: AppStrings.onboardingTitleSuffix,
                              ),
                            ],
                            subtitle: AppStrings.onboardingSubtitle,
                            alignment: TextAlign.center,
                            titleFontSize: AppFontSize.extraLarge.value,
                            titleFontWeight: AppFontWeight.bold.value,
                            titleColor: colorScheme.onSurface,
                            titleStyle: Theme.of(
                              context,
                            ).textTheme.headlineMedium,
                            subtitleFontSize: AppFontSize.medium.value,
                            subtitleHeight:
                                AppSizes.onboardingSubtitleLineHeight,
                            subtitleColor: colorScheme.onSurface.withValues(
                              alpha: AppOpacity.muted.value,
                            ),
                            spacing: AppSpacing.small.value,
                          ),
                        ),
                        CustomButton(
                          model: CustomButtonModel(
                            text: AppStrings.getStarted,
                            height: AppSizes.buttonHeight,
                            isExpanded: true,
                            isLoading: context
                                .read<OnboardingCubit>()
                                .isLoading,
                            backgroundColor: colorScheme.primary,
                            foregroundColor: colorScheme.onPrimary,
                            textStyle: TextStyle(
                              fontSize: AppFontSize.medium.value,
                              fontWeight: AppFontWeight.medium.value,
                            ),
                            onPressed: () =>
                                context.read<OnboardingCubit>().getStarted(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
