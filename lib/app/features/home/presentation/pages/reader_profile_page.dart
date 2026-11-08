import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../../../../common/widgets/status_message.dart';
import '../cubit/community_cubit.dart';
import '../widgets/reader_profile_content.dart';

class ReaderProfilePage extends StatelessWidget {
  const ReaderProfilePage({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CommunityCubit, CommunityState>(
        builder: (context, state) {
          final cubit = context.read<CommunityCubit>();
          final views = <CommunityReaderStatus, Widget>{
            CommunityReaderStatus.initial: CustomScaffold(
              body: Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.large.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            CommunityReaderStatus.loading: CustomScaffold(
              body: Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.large.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            CommunityReaderStatus.failure: CustomScaffold(
              appBar: const CustomAppBar(
                model: CustomAppBarModel(
                  showBackButton: true,
                  showDivider: true,
                ),
              ),
              body: StatusMessage(
                message: cubit.readerProfileErrorMessage,
                onRetry: cubit.loadReaderProfile,
              ),
            ),
            CommunityReaderStatus.success: ReaderProfileContent(cubit: cubit),
          };
          return views[state.readerStatus]!;
        },
      );
}
