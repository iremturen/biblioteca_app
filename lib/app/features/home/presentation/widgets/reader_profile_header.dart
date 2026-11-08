import 'package:flutter/material.dart';

import '../../../profile/presentation/profile_presentation_imports.dart';
import '../cubit/community_cubit.dart';

class ReaderProfileHeader extends StatelessWidget {
  const ReaderProfileHeader({super.key, required this.cubit});

  final CommunityCubit cubit;

  @override
  Widget build(BuildContext context) => ProfileHeader(
    model: ProfileHeaderModel(
      state: ProfileState(
        firstName: cubit.readerFirstName,
        lastName: cubit.readerLastName,
        username: cubit.profile!.username,
        photoBytes: cubit.profile!.photoBytes,
      ),
      bioView: cubit.readerHeaderBioView,
      avatarImageView: cubit.readerAvatarImageView,
      avatarDecorationView: cubit.readerAvatarDecorationView,
      avatarTapView: cubit.readerAvatarTapView,
      goalProgressView: ProfileGoalProgressView.inProgress,
      reviewCount: cubit.readerReviewBooks.length,
      bookCount: cubit.state.readerBooks.length,
      goalCount: 0,
      finishedThisYear: cubit.readerFinishedThisYear,
      year: cubit.readerCurrentYear,
      goalView: ProfileHeaderGoalView.hidden,
    ),
  );
}
