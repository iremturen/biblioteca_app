import 'package:flutter/material.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: AppStrings.navExplore,
          centerTitle: true,
          showDivider: true,
        ),
      ),
    );
  }
}
