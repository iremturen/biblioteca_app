import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/auth_cubit.dart';

class ForgotPasswordForm extends StatelessWidget {
  const ForgotPasswordForm({super.key});

  void _submit(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    FocusScope.of(context).unfocus();
    if (!cubit.forgotPasswordFormKey.currentState!.validate()) return;
    cubit.sendPasswordResetEmail(
      cubit.forgotPasswordEmailController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    return Form(
      key: cubit.forgotPasswordFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.large.value,
        children: [
          CustomTextField(
            model: CustomTextFieldModel(
              controller: cubit.forgotPasswordEmailController,
              label: AppStrings.email,
              hint: AppStrings.emailHint,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(context),
              fillColor: AppColors.white,
              prefixIcon: const CustomIcon(
                model: CustomIconModel(icon: CupertinoIcons.mail),
              ),
              validator: FormValidators.validateEmail,
            ),
          ),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) => CustomButton(
              model: CustomButtonModel(
                text: AppStrings.sendResetLink,
                onPressed: () => _submit(context),
                backgroundColor: AppColors.terracotta,
                foregroundColor: AppColors.white,
                height: AppSizes.buttonHeight,
                isExpanded: true,
                isLoading: state.isLoading,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
