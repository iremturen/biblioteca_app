import 'package:flutter/cupertino.dart';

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

class ProfileForm extends StatelessWidget {
  const ProfileForm({
    super.key,
    required this.formKey,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.revision,
    required this.onFirstNameChanged,
    required this.onLastNameChanged,
    required this.onUsernameChanged,
    required this.onSave,
    required this.isSaving,
    required this.isUploadingPhoto,
  });

  final GlobalKey<FormState> formKey;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final int revision;
  final ValueChanged<String> onFirstNameChanged;
  final ValueChanged<String> onLastNameChanged;
  final ValueChanged<String> onUsernameChanged;
  final VoidCallback onSave;
  final bool isSaving;
  final bool isUploadingPhoto;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: AppSpacing.large.value,
        children: [
          CustomTextField(
            key: ValueKey('first-name-$revision'),
            model: CustomTextFieldModel(
              initialValue: firstName,
              label: AppStrings.firstName,
              hint: AppStrings.firstNameHint,
              textInputAction: TextInputAction.next,
              fillColor: AppColors.white,
              borderColor: AppColors.borderGray,
              prefixIcon: const CustomIcon(
                model: CustomIconModel(icon: CupertinoIcons.person),
              ),
              validator: FormValidators.validateFirstName,
              onChanged: onFirstNameChanged,
            ),
          ),
          CustomTextField(
            key: ValueKey('last-name-$revision'),
            model: CustomTextFieldModel(
              initialValue: lastName,
              label: AppStrings.lastName,
              hint: AppStrings.lastNameHint,
              textInputAction: TextInputAction.next,
              fillColor: AppColors.white,
              borderColor: AppColors.borderGray,
              prefixIcon: const CustomIcon(
                model: CustomIconModel(icon: CupertinoIcons.person),
              ),
              validator: FormValidators.validateLastName,
              onChanged: onLastNameChanged,
            ),
          ),
          CustomTextField(
            key: ValueKey('username-$revision'),
            model: CustomTextFieldModel(
              initialValue: username,
              label: AppStrings.profileUsername,
              hint: AppStrings.profileUsernameHint,
              textInputAction: TextInputAction.done,
              fillColor: AppColors.white,
              borderColor: AppColors.borderGray,
              prefixIcon: const CustomIcon(
                model: CustomIconModel(icon: CupertinoIcons.person),
              ),
              validator: FormValidators.validateUsername,
              onChanged: onUsernameChanged,
              onSubmitted: (_) => onSave(),
            ),
          ),
          CustomTextField(
            key: ValueKey('email-$revision'),
            model: CustomTextFieldModel(
              initialValue: email,
              label: AppStrings.email,
              hint: AppStrings.emailHint,
              helperText: AppStrings.profileEmailLocked,
              keyboardType: TextInputType.emailAddress,
              readOnly: true,
              enabled: false,
              fillColor: AppColors.white,
              borderColor: AppColors.borderGray,
              prefixIcon: const CustomIcon(
                model: CustomIconModel(icon: CupertinoIcons.mail),
              ),
            ),
          ),
          CustomButton(
            model: CustomButtonModel(
              text: AppStrings.profileSave,
              onPressed: isUploadingPhoto ? null : onSave,
              backgroundColor: AppColors.terracotta,
              foregroundColor: AppColors.white,
              height: AppSizes.buttonHeight,
              isExpanded: true,
              isLoading: isSaving,
            ),
          ),
        ],
      ),
    );
  }
}
