part of '../../profile_presentation_imports.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.model});

  final ProfileHeaderModel model;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.compact.value,
    children: [
      DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white,
          border: Border.all(
            color: AppColors.softSage,
            width: AppBorderWidth.thick.value,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.coverShadow,
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.tiny.value * 2),
          child: ProfileAvatar(
            photoBytes: model.state.photoBytes,
            imageView: model.avatarImageView,
            decorationView: model.avatarDecorationView,
            tapView: model.avatarTapView,
          ),
        ),
      ),
      ProfileHeaderIdentity(state: model.state),
      ProfileHeaderBio(state: model.state, view: model.bioView),
      <ProfileHeaderGoalView, Widget>{
        ProfileHeaderGoalView.hidden: const SizedBox.shrink(),
        ProfileHeaderGoalView.visible: ProfileHeaderGoalChip(
          goal: model.goalCount,
          finished: model.finishedThisYear,
          year: model.year,
          view: model.goalProgressView,
        ),
      }[model.goalView]!,
      ProfileHeaderStats(
        stats: [
          (value: model.bookCount, label: AppStrings.profileBookCount),
          (value: model.reviewCount, label: AppStrings.profileReviewCount),
        ],
      ),
    ],
  );
}
