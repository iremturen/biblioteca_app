part of '../../profile_presentation_imports.dart';

class ProfileHeaderStats extends StatelessWidget {
  const ProfileHeaderStats({super.key, required this.stats});

  final List<({int value, String label})> stats;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.charcoal.withValues(
        alpha: AppOpacity.subtle.value,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
        side: BorderSide(
          color: AppColors.borderGray.withValues(
            alpha: AppOpacity.strong.value,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.compact.value),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(child: ProfileHeaderStat(stat: stats.first)),
              VerticalDivider(
                width: 1,
                thickness: 1,
                indent: AppSpacing.small.value,
                endIndent: AppSpacing.small.value,
                color: AppColors.borderGray,
              ),
              Expanded(child: ProfileHeaderStat(stat: stats.last)),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileHeaderStat extends StatelessWidget {
  const ProfileHeaderStat({super.key, required this.stat});

  final ({int value, String label}) stat;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Column(
      children: [
        CustomText(
          model: CustomTextModel(
            text: '${stat.value}',
            fontSize: AppFontSize.large.value,
            fontWeight: AppFontWeight.bold.value,
            color: AppColors.primary,
          ),
        ),
        CustomText(
          model: CustomTextModel(
            text: stat.label,
            fontSize: AppFontSize.small.value,
            color: AppColors.warmGray,
            maxLines: 1,
          ),
        ),
      ],
    ),
  );
}
