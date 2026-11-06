import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_bottom_nav_bar_model.dart';
import '../../../../common/widgets/custom_nav_bar.dart';
import '../../../explore/presentation/pages/explore_page.dart';
import '../../../home/presentation/home_presentation_imports.dart';
import '../../../library/presentation/library_presentation_imports.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../review/presentation/review_presentation_imports.dart';
import '../const/main_nav_items.dart';
import '../cubit/main_navigation_cubit.dart';

class MainPage extends StatelessWidget {
  final VoidCallback onSettings;

  const MainPage({super.key, required this.onSettings});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainNavigationCubit, int>(
      builder: (context, currentIndex) {
        final navigationCubit = context.read<MainNavigationCubit>();
        final libraryCubit = context.read<LibraryCubit>();
        return Scaffold(
          resizeToAvoidBottomInset: true,
          floatingActionButton: CustomBottomNavBar(
            model: CustomBottomNavBarModel(
              items: MainNavItems.items,
              currentIndex: currentIndex,
              onTap: (index) =>
                  navigationCubit.selectTab(index, libraryCubit: libraryCubit),
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          body: Stack(
            fit: StackFit.expand,
            children: [
              IndexedStack(
                index: currentIndex,
                children: [
                  HomePage(
                    onSeeAllReading: () =>
                        navigationCubit.showReadingShelf(libraryCubit),
                  ),
                  const ExplorePage(),
                  const LibraryPage(),
                  const ReviewPage(),
                  ProfilePage(onSettings: onSettings),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
