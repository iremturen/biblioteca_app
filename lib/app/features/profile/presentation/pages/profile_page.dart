import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_cubit.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/profile_cubit.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_library_tab.dart';
import '../widgets/profile_reviews_tab.dart';
import '../widgets/profile_tab_bar.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback onSettings;

  const ProfilePage({super.key, required this.onSettings});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final year = DateTime.now().year;

    return DefaultTabController(
      length: 2,
      child: CustomScaffold(
        constrainBody: true,
        appBar: CustomAppBar(
          model: CustomAppBarModel(
            title: AppStrings.profileTitle,
            centerTitle: true,
            showDivider: true,
            actions: [
              CustomIcon(
                model: CustomIconModel(
                  icon: CupertinoIcons.settings,
                  size: AppFontSize.extraLarge.value,
                  color: colorScheme.onSurface,
                  tooltip: AppStrings.settingsTitle,
                  onPressed: () {
                    onSettings();
                  },
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, profile) {
            return BlocBuilder<LibraryCubit, LibraryState>(
              builder: (context, library) {
                return NestedScrollView(
                  headerSliverBuilder: (context, _) => [
                    SliverOverlapAbsorber(
                      handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                        context,
                      ),
                      sliver: SliverMainAxisGroup(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.all(AppSpacing.large.value),
                              child: ProfileHeader(
                                state: profile,
                                reviewCount: library.reviewCount,
                                bookCount: library.books.length,
                                goalCount: profile.annualReadingGoal,
                                finishedThisYear: library.finishedBooksInYear(
                                  year,
                                ),
                                year: year,
                              ),
                            ),
                          ),
                          const SliverAppBar(
                            primary: false,
                            pinned: true,
                            toolbarHeight: 0,
                            automaticallyImplyLeading: false,
                            backgroundColor: AppColors.background,
                            surfaceTintColor: Colors.transparent,
                            scrolledUnderElevation: 0,
                            bottom: ProfileTabBar(),
                          ),
                        ],
                      ),
                    ),
                  ],
                  body: TabBarView(
                    children: [
                      ProfileLibraryTab(state: library),
                      ProfileReviewsTab(
                        books: library.reviewBooks,
                        username: profile.username,
                        displayName: profile.fullName,
                        photoBytes: profile.photoBytes,
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
