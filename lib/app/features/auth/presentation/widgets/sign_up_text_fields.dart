import 'package:flutter/cupertino.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';

class SignUpTextFields extends StatelessWidget {
  const SignUpTextFields({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.usernameController,
    required this.emailController,
  });

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController usernameController;
  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.medium.value,
      children: [
        CustomTextField(
          model: CustomTextFieldModel(
            controller: firstNameController,
            label: AppStrings.firstName,
            hint: AppStrings.firstNameHint,
            textInputAction: TextInputAction.next,
            fillColor: AppColors.white,
            prefixIcon: const CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.person),
            ),
            validator: FormValidators.validateFirstName,
          ),
        ),
        CustomTextField(
          model: CustomTextFieldModel(
            controller: lastNameController,
            label: AppStrings.lastName,
            hint: AppStrings.lastNameHint,
            textInputAction: TextInputAction.next,
            fillColor: AppColors.white,
            prefixIcon: const CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.person),
            ),
            validator: FormValidators.validateLastName,
          ),
        ),
        CustomTextField(
          model: CustomTextFieldModel(
            controller: usernameController,
            label: AppStrings.profileUsername,
            hint: AppStrings.profileUsernameHint,
            textInputAction: TextInputAction.next,
            fillColor: AppColors.white,
            prefixIcon: const CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.at),
            ),
            validator: FormValidators.validateUsername,
          ),
        ),
        CustomTextField(
          model: CustomTextFieldModel(
            controller: emailController,
            label: AppStrings.email,
            hint: AppStrings.emailHint,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            fillColor: AppColors.white,
            prefixIcon: const CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.mail),
            ),
            validator: FormValidators.validateEmail,
          ),
        ),
      ],
    );
  }
}
