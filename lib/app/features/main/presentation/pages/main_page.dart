part of '../main_presentation_imports.dart';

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
