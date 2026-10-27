import 'package:flutter/material.dart';

import 'common/constants/app_strings.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appTitle,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
