part of '../../profile_presentation_imports.dart';

class ProfileHeaderGoalChip extends StatelessWidget {
  const ProfileHeaderGoalChip({
    super.key,
    required this.goal,
    required this.finished,
    required this.year,
    required this.view,
  });

  final int goal;
  final int finished;
  final int year;
  final ProfileGoalProgressView view;

  @override
  Widget build(BuildContext context) {
    final label = <ProfileGoalProgressView, String>{
      ProfileGoalProgressView.reached: AppStrings.profileGoalReached,
      ProfileGoalProgressView.inProgress: AppStrings.profileGoalProgress,
    }[view]!;
    final icon = <ProfileGoalProgressView, IconData>{
      ProfileGoalProgressView.reached: CupertinoIcons.checkmark_seal_fill,
      ProfileGoalProgressView.inProgress: CupertinoIcons.flag_fill,
    }[view]!;

    return CustomChip(
      model: CustomChipModel(
        label: label
            .replaceAll('{finished}', '$finished')
            .replaceAll('{goal}', '$goal')
            .replaceAll('{year}', '$year'),
        leadingIcon: icon,
        fontSize: AppFontSize.regular,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.compact.value,
          vertical: AppSpacing.small.value,
        ),
      ),
    );
  }
}
