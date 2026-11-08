part of '../auth_presentation_imports.dart';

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
                          spacing: AppSpacing.extraLarge.value,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            WelcomeIllustration(height: illustrationHeight),
                            const CustomHeader(
                              model: CustomHeaderModel(
                                title: AppStrings.welcomeHeadline,
                                subtitle: AppStrings.welcomeSubtitle,
                                alignment: TextAlign.center,
                              ),
                            ),
                            WelcomeActions(
                              onSignUp: onSignUp,
                              onSignIn: onSignIn,
                            ),
                            const Spacer(),
                            const WelcomeTerms(),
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
