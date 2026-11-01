import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/password_visibility_cubit.dart';
import '../cubit/sign_up_cubit.dart';
import '../widgets/auth_widgets.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';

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
    context.read<SignUpCubit>().submit(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      username: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PasswordVisibilityCubit(),
      child: BlocListener<SignUpCubit, SignUpState>(
        listenWhen: (_, current) =>
            current.status == SignUpStatus.success ||
            current.status == SignUpStatus.failure,
        listener: (context, state) {
          if (state.status == SignUpStatus.success) {
            widget.onSignedUp();
            return;
          }
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: CustomText(
                  model: CustomTextModel(text: state.errorMessage ?? ''),
                ),
              ),
            );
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
                              title: AppStrings.signUpTitle,
                              subtitle: AppStrings.signUpSubtitle,
                            ),
                            CustomTextField(
                              model: CustomTextFieldModel(
                                controller: _firstNameController,
                                label: AppStrings.firstName,
                                hint: AppStrings.firstNameHint,
                                textInputAction: TextInputAction.next,
                                fillColor: AppColors.white,
                                prefixIcon: const CustomIcon(
                                  model: CustomIconModel(
                                    icon: CupertinoIcons.person,
                                  ),
                                ),
                                validator: FormValidators.validateFirstName,
                              ),
                            ),
                            CustomTextField(
                              model: CustomTextFieldModel(
                                controller: _lastNameController,
                                label: AppStrings.lastName,
                                hint: AppStrings.lastNameHint,
                                textInputAction: TextInputAction.next,
                                fillColor: AppColors.white,
                                prefixIcon: const CustomIcon(
                                  model: CustomIconModel(
                                    icon: CupertinoIcons.person,
                                  ),
                                ),
                                validator: FormValidators.validateLastName,
                              ),
                            ),
                            CustomTextField(
                              model: CustomTextFieldModel(
                                controller: _usernameController,
                                label: AppStrings.profileUsername,
                                hint: AppStrings.profileUsernameHint,
                                textInputAction: TextInputAction.next,
                                fillColor: AppColors.white,
                                prefixIcon: const CustomIcon(
                                  model: CustomIconModel(
                                    icon: CupertinoIcons.at,
                                  ),
                                ),
                                validator: FormValidators.validateUsername,
                              ),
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
                              validator: FormValidators.validatePassword,
                              textInputAction: TextInputAction.next,
                            ),
                            AuthPasswordField(
                              controller: _confirmController,
                              label: AppStrings.confirmPassword,
                              hint: AppStrings.confirmPasswordHint,
                              isConfirm: true,
                              validator: (value) =>
                                  FormValidators.validateConfirmPassword(
                                    value,
                                    _passwordController.text,
                                  ),
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _submit(),
                            ),
                            BlocBuilder<SignUpCubit, SignUpState>(
                              builder: (context, state) => CustomButton(
                                model: CustomButtonModel(
                                  text: AppStrings.signUp,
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
                              question: AppStrings.alreadyHaveAccount,
                              actionText: AppStrings.signIn,
                              onPressed: widget.onSignIn,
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
