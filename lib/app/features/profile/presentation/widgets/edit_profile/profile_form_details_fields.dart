part of '../../profile_presentation_imports.dart';

class ProfileFormDetailsFields extends StatelessWidget {
  const ProfileFormDetailsFields({super.key, required this.model});

  final ProfileFormDetailsModel model;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.large.value,
    children: [
      CustomTextField(
        key: ValueKey('bio-${model.revision}'),
        model: CustomTextFieldModel(
          initialValue: model.bio,
          label: AppStrings.profileBio,
          hint: AppStrings.profileBioHint,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          textCapitalization: TextCapitalization.sentences,
          minLines: 3,
          maxLines: 5,
          maxLength: ProfileDataSource.maxBioLength,
          prefixIcon: const CustomIcon(
            model: CustomIconModel(icon: CupertinoIcons.text_quote),
          ),
          onChanged: model.onBioChanged,
        ),
      ),
      CustomTextField(
        key: ValueKey('email-${model.revision}'),
        model: CustomTextFieldModel(
          initialValue: model.email,
          label: AppStrings.email,
          hint: AppStrings.emailHint,
          helperText: AppStrings.profileEmailLocked,
          keyboardType: TextInputType.emailAddress,
          readOnly: true,
          enabled: false,
          prefixIcon: const CustomIcon(
            model: CustomIconModel(icon: CupertinoIcons.mail),
          ),
        ),
      ),
    ],
  );
}
