part of '../../profile_presentation_imports.dart';

class ProfileLibraryShelfRow extends StatelessWidget {
  const ProfileLibraryShelfRow({
    super.key,
    required this.label,
    required this.books,
  });

  final String label;
  final List<LibraryBook> books;

  @override
  Widget build(BuildContext context) {
    final edge = AppSpacing.large.value;
    final textScaler = MediaQuery.textScalerOf(context);
    final textHeight =
        textScaler.scale(AppFontSize.small.value) *
            ProfileLibraryLayoutConstants.textLineHeight +
        textScaler.scale(AppFontSize.tiny.value) *
            ProfileLibraryLayoutConstants.textLineHeight +
        AppSpacing.tiny.value;

    return <bool, Widget>{
      true: const SizedBox.shrink(),
      false: _shelfContent(context, edge, textHeight),
    }[books.isEmpty]!;
  }

  Widget _shelfContent(BuildContext context, double edge, double textHeight) {
    final shelfBooks = LayoutBuilder(
      builder: (context, constraints) {
        final tileWidth =
            (constraints.maxWidth *
                    ProfileLibraryLayoutConstants.tileWidthFactor)
                .clamp(
                  ProfileLibraryLayoutConstants.minTileWidth,
                  ProfileLibraryLayoutConstants.maxTileWidth,
                );
        final tileHeight =
            tileWidth * ProfileLibraryLayoutConstants.coverAspectRatio +
            AppSpacing.small.value +
            textHeight;

        return SizedBox(
          height: tileHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: edge),
            itemCount: books.length,
            separatorBuilder: (_, _) =>
                SizedBox(width: AppSpacing.compact.value),
            itemBuilder: (context, index) => SizedBox(
              width: tileWidth,
              child: ProfileLibraryBookTile(book: books[index]),
            ),
          ),
        );
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.compact.value,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Row(
            spacing: AppSpacing.small.value,
            children: [
              CustomText(
                model: CustomTextModel(
                  text: label,
                  fontSize: AppFontSize.medium.value,
                  fontWeight: AppFontWeight.bold.value,
                ),
              ),
              CustomText(
                model: CustomTextModel(
                  text: '${books.length}',
                  fontSize: AppFontSize.regular.value,
                  color: AppColors.warmGray,
                ),
              ),
            ],
          ),
        ),
        shelfBooks,
      ],
    );
  }
}
