part of '../../profile_presentation_imports.dart';

class ProfileHeaderBio extends StatelessWidget {
  const ProfileHeaderBio({super.key, required this.state, required this.view});

  final ProfileState state;
  final ProfileHeaderBioView view;

  @override
  Widget build(BuildContext context) => <ProfileHeaderBioView, Widget>{
    ProfileHeaderBioView.visible: Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.medium.value),
      child: CustomText(
        model: CustomTextModel(
          text: state.bio,
          textAlign: TextAlign.center,
          fontSize: AppFontSize.regular.value,
          color: AppColors.warmGray,
          style: const TextStyle(height: 1.4),
        ),
      ),
    ),
    ProfileHeaderBioView.hidden: const SizedBox.shrink(),
  }[view]!;
}
