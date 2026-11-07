import 'package:flutter/material.dart';

import '../../../../common/constants/app_sizes.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../library/presentation/cubit/library_state.dart';
import 'profile_library_section.dart';

class ProfileLibraryTab extends StatelessWidget {
  const ProfileLibraryTab({super.key, required this.state});

  final LibraryState state;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: const PageStorageKey('profile-library'),
      slivers: [
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        SliverPadding(
          padding: EdgeInsets.only(
            top: AppSpacing.medium.value,
            bottom:
                AppSizes.navBarContentClearance +
                MediaQuery.viewPaddingOf(context).bottom,
          ),
          sliver: SliverToBoxAdapter(
            child: ProfileLibrarySection(state: state),
          ),
        ),
      ],
    );
  }
}
