import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_assets.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingCompleted) onCompleted();
      },
      builder: (context, state) {
        return CustomScaffold(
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
                    child: Column(
                      spacing: AppSpacing.extraLarge.value,
                      mainAxisAlignment: MainAxisAlignment.center,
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
                        CustomText(
                          model: CustomTextModel(
                            spans: [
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
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineMedium,
                            fontSize: AppFontSize.extraLarge.value,
                            fontWeight: AppFontWeight.bold.value,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text: AppStrings.onboardingSubtitle,
                            textAlign: TextAlign.center,
                            fontSize: AppFontSize.medium.value,
                            height: AppSizes.onboardingSubtitleLineHeight,
                            color: colorScheme.onSurface.withValues(
                              alpha: AppOpacity.muted.value,
                            ),
                          ),
                        ),
                        CustomButton(
                          model: CustomButtonModel(
                            text: AppStrings.getStarted,
                            height: AppSizes.buttonHeight,
                            isExpanded: true,
                            isLoading: state is OnboardingLoading,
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
                );
              },
            ),
          ),
        );
      },
    );
  }
}
