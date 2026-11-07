import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_border_width.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_opacity.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../cubit/profile_state.dart';
import 'profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.state,
    required this.reviewCount,
    required this.bookCount,
    required this.goalCount,
    required this.finishedThisYear,
    required this.year,
    this.showGoal = true,
  });

  final ProfileState state;
  final int reviewCount;
  final int bookCount;
  final int goalCount;
  final int finishedThisYear;
  final int year;
  final bool showGoal;

  @override
  Widget build(BuildContext context) {
    final bio = <bool, Widget>{
      true: Padding(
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
      false: const SizedBox.shrink(),
    }[state.hasBio]!;

    return Column(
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
              photoBytes: state.photoBytes,
              isUploading: false,
              isSaving: false,
              editable: false,
            ),
          ),
        ),
        Column(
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
        ),
        bio,
        if (showGoal)
          _ReadingGoalChip(
            goal: goalCount,
            finished: finishedThisYear,
            year: year,
          ),
        _ProfileStats(
          stats: [
            (value: bookCount, label: AppStrings.profileBookCount),
            (value: reviewCount, label: AppStrings.profileReviewCount),
          ],
        ),
      ],
    );
  }
}

class _ReadingGoalChip extends StatelessWidget {
  const _ReadingGoalChip({
    required this.goal,
    required this.finished,
    required this.year,
  });

  final int goal;
  final int finished;
  final int year;

  @override
  Widget build(BuildContext context) {
    final label = <bool, String>{
      true: AppStrings.profileGoalReached,
      false: AppStrings.profileGoalProgress,
    }[finished >= goal]!;
    final icon = <bool, IconData>{
      true: CupertinoIcons.checkmark_seal_fill,
      false: CupertinoIcons.flag_fill,
    }[finished >= goal]!;

    return CustomChip(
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
    );
  }
}

class _ProfileStats extends StatelessWidget {
  const _ProfileStats({required this.stats});

  final List<({int value, String label})> stats;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < stats.length; i++) {
      children.add(Expanded(child: _ProfileStat(stat: stats[i])));
      children.add(
        VerticalDivider(
          width: 1,
          thickness: 1,
          indent: AppSpacing.small.value,
          endIndent: AppSpacing.small.value,
          color: AppColors.borderGray,
        ),
      );
    }
    children.removeLast();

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
        child: IntrinsicHeight(child: Row(children: children)),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.stat});

  final ({int value, String label}) stat;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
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
}
