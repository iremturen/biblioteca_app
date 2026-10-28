import 'package:flutter/cupertino.dart';

import '../../../../../core/models/custom_bottom_nav_bar_model.dart';
import '../../../../common/constants/app_strings.dart';

abstract final class MainNavItems {
  static const items = [
    CustomBottomNavItemModel(
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
      label: AppStrings.navHome,
    ),
    CustomBottomNavItemModel(
      icon: CupertinoIcons.compass,
      activeIcon: CupertinoIcons.compass_fill,
      label: AppStrings.navExplore,
    ),
    CustomBottomNavItemModel(
      icon: CupertinoIcons.book,
      activeIcon: CupertinoIcons.book_fill,
      label: AppStrings.navLibrary,
      isHighlighted: true,
    ),
    CustomBottomNavItemModel(
      icon: CupertinoIcons.heart,
      activeIcon: CupertinoIcons.heart_fill,
      label: AppStrings.navFavorites,
    ),
    CustomBottomNavItemModel(
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
      label: AppStrings.navProfile,
    ),
  ];
}
