part of '../../profile_presentation_imports.dart';

class ProfileFormIdentityFields extends StatelessWidget {
  const ProfileFormIdentityFields({super.key, required this.model});

  final ProfileFormIdentityModel model;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.large.value,
    children: [
      CustomTextField(
        key: ValueKey('first-name-${model.revision}'),
        model: CustomTextFieldModel(
          initialValue: model.firstName,
          label: AppStrings.firstName,
          hint: AppStrings.firstNameHint,
          textInputAction: TextInputAction.next,
          prefixIcon: const CustomIcon(
            model: CustomIconModel(icon: CupertinoIcons.person),
          ),
          validator: FormValidators.validateFirstName,
          onChanged: model.onFirstNameChanged,
        ),
      ),
      CustomTextField(
        key: ValueKey('last-name-${model.revision}'),
        model: CustomTextFieldModel(
          initialValue: model.lastName,
          label: AppStrings.lastName,
          hint: AppStrings.lastNameHint,
          textInputAction: TextInputAction.next,
          prefixIcon: const CustomIcon(
            model: CustomIconModel(icon: CupertinoIcons.person),
          ),
          validator: FormValidators.validateLastName,
          onChanged: model.onLastNameChanged,
        ),
      ),
      CustomTextField(
        key: ValueKey('username-${model.revision}'),
        model: CustomTextFieldModel(
          initialValue: model.username,
          label: AppStrings.profileUsername,
          hint: AppStrings.profileUsernameHint,
          textInputAction: TextInputAction.next,
          prefixIcon: const CustomIcon(
            model: CustomIconModel(icon: CupertinoIcons.person),
          ),
          validator: FormValidators.validateUsername,
          onChanged: model.onUsernameChanged,
        ),
      ),
    ],
  );
}
