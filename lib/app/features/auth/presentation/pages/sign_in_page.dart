part of '../auth_presentation_imports.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({
    super.key,
    required this.onSignUp,
    required this.onForgotPassword,
    required this.onSignedIn,
    required this.onEmailNotVerified,
  });

  final VoidCallback onSignUp;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignedIn;
  final VoidCallback onEmailNotVerified;

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {
        AuthStatus.signInSuccess: onSignedIn,
        AuthStatus.signInEmailNotVerified: onEmailNotVerified,
      },
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(leading: CustomAppBarBackButton()),
        ),
        body: SafeArea(
          child: SignInForm(
            onForgotPassword: onForgotPassword,
            onSignUp: onSignUp,
          ),
        ),
      ),
    );
  }
}
