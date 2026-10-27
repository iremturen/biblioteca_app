import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/utils/app_validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/password_visibility_cubit.dart';
import '../cubit/sign_in_cubit.dart';
import '../widgets/auth_widgets.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key, required this.onSignUp, this.onForgotPassword});

  final VoidCallback onSignUp;
  final VoidCallback? onForgotPassword;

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
    context.read<SignInCubit>().submit(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PasswordVisibilityCubit()),
        BlocProvider(create: (_) => SignInCubit()),
      ],
      child: BlocListener<SignInCubit, SignInState>(
        listenWhen: (_, current) => current.status == SignInStatus.failure,
        listener: (context, state) {
          final message = state.errorMessage;
          if (message == null) return;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
        },
        child: Scaffold(
          appBar: AppBar(),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => ListView(
                padding: const EdgeInsets.all(AppSizes.pagePadding),
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight:
                          constraints.maxHeight - AppSizes.pagePadding * 2,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSizes.authFormMaxWidth,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            spacing: AppSizes.spacingMedium,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const AuthHeader(
                                title: AppStrings.signInTitle,
                                subtitle: AppStrings.signInSubtitle,
                              ),
                              CustomTextField(
                                model: CustomTextFieldModel(
                                  controller: _emailController,
                                  label: AppStrings.email,
                                  hint: AppStrings.emailHint,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  fillColor: AppColors.white,
                                  prefixIcon: const CustomIcon(
                                    model: CustomIconModel(
                                      icon: Icons.mail_outline,
                                    ),
                                  ),
                                  validator: AppValidators.validateEmail,
                                ),
                              ),
                              AuthPasswordField(
                                controller: _passwordController,
                                label: AppStrings.password,
                                hint: AppStrings.passwordHint,
                                validator: AppValidators.validateSignInPassword,
                                textInputAction: TextInputAction.done,
                                onSubmitted: (_) => _submit(),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: widget.onForgotPassword,
                                  child: CustomText(
                                    model: CustomTextModel(
                                      text: AppStrings.forgotPassword,
                                      fontSize: AppFontSize.small.value,
                                      fontWeight: AppFontWeight.medium.value,
                                      color: colorScheme.primary,
                                      style: const TextStyle(
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              BlocBuilder<SignInCubit, SignInState>(
                                builder: (context, state) => CustomButton(
                                  model: CustomButtonModel(
                                    text: AppStrings.signIn,
                                    onPressed: _submit,
                                    backgroundColor: AppColors.terracotta,
                                    foregroundColor: AppColors.white,
                                    height: AppSizes.buttonHeight,
                                    isExpanded: true,
                                    isLoading: state.isLoading,
                                  ),
                                ),
                              ),
                              AuthFooter(
                                question: AppStrings.dontHaveAccount,
                                actionText: AppStrings.signUp,
                                onPressed: widget.onSignUp,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
