import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';

class ProfileTabBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileTabBar({super.key});

  static const _trackHeight = 48.0;
  static const _tabHeight = 36.0;

  @override
  Size get preferredSize =>
      Size.fromHeight(_trackHeight + AppSpacing.small.value * 2);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        AppSpacing.small.value,
        AppSpacing.large.value,
        AppSpacing.small.value,
      ),
      child: SizedBox(
        height: _trackHeight,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.softSage,
            borderRadius: BorderRadius.circular(AppBorderRadius.circular.value),
          ),
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.tiny.value * 2),
            child: TabBar(
              dividerColor: AppColors.transparent,
              splashFactory: NoSplash.splashFactory,
              overlayColor: const WidgetStatePropertyAll(AppColors.transparent),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.warmGray,
              labelStyle: TextStyle(
                fontSize: AppFontSize.regular.value,
                fontWeight: AppFontWeight.bold.value,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: AppFontSize.regular.value,
                fontWeight: AppFontWeight.medium.value,
              ),
              indicator: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.circular.value,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.coverShadow,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              tabs: const [
                Tab(height: _tabHeight, text: AppStrings.profileLibrary),
                Tab(height: _tabHeight, text: AppStrings.profileReviewCount),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
