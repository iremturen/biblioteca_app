part of '../home_presentation_imports.dart';

class HomeSocialFeedHeader extends StatelessWidget {
  const HomeSocialFeedHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Expanded(
        child: CustomText(
          model: CustomTextModel(
            text: AppStrings.homeSocialFeedTitle,
            fontSize: AppFontSize.large.value,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      CustomTextButton(
        model: CustomTextButtonModel(
          text: AppStrings.homeSocialFeedMore,
          onPressed: () => context.push(AppRoutes.community),
          underline: true,
        ),
      ),
    ],
  );
}
