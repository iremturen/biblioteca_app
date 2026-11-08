import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_app_bar_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_scaffold.dart';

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
          title: title,
          centerTitle: true,
          showBackButton: true,
          showDivider: true,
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
                  for (final section in sections)
                    Column(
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
