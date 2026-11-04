import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_header.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_status_listener.dart';
import '../widgets/sign_up_form.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({
    super.key,
    required this.onSignIn,
    required this.onSignedUp,
  });

  final VoidCallback onSignIn;
  final VoidCallback onSignedUp;

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().signUp(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      username: _usernameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {AuthStatus.signUpSuccess: widget.onSignedUp},
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(showBackButton: true),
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
                  title: AppStrings.signUpTitle,
                  subtitle: AppStrings.signUpSubtitle,
                  alignment: TextAlign.center,
                ),
              ),
              Expanded(
                child: SignUpForm(
                  formKey: _formKey,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  usernameController: _usernameController,
                  emailController: _emailController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmController,
                  onSubmit: _submit,
                  onSignIn: widget.onSignIn,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
