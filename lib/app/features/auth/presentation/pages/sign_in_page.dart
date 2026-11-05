import 'package:flutter/material.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_status_listener.dart';
import '../widgets/sign_in_form.dart';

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
          model: CustomAppBarModel(showBackButton: true),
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
