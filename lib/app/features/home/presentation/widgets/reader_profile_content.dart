import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_colors.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import '../../../profile/presentation/profile_presentation_imports.dart';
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
        model: CustomAppBarModel(
          leading: CustomAppBarBackButton(),
          bottom: CustomAppBarDivider(),
        ),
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
            ProfileLibraryTab(
              view: cubit.readerProfileLibraryView,
              shelves: cubit.readerProfileShelves,
            ),
            ProfileReviewsTab(
              books: cubit.readerReviewBooks,
              view: cubit.readerProfileReviewsView,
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
