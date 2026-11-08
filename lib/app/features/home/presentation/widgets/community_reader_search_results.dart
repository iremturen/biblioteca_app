import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../review/domain/models/reader_profile_preview.dart';
import '../cubit/community_cubit.dart';
import 'community_reader_search_result.dart';

class CommunityReaderSearchResults extends StatelessWidget {
  const CommunityReaderSearchResults({
    super.key,
    required this.readers,
    required this.onReaderSelected,
  });

  final List<ReaderProfilePreview> readers;
  final ValueChanged<ReaderProfilePreview> onReaderSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CommunityCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          model: CustomTextModel(
            text: AppStrings.communityReaders,
            fontSize: AppFontSize.medium.value,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppSpacing.small.value),
        ...<CommunityReaderResultsView, List<Widget>>{
          CommunityReaderResultsView.empty: [
            const CustomText(
              model: CustomTextModel(
                text: AppStrings.communityNoUsers,
                color: AppColors.warmGray,
              ),
            ),
          ],
          CommunityReaderResultsView.list: [
            ...readers.map(
              (reader) => CommunityReaderSearchResult(
                reader: reader,
                displayName: cubit.readerDisplayName(reader),
                hasPhoto: cubit.readerHasPhoto(reader),
                onTap: () => onReaderSelected(reader),
              ),
            ),
          ],
        }[cubit.readerSearchResultsView]!,
        SizedBox(height: AppSpacing.medium.value),
      ],
    );
  }
}
