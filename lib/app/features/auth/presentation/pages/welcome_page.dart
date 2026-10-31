import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_family.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_assets.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';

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
      color: colorScheme.onSurface.withValues(alpha: 0.58),
    );
    final linkStyle = termsStyle.copyWith(
      decoration: TextDecoration.underline,
      color: colorScheme.primary,
      decorationColor: colorScheme.primary,
    );

    return Scaffold(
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
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.pagePadding,
                      AppSizes.welcomeTopSpacing,
                      AppSizes.pagePadding,
                      AppSizes.welcomeBottomSpacing,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSizes.welcomeContentMaxWidth,
                        ),
                        child: Column(
                          spacing: AppSizes.spacingSmall,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: Alignment.topCenter,
                              heightFactor:
                                  AppSizes.welcomeIllustrationVisibleFactor,
                              child: SizedBox(
                                height: illustrationHeight,
                                child: Stack(
                                  alignment: Alignment.center,
                                  clipBehavior: Clip.none,
                                  children: [
                                    CustomContainer(
                                      model: CustomContainerModel(
                                        width:
                                            illustrationHeight *
                                            AppSizes
                                                .welcomeIllustrationCircleFactor,
                                        height:
                                            illustrationHeight *
                                            AppSizes
                                                .welcomeIllustrationCircleFactor,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: const LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [
                                              AppColors.softSage,
                                              AppColors.searchField,
                                            ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.primary
                                                  .withValues(
                                                    alpha: AppSizes
                                                        .welcomeArtShadowOpacity,
                                                  ),
                                              blurRadius:
                                                  AppSizes.welcomeArtShadowBlur,
                                              offset: const Offset(
                                                0,
                                                AppSizes.welcomeArtShadowOffset,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Image.asset(
                                      AppAssets.appIcon,
                                      width:
                                          illustrationHeight *
                                          AppSizes.welcomeTransparentLogoScale,
                                      height:
                                          illustrationHeight *
                                          AppSizes.welcomeTransparentLogoScale,
                                      fit: BoxFit.contain,
                                    ),
                                  ],
                                ),
                              ),
                            ),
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
                                fontSize: AppSizes.welcomeHeadlineFontSize,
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
                                  alpha: AppSizes.welcomeSubtitleOpacity,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppSizes.welcomeButtonsTopSpacing,
                              ),
                              child: Column(
                                spacing: AppSizes.spacingSmall,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CustomButton(
                                    model: CustomButtonModel(
                                      text: AppStrings.signUp,
                                      height: AppSizes.buttonHeight,
                                      isExpanded: true,
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.welcomeButtonRadius,
                                      ),
                                      backgroundColor: colorScheme.primary,
                                      foregroundColor: colorScheme.onPrimary,
                                      textStyle: TextStyle(
                                        fontSize: AppFontSize.medium.value,
                                        fontWeight: AppFontWeight.medium.value,
                                      ),
                                      onPressed: onSignUp,
                                    ),
                                  ),
                                  CustomButton(
                                    model: CustomButtonModel(
                                      text: AppStrings.signIn,
                                      height: AppSizes.buttonHeight,
                                      isExpanded: true,
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.welcomeButtonRadius,
                                      ),
                                      backgroundColor: AppColors.white,
                                      foregroundColor: colorScheme.primary,
                                      side: const BorderSide(
                                        color: AppColors.borderGray,
                                      ),
                                      textStyle: TextStyle(
                                        fontSize: AppFontSize.medium.value,
                                        fontWeight: AppFontWeight.medium.value,
                                      ),
                                      onPressed: onSignIn,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Divider(
                                          color: AppColors.borderGray
                                              .withValues(
                                                alpha: AppSizes
                                                    .welcomeOrDividerOpacity,
                                              ),
                                          thickness: AppSizes
                                              .welcomeOrDividerThickness,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSizes
                                              .welcomeOrHorizontalPadding,
                                        ),
                                        child: CustomText(
                                          model: CustomTextModel(
                                            text: AppStrings.welcomeOr,
                                            fontSize:
                                                AppSizes.welcomeOrFontSize,
                                            fontWeight:
                                                AppFontWeight.medium.value,
                                            color: AppColors.warmGray
                                                .withValues(
                                                  alpha: AppSizes
                                                      .welcomeOrTextOpacity,
                                                ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Divider(
                                          color: AppColors.borderGray
                                              .withValues(
                                                alpha: AppSizes
                                                    .welcomeOrDividerOpacity,
                                              ),
                                          thickness: AppSizes
                                              .welcomeOrDividerThickness,
                                        ),
                                      ),
                                    ],
                                  ),
                                  CustomButton(
                                    model: CustomButtonModel(
                                      text: AppStrings.welcomeGoogleSignIn,
                                      icon: Icons.g_mobiledata,
                                      height: AppSizes.buttonHeight,
                                      isExpanded: true,
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.welcomeButtonRadius,
                                      ),
                                      backgroundColor: AppColors.white,
                                      foregroundColor: AppColors.charcoal,
                                      side: const BorderSide(
                                        color: AppColors.borderGray,
                                      ),
                                      textStyle: TextStyle(
                                        fontSize: AppFontSize.medium.value,
                                        fontWeight: AppFontWeight.medium.value,
                                      ),
                                      onPressed: () {},
                                    ),
                                  ),
                                ],
                              ),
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
                                fontSize: AppSizes.welcomeTermsFontSize,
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
