import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_bottom_nav_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../common/widgets/custom_nav_bar.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../const/main_nav_items.dart';
import '../cubit/main_navigation_cubit.dart';

class MainPage extends StatelessWidget {
  final String? email;
  final String? photoUrl;
  final bool emailVerified;
  final DateTime? memberSince;
  final VoidCallback onSettings;

  const MainPage({
    super.key,
    required this.onSettings,
    this.email,
    this.photoUrl,
    this.emailVerified = false,
    this.memberSince,
  });

  @override
  Widget build(BuildContext context) {
    final items = MainNavItems.items;

    return BlocBuilder<MainNavigationCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          extendBody: true,
          body: IndexedStack(
            index: currentIndex,
            children: [
              const HomePage(),
              for (final item in items.sublist(1, items.length - 1))
                Center(
                  child: CustomText(model: CustomTextModel(text: item.label)),
                ),
              ProfilePage(
                email: email,
                photoUrl: photoUrl,
                emailVerified: emailVerified,
                memberSince: memberSince,
                onSettings: onSettings,
              ),
            ],
          ),
          bottomNavigationBar: CustomBottomNavBar(
            model: CustomBottomNavBarModel(
              items: items,
              currentIndex: currentIndex,
              onTap: context.read<MainNavigationCubit>().selectTab,
            ),
          ),
        );
      },
    );
  }
}
