part of '../review_presentation_imports.dart';

class ReviewErrorBanner extends StatelessWidget {
  const ReviewErrorBanner({
    super.key,
    required this.view,
    required this.message,
  });

  final ReviewErrorView view;
  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.large.value,
      AppSpacing.medium.value,
      AppSpacing.large.value,
      0,
    ),
    child: <ReviewErrorView, Widget>{
      ReviewErrorView.hidden: const SizedBox.shrink(),
      ReviewErrorView.visible: CustomText(
        model: CustomTextModel(
          text: message,
          style: const TextStyle(color: AppColors.terracotta),
        ),
      ),
    }[view]!,
  );
}
