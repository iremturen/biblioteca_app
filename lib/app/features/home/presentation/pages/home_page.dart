import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          backgroundColor: theme.colorScheme.primary,
          actions: [
            CustomIcon(
              model: CustomIconModel(
                size: AppSizes.appBarNotificaitonIconSize,
                icon: CupertinoIcons.bell,
                color: theme.colorScheme.surface,
                tooltip: AppStrings.notifications,
                onPressed: () {},
              ),
            ),
          ],
          titleWidget: CustomText(
            model: CustomTextModel(
              text: AppStrings.appTitle,
              fontSize: AppFontSize.extraLarge.value,
              color: theme.colorScheme.surface,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: const Center(
        child: CustomText(model: CustomTextModel(text: AppStrings.homeTitle)),
      ),
    );
  }
}
