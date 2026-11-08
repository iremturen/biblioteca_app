part of '../../profile_presentation_imports.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key, required this.model});

  final ProfileFormModel model;

  @override
  Widget build(BuildContext context) => Form(
    key: model.formKey,
    child: Column(
      spacing: AppSpacing.large.value,
      children: [
        ProfileFormIdentityFields(model: model.identity),
        ProfileFormDetailsFields(model: model.details),
        CustomButton(
          model: CustomButtonModel(
            text: AppStrings.profileSave,
            onPressed: model.onSave,
            backgroundColor: AppColors.terracotta,
            foregroundColor: AppColors.white,
            height: AppSizes.buttonHeight,
            isExpanded: true,
            isLoading: model.isSaving,
          ),
        ),
      ],
    ),
  );
}
