part of '../auth_presentation_imports.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({
    super.key,
    required this.onSignIn,
    required this.onSignedUp,
    required this.onVerificationEmailFailed,
  });

  final VoidCallback onSignIn;
  final VoidCallback onSignedUp;
  final ValueChanged<String?> onVerificationEmailFailed;

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {
        AuthStatus.signUpSuccess: onSignedUp,
        AuthStatus.signUpVerificationEmailFailure: () =>
            onVerificationEmailFailed(
              context.read<AuthCubit>().state.errorMessage,
            ),
      },
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(leading: CustomAppBarBackButton()),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.large.value,
                  AppSpacing.large.value,
                  AppSpacing.large.value,
                  0,
                ),
                child: const CustomHeader(
                  model: CustomHeaderModel(
                    title: AppStrings.signUpTitle,
                    subtitle: AppStrings.signUpSubtitle,
                    alignment: TextAlign.center,
                  ),
                ),
              ),
              Expanded(child: SignUpForm(onSignIn: onSignIn)),
            ],
          ),
        ),
      ),
    );
  }
}
