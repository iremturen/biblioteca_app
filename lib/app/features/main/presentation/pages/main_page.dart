import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_bottom_nav_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../common/widgets/custom_nav_bar.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../cubit/main_navigation_cubit.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  static const _items = [
    CustomBottomNavItemModel(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: AppStrings.navHome,
    ),
    CustomBottomNavItemModel(
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
      label: AppStrings.navExplore,
    ),
    CustomBottomNavItemModel(
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book_rounded,
      label: AppStrings.navLibrary,
      isHighlighted: true,
    ),
    CustomBottomNavItemModel(
      icon: Icons.favorite_border_rounded,
      activeIcon: Icons.favorite_rounded,
      label: AppStrings.navFavorites,
    ),
    CustomBottomNavItemModel(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: AppStrings.navProfile,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainNavigationCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          extendBody: true,
          body: IndexedStack(
            index: currentIndex,
            children: [
              const HomePage(),
              for (final item in _items.skip(1))
                Center(
                  child: CustomText(model: CustomTextModel(text: item.label)),
                ),
            ],
          ),
          bottomNavigationBar: CustomBottomNavBar(
            model: CustomBottomNavBarModel(
              items: _items,
              currentIndex: currentIndex,
              onTap: context.read<MainNavigationCubit>().selectTab,
            ),
          ),
        );
      },
    );
  }
}
