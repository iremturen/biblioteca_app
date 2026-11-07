part of '../auth_presentation_imports.dart';

class EmailVerificationActions extends StatelessWidget {
  const EmailVerificationActions({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final cubit = context.read<AuthCubit>();

        return Column(
          spacing: AppSpacing.medium.value,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomButton(
              model: CustomButtonModel(
                text: AppStrings.checkVerification,
                onPressed: cubit.checkEmailVerified,
                backgroundColor: AppColors.terracotta,
                foregroundColor: AppColors.white,
                height: AppSizes.buttonHeight,
                isExpanded: true,
                isLoading: state.isLoading,
              ),
            ),
            CustomButton(
              model: CustomButtonModel(
                text: AppStrings.sendVerificationEmail,
                onPressed: cubit.sendVerificationEmail,
                backgroundColor: AppColors.background,
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                height: AppSizes.buttonHeight,
                isExpanded: true,
              ),
            ),
            CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.backToSignIn,
                onPressed: cubit.signOut,
                fontSize: AppFontSize.small.value,
                fontWeight: AppFontWeight.bold.value,
              ),
            ),
          ],
        );
      },
    );
  }
}
