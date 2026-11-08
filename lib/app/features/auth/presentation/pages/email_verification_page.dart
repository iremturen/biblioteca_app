part of '../auth_presentation_imports.dart';

class EmailVerificationPage extends StatelessWidget {
  final String email;
  final VoidCallback onVerified;
  final VoidCallback onBackToSignIn;

  const EmailVerificationPage({
    super.key,
    required this.email,
    required this.onVerified,
    required this.onBackToSignIn,
  });

  @override
  Widget build(BuildContext context) {
    return EmailVerificationStatusListener(
      onVerified: onVerified,
      onBackToSignIn: onBackToSignIn,
      child: CustomScaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.large.value),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.authFormMaxWidth,
                ),
                child: Column(
                  spacing: AppSpacing.large.value,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    BlocBuilder<AuthCubit, AuthState>(
                      buildWhen: (previous, current) =>
                          previous.errorMessage != current.errorMessage,
                      builder: (context, state) => Visibility(
                        visible: state.hasErrorMessage,
                        child: CustomText(
                          model: CustomTextModel(
                            text: state.errorMessage ?? '',
                            color: AppColors.terracotta,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                    const CustomIcon(
                      model: CustomIconModel(
                        icon: CupertinoIcons.envelope_badge,
                        size: AppSizes.emailVerificationIconSize,
                        color: AppColors.primary,
                      ),
                    ),
                    CustomHeader(
                      model: CustomHeaderModel(
                        title: AppStrings.verifyEmailTitle,
                        subtitle:
                            '${AppStrings.verifyEmailInstructions}\n\n$email',
                        alignment: TextAlign.center,
                      ),
                    ),
                    const EmailVerificationActions(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
