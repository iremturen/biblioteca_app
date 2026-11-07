part of '../auth_presentation_imports.dart';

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
