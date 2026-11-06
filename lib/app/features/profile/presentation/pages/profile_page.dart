import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback onSettings;

  const ProfilePage({super.key, required this.onSettings});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomScaffold(
      constrainBody: true,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: AppStrings.profileTitle,
          centerTitle: true,
          showDivider: true,
          actions: [
            CustomIcon(
              model: CustomIconModel(
                icon: CupertinoIcons.settings,
                size: AppFontSize.extraLarge.value,
                color: colorScheme.onSurface,
                tooltip: AppStrings.settingsTitle,
                onPressed: () {
                  onSettings();
                },
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.large.value),
          child: const SizedBox.shrink(),
        ),
      ),
    );
  }
}
