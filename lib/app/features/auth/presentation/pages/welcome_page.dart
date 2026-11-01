import 'package:flutter/material.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_font_family.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../widgets/welcome_actions.dart';
import '../widgets/welcome_illustration.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({
    super.key,
    required this.onSignUp,
    required this.onSignIn,
  });

  final VoidCallback onSignUp;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final termsStyle = TextStyle(
      color: colorScheme.onSurface.withValues(
        alpha: AppSizes.welcomeTermsOpacity,
      ),
    );
    final linkStyle = termsStyle.copyWith(
      decoration: TextDecoration.underline,
      color: colorScheme.primary,
      decorationColor: colorScheme.primary,
    );

    return CustomScaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final illustrationHeight =
                (constraints.maxWidth * AppSizes.welcomeIllustrationWidthFactor)
                    .clamp(
                      AppSizes.welcomeIllustrationMinHeight,
                      AppSizes.welcomeIllustrationMaxHeight,
                    )
                    .toDouble();

            return CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.large.value,
                      AppSpacing.extraSmall.value,
                      AppSpacing.large.value,
                      AppSpacing.medium.value,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSizes.welcomeContentMaxWidth,
                        ),
                        child: Column(
                          spacing: AppSpacing.compact.value,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            WelcomeIllustration(height: illustrationHeight),
                            CustomText(
                              model: CustomTextModel(
                                text: AppStrings.welcomeTitle,
                                textAlign: TextAlign.center,
                                fontSize: AppSizes.welcomeBrandDisplayFontSize,
                                fontWeight: AppFontWeight.bold.value,
                                style: const TextStyle(
                                  fontFamily: AppFontFamily.heading,
                                  fontStyle: FontStyle.italic,
                                ),
                                color: AppColors.primary,
                              ),
                            ),
                            CustomText(
                              model: CustomTextModel(
                                text: AppStrings.welcomeHeadline,
                                textAlign: TextAlign.center,
                                fontSize: AppFontSize.extraLarge.value,
                                fontWeight: AppFontWeight.bold.value,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            CustomText(
                              model: CustomTextModel(
                                text: AppStrings.welcomeSubtitle,
                                textAlign: TextAlign.center,
                                fontSize: AppFontSize.medium.value,
                                color: colorScheme.onSurface.withValues(
                                  alpha: AppOpacity.muted.value,
                                ),
                              ),
                            ),
                            WelcomeActions(
                              onSignUp: onSignUp,
                              onSignIn: onSignIn,
                            ),
                            const Spacer(),
                            CustomText(
                              model: CustomTextModel(
                                spans: [
                                  const TextSpan(
                                    text: AppStrings.welcomeTermsPrefix,
                                  ),
                                  TextSpan(
                                    text: AppStrings.welcomeTerms,
                                    style: linkStyle,
                                  ),
                                  const TextSpan(
                                    text: AppStrings.welcomeTermsJoin,
                                  ),
                                  TextSpan(
                                    text: AppStrings.welcomePrivacy,
                                    style: linkStyle,
                                  ),
                                  const TextSpan(
                                    text: AppStrings.welcomeTermsSuffix,
                                  ),
                                ],
                                textAlign: TextAlign.center,
                                fontSize: AppFontSize.small.value,
                                height: AppSizes.onboardingSubtitleLineHeight,
                                style: termsStyle,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
