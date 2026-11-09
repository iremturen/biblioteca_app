part of '../home_presentation_imports.dart';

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
