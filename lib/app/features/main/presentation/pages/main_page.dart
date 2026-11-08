import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_bottom_nav_bar_model.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import '../../../explore/presentation/pages/explore_page.dart';
import '../../../home/presentation/home_presentation_imports.dart';
import '../../../library/presentation/library_presentation_imports.dart';
import '../../../profile/presentation/profile_presentation_imports.dart';
import '../../../review/presentation/review_presentation_imports.dart';
import '../const/main_nav_items.dart';
import '../cubit/main_navigation_cubit.dart';

class MainPage extends StatelessWidget {
  final VoidCallback onSettings;

  const MainPage({super.key, required this.onSettings});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainNavigationCubit, MainTab>(
      builder: (context, _) {
        final cubit = context.read<MainNavigationCubit>();
        final pages = <MainTab, Widget>{
          MainTab.home: HomePage(onSeeAllReading: cubit.openReadingShelf),
          MainTab.explore: const ExplorePage(),
          MainTab.library: const LibraryPage(),
          MainTab.reviews: const ReviewPage(),
          MainTab.profile: ProfilePage(onSettings: onSettings),
        };

        return Scaffold(
          resizeToAvoidBottomInset: true,
          floatingActionButton: CustomBottomNavBar(
            model: CustomBottomNavBarModel(
              items: MainNavItems.items,
              currentIndex: cubit.currentIndex,
              onTap: cubit.selectTab,
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          body: IndexedStack(
            index: cubit.currentIndex,
            children: [
              pages[MainTab.home]!,
              pages[MainTab.explore]!,
              pages[MainTab.library]!,
              pages[MainTab.reviews]!,
              pages[MainTab.profile]!,
            ],
          ),
        );
      },
    );
  }
}
