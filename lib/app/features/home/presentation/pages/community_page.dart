import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../review/domain/models/reader_profile_preview.dart';
import '../cubit/community_cubit.dart';
import '../widgets/community_feed_content.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) => CustomScaffold(
    constrainBody: true,
    appBar: const CustomAppBar(
      model: CustomAppBarModel(
        title: AppStrings.communityTitle,
        centerTitle: true,
        showBackButton: true,
        showDivider: true,
      ),
    ),
    body: SafeArea(
      top: false,
      child: BlocBuilder<CommunityCubit, CommunityState>(
        builder: (context, state) {
          final cubit = context.read<CommunityCubit>();
          final loading = Center(
            child: CustomLoading(
              model: CustomLoadingModel(
                size: AppLoadingSize.large.value,
                color: AppColors.primary,
              ),
            ),
          );
          final feed = CommunityFeedContent(
            onSearchChanged: cubit.onSearchChanged,
            onRefresh: cubit.refresh,
            onReaderSelected: (reader) => _openReader(context, reader),
          );
          final views = <CommunityStatus, Widget>{
            CommunityStatus.initial: loading,
            CommunityStatus.loading: loading,
            CommunityStatus.loadingMore: feed,
            CommunityStatus.success: feed,
            CommunityStatus.empty: feed,
            CommunityStatus.failure: StatusMessage(
              message: cubit.feedErrorMessage,
              onRetry: cubit.load,
            ),
          };
          return views[state.status]!;
        },
      ),
    ),
  );

  void _openReader(BuildContext context, ReaderProfilePreview profile) {
    context.push(
      AppRoutes.readerProfile.replaceFirst(
        ':username',
        Uri.encodeComponent(profile.username),
      ),
      extra: profile,
    );
  }
}
