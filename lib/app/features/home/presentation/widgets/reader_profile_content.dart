import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../../../profile/presentation/widgets/profile_library_tab.dart';
import '../../../profile/presentation/widgets/profile_reviews_tab.dart';
import '../../../profile/presentation/widgets/profile_tab_bar.dart';
import '../cubit/community_cubit.dart';
import 'reader_profile_header.dart';

class ReaderProfileContent extends StatelessWidget {
  const ReaderProfileContent({super.key, required this.cubit});

  final CommunityCubit cubit;

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 2,
    child: CustomScaffold(
      constrainBody: true,
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverOverlapAbsorber(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            sliver: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.large.value),
                    child: ReaderProfileHeader(cubit: cubit),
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
            ProfileLibraryTab(state: cubit.readerLibraryState),
            ProfileReviewsTab(
              books: cubit.readerReviewBooks,
              username: cubit.profile!.username,
              displayName: cubit.profile!.displayName,
              photoBytes: cubit.profile!.photoBytes,
            ),
          ],
        ),
      ),
    ),
  );
}
