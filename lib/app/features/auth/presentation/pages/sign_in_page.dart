import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_status_listener.dart';
import '../widgets/sign_in_form.dart';

class SignInPage extends StatefulWidget {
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
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().signIn(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {
        AuthStatus.signInSuccess: widget.onSignedIn,
        AuthStatus.signInEmailNotVerified: widget.onEmailNotVerified,
      },
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(showBackButton: true),
        ),
        body: SafeArea(
          child: SignInForm(
            formKey: _formKey,
            emailController: _emailController,
            passwordController: _passwordController,
            onSubmit: _submit,
            onForgotPassword: widget.onForgotPassword,
            onSignUp: widget.onSignUp,
          ),
        ),
      ),
    );
  }
}
