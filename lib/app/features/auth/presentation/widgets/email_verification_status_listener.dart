part of '../auth_presentation_imports.dart';

class EmailVerificationStatusListener extends StatelessWidget {
  const EmailVerificationStatusListener({
    super.key,
    required this.child,
    required this.onVerified,
    required this.onBackToSignIn,
  });

  final Widget child;
  final VoidCallback onVerified;
  final VoidCallback onBackToSignIn;

  void _showMessage(
    BuildContext context,
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    AppSnackBar.show(
      context,
      host: context.read<AuthCubit>(),
      message: message,
      type: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {
        AuthStatus.verificationEmailSent: () => _showMessage(
          context,
          AppStrings.verificationEmailSent,
          type: AppSnackBarType.success,
        ),
        AuthStatus.notVerified: () =>
            _showMessage(context, AppStrings.emailNotVerified),
        AuthStatus.verified: onVerified,
        AuthStatus.signOutSuccess: onBackToSignIn,
      },
      child: child,
    );
  }
}
