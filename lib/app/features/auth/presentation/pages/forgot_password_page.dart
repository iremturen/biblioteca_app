part of '../auth_presentation_imports.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({
    super.key,
    required this.onResetLinkSent,
    required this.onBackToSignIn,
  });

  final VoidCallback onResetLinkSent;
  final VoidCallback onBackToSignIn;

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {
        AuthStatus.passwordResetSuccess: () {
          AppSnackBar.show(
            context,
            host: context.read<AuthCubit>(),
            message: AppStrings.resetLinkSent,
            type: AppSnackBarType.success,
          );
          onResetLinkSent();
        },
      },
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(showBackButton: true),
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.large.value),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - AppSpacing.large.value * 2,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSizes.authFormMaxWidth,
                    ),
                    child: Column(
                      spacing: AppSpacing.large.value,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const CustomHeader(
                          title: AppStrings.forgotPasswordTitle,
                          subtitle: AppStrings.forgotPasswordSubtitle,
                          alignment: TextAlign.center,
                        ),
                        const ForgotPasswordForm(),
                        AuthFooter(
                          question: AppStrings.alreadyHaveAccount,
                          actionText: AppStrings.signIn,
                          onPressed: onBackToSignIn,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
