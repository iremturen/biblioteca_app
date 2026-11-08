part of 'common_widgets_imports.dart';

class InformationSection {
  const InformationSection({required this.heading, required this.body});

  final String heading;
  final String body;
}

class InformationPage extends StatelessWidget {
  const InformationPage({
    super.key,
    required this.title,
    required this.sections,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<InformationSection> sections;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return CustomScaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: CustomAppBarTitle(text: title),

          centerTitle: true,

          leading: const CustomAppBarBackButton(),

          bottom: const CustomAppBarDivider(),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.large.value),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.large.value,
                children: [
                  <bool, Widget>{
                    true: CustomText(
                      model: CustomTextModel(
                        text: subtitle ?? '',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.warmGray,
                        ),
                      ),
                    ),
                    false: const SizedBox.shrink(),
                  }[subtitle != null]!,
                  ...sections.map(
                    (section) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.small.value,
                      children: [
                        CustomText(
                          model: CustomTextModel(
                            text: section.heading,
                            style: textTheme.titleMedium?.copyWith(
                              fontSize: AppFontSize.medium.value,
                              fontWeight: AppFontWeight.bold.value,
                              color: AppColors.charcoal,
                            ),
                          ),
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text: section.body,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.charcoal,
                              height: 1.55,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
