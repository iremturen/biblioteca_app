part of '../book_detail_presentation_imports.dart';

class BookDetailSubjects extends StatelessWidget {
  const BookDetailSubjects({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BookDetailCubit, BookDetailState>(
        builder: (context, _) {
          final cubit = context.read<BookDetailCubit>();
          final views = <BookDetailSubjectsView, Widget Function()>{
            BookDetailSubjectsView.empty: () => BookDetailSection(
              title: AppStrings.bookDetailSubjects,
              child: CustomText(
                model: CustomTextModel(
                  text: AppStrings.bookDetailNoSubjects,
                  fontSize: AppFontSize.small.value,
                  color: AppColors.warmGray,
                ),
              ),
            ),
            BookDetailSubjectsView.list: () => BookDetailSection(
              title: AppStrings.bookDetailSubjects,
              child: Wrap(
                spacing: AppSpacing.extraSmall.value,
                runSpacing: AppSpacing.extraSmall.value,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ...cubit.visibleSubjects.map(
                    (subject) => CustomChip(
                      model: CustomChipModel(
                        label: subject,
                        backgroundColor: AppColors.terracotta.withValues(
                          alpha: AppOpacity.subtle.value,
                        ),
                        textColor: AppColors.terracotta,
                        borderColor: AppColors.terracotta,
                        fontSize: AppFontSize.tiny,
                      ),
                    ),
                  ),
                  ...<bool, List<Widget>>{
                    false: const [],
                    true: [
                      CustomTextButton(
                        model: CustomTextButtonModel(
                          text: AppStrings.bookDetailShowAllSubjects,
                          onPressed: () => AppBottomSheet.show<void>(
                            context,
                            title: AppStrings.bookDetailSubjects,
                            color: AppColors.terracotta,
                            opacity: AppOpacity.subtle.value,
                            items: cubit.allSubjects
                                .map(
                                  (subject) =>
                                      AppBottomSheetItem(label: subject),
                                )
                                .toList(growable: false),
                          ),
                          color: AppColors.terracotta,
                          fontSize: AppFontSize.small.value,
                          fontWeight: AppFontWeight.bold.value,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.small.value,
                          ),
                          isCompact: true,
                        ),
                      ),
                    ],
                  }[cubit.hasMoreSubjects]!,
                ],
              ),
            ),
          };
          return views[cubit.subjectsView]!();
        },
      );
}
