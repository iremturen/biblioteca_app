import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/password_visibility_cubit.dart';
import '../cubit/sign_in_cubit.dart';
import '../widgets/auth_widgets.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';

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
    context.read<SignInCubit>().submit(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (_) => PasswordVisibilityCubit(),
      child: BlocListener<SignInCubit, SignInState>(
        listenWhen: (_, current) =>
            current.status != SignInStatus.initial &&
            current.status != SignInStatus.loading,
        listener: (context, state) {
          switch (state.status) {
            case SignInStatus.success:
              widget.onSignedIn();
            case SignInStatus.emailNotVerified:
              widget.onEmailNotVerified();
            case SignInStatus.failure:
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: CustomText(
                      model: CustomTextModel(text: state.errorMessage ?? ''),
                    ),
                  ),
                );
            case SignInStatus.initial:
            case SignInStatus.loading:
              break;
          }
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
                    minHeight:
                        constraints.maxHeight - AppSpacing.large.value * 2,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppSizes.authFormMaxWidth,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          spacing: AppSpacing.large.value,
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
                                    icon: CupertinoIcons.mail,
                                  ),
                                ),
                                validator: FormValidators.validateEmail,
                              ),
                            ),
                            AuthPasswordField(
                              controller: _passwordController,
                              label: AppStrings.password,
                              hint: AppStrings.passwordHint,
                              validator: FormValidators.validateSignInPassword,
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
