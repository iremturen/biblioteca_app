import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/scroll_to_top_button.dart';
import '../../../../common/widgets/status_message.dart';
import '../../domain/models/author_reference.dart';
import '../cubit/author_detail_cubit.dart';
import '../cubit/author_detail_state.dart';
import '../widgets/author_detail_content.dart';

class AuthorDetailPage extends StatefulWidget {
  const AuthorDetailPage({super.key, required this.reference});

  final AuthorReference reference;

  @override
  State<AuthorDetailPage> createState() => _AuthorDetailPageState();
}

class _AuthorDetailPageState extends State<AuthorDetailPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: Stack(
        children: [
          Center(
            child: SizedBox(
              width: DeviceSize.contentWidth(context),
              child: BlocBuilder<AuthorDetailCubit, AuthorDetailState>(
                builder: (context, state) {
                  if (state.author == null &&
                      state.status == AuthorDetailStatus.loading) {
                    return Center(
                      child: CustomLoading(
                        model: CustomLoadingModel(
                          size: AppLoadingSize.large.value,
                          color: AppColors.primary,
                        ),
                      ),
                    );
                  }
                  if (state.author == null &&
                      state.status == AuthorDetailStatus.failure) {
                    return StatusMessage(
                      message:
                          state.errorMessage ?? AppStrings.authorDetailFailed,
                      onRetry: () =>
                          context.read<AuthorDetailCubit>().retryAuthor(),
                    );
                  }
                  return AuthorDetailContent(
                    state: state,
                    scrollController: _scrollController,
                  );
                },
              ),
            ),
          ),
          Positioned(
            right: AppSpacing.large.value,
            bottom: AppSpacing.large.value,
            child: ScrollToTopButton(
              onPressed: () {
                if (!_scrollController.hasClients) return;
                _scrollController.animateTo(
                  0,
                  duration: const Duration(
                    milliseconds: AppSizes.scrollToTopAnimationMilliseconds,
                  ),
                  curve: Curves.easeOutCubic,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
