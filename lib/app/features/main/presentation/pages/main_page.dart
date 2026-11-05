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
    final items = MainNavItems.items;

    return BlocBuilder<MainNavigationCubit, int>(
      builder: (context, currentIndex) {
        return BlocListener<MainNavigationCubit, int>(
          listener: (context, index) {
            if (index == 2 || index == 3) {
              final libraryCubit = context.read<LibraryCubit>();
              if (libraryCubit.state.status == LibraryLoadStatus.initial ||
                  libraryCubit.state.status == LibraryLoadStatus.failure) {
                libraryCubit.load();
              }
            }
          },
          child: Scaffold(
            //notum:
            //color: AppColors.background,
            resizeToAvoidBottomInset: true,
            floatingActionButton: CustomBottomNavBar(
              model: CustomBottomNavBarModel(
                items: items,
                currentIndex: currentIndex,
                onTap: context.read<MainNavigationCubit>().selectTab,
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
                      onSeeAllReading: () {
                        context.read<LibraryCubit>().selectFilter(
                          LibraryFilter.reading,
                        );
                        context.read<MainNavigationCubit>().selectTab(2);
                      },
                    ),
                    const ExplorePage(),
                    const LibraryPage(),
                    const ReviewPage(),
                    ProfilePage(onSettings: onSettings),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
