import 'package:flutter/material.dart';

import '../../../profile/presentation/cubit/profile_state.dart';
import '../../../profile/presentation/widgets/profile_header.dart';
import '../cubit/community_cubit.dart';

class ReaderProfileHeader extends StatelessWidget {
  const ReaderProfileHeader({super.key, required this.cubit});

  final CommunityCubit cubit;

  @override
  Widget build(BuildContext context) => ProfileHeader(
    state: ProfileState(
      firstName: cubit.readerFirstName,
      lastName: cubit.readerLastName,
      username: cubit.profile!.username,
      photoBytes: cubit.profile!.photoBytes,
    ),
    reviewCount: cubit.readerReviewBooks.length,
    bookCount: cubit.state.readerBooks.length,
    goalCount: 0,
    finishedThisYear: cubit.readerFinishedThisYear,
    year: cubit.readerCurrentYear,
    showGoal: false,
  );
}
