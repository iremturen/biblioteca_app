part of '../book_detail_presentation_imports.dart';

class BookDetailSection extends StatelessWidget {
  const BookDetailSection({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.small.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: title,
          fontSize: AppFontSize.large.value,
          fontWeight: AppFontWeight.bold.value,
        ),
      ),
      child,
    ],
  );
}
