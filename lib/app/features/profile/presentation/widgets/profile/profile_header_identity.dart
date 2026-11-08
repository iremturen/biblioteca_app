part of '../../profile_presentation_imports.dart';

class ProfileHeaderIdentity extends StatelessWidget {
  const ProfileHeaderIdentity({super.key, required this.state});

  final ProfileState state;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.tiny.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: state.fullName,
          fontSize: AppFontSize.large.value,
          fontWeight: AppFontWeight.bold.value,
          textAlign: TextAlign.center,
        ),
      ),
      CustomText(
        model: CustomTextModel(
          text: '@${state.username}',
          fontSize: AppFontSize.regular.value,
          fontWeight: AppFontWeight.medium.value,
          color: AppColors.primary,
        ),
      ),
    ],
  );
}
