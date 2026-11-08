part of '../review_presentation_imports.dart';

class ReviewBookNote extends StatelessWidget {
  const ReviewBookNote({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) => <ReviewBookNoteView, Widget>{
    ReviewBookNoteView.hidden: const SizedBox.shrink(),
    ReviewBookNoteView.visible: CustomText(
      model: CustomTextModel(
        text: book.note ?? '',
        maxLines: AppSizes.reviewNoteMaxLines,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.warmGray,
          height: AppSizes.reviewNoteLineHeight,
        ),
      ),
    ),
  }[context.read<ReviewCubit>().noteView(book)]!;
}
