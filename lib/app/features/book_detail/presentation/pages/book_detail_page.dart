import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/navigation/author_navigation.dart';
import '../cubit/book_detail_cubit.dart';
import '../cubit/book_detail_state.dart';
import '../widgets/book_detail_content.dart';

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key, required this.workId, this.summary});

  final String workId;
  final BookSummary? summary;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: BlocBuilder<BookDetailCubit, BookDetailState>(
            builder: (context, state) {
              if (state.summary == null &&
                  state.status == BookDetailStatus.loading) {
                return Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(
                      size: AppLoadingSize.large.value,
                      color: AppColors.primary,
                    ),
                  ),
                );
              }
              if (state.summary == null &&
                  state.status == BookDetailStatus.failure) {
                return StatusMessage(
                  message: state.errorMessage ?? AppStrings.bookDetailFailed,
                  onRetry: () => _load(context),
                );
              }
              return BookDetailContent(
                state: state,
                onRetry: () => _load(context),
                onAuthorSelected: context.openAuthorDetail,
              );
            },
          ),
        ),
      ),
    );
  }

  void _load(BuildContext context) {
    context.read<BookDetailCubit>().load(workId, summary: summary);
  }

}
