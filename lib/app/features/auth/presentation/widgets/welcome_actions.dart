part of '../auth_presentation_imports.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({
    super.key,
    required this.onSignUp,
    required this.onSignIn,
  });

  final VoidCallback onSignUp;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final buttonTextStyle = TextStyle(
      fontSize: AppFontSize.medium.value,
      fontWeight: AppFontWeight.medium.value,
    );

    return Column(
      spacing: AppSpacing.compact.value,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomButton(
          model: CustomButtonModel(
            text: AppStrings.signUp,
            height: AppSizes.buttonHeight,
            isExpanded: true,
            borderRadius: BorderRadius.circular(
              AppBorderRadius.extraLarge.value,
            ),
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            textStyle: buttonTextStyle,
            onPressed: onSignUp,
          ),
        ),
        CustomButton(
          model: CustomButtonModel(
            text: AppStrings.signIn,
            height: AppSizes.buttonHeight,
            isExpanded: true,
            borderRadius: BorderRadius.circular(
              AppBorderRadius.extraLarge.value,
            ),
            backgroundColor: AppColors.white,
            foregroundColor: colorScheme.primary,
            side: const BorderSide(color: AppColors.borderGray),
            textStyle: buttonTextStyle,
            onPressed: onSignIn,
          ),
        ),
      ],
    );
  }
}
