import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_bottom_nav_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../common/widgets/custom_nav_bar.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../explore/presentation/pages/explore_page.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../library/presentation/pages/library_page.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../const/main_nav_items.dart';
import '../cubit/main_navigation_cubit.dart';

class MainPage extends StatelessWidget {
  final VoidCallback onSettings;

  const MainPage({super.key, required this.onSettings});

  @override
  Widget build(BuildContext context) {
    final items = MainNavItems.items;

    return BlocBuilder<MainNavigationCubit, int>(
      builder: (context, currentIndex) {
        return BlocListener<MainNavigationCubit, int>(
          listener: (context, index) {
            if (index == 2) {
              final libraryCubit = context.read<LibraryCubit>();
              if (libraryCubit.state.status == LibraryLoadStatus.initial ||
                  libraryCubit.state.status == LibraryLoadStatus.failure) {
                libraryCubit.load();
              }
            }
          },
          child: Scaffold(
            extendBody: true,
            backgroundColor: AppColors.background,
            body: Stack(
              fit: StackFit.expand,
              children: [
                IndexedStack(
                  index: currentIndex,
                  children: [
                    HomePage(
                      onSeeAllReading: () {
                        context.read<LibraryCubit>().selectFilter(
                          LibraryFilter.reading,
                        );
                        context.read<MainNavigationCubit>().selectTab(2);
                      },
                    ),
                    const ExplorePage(),
                    const LibraryPage(),
                    for (final item in items.sublist(3, items.length - 1))
                      Center(
                        child: CustomText(
                          model: CustomTextModel(text: item.label),
                        ),
                      ),
                    ProfilePage(onSettings: onSettings),
                  ],
                ),
                CustomBottomNavBar(
                  model: CustomBottomNavBarModel(
                    items: items,
                    currentIndex: currentIndex,
                    onTap: context.read<MainNavigationCubit>().selectTab,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
