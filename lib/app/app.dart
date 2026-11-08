import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/utils/app_frame.dart';
import '../core/widgets/keyboard_dismiss.dart';
import 'common/constants/app_strings.dart';
import 'di/injection_container_imports.dart';
import 'features/library/presentation/cubit/library_cubit.dart';
import 'features/home/presentation/cubit/community_cubit.dart';
import 'features/review/presentation/cubit/review_cubit.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

/// Uygulamanın kök widget ağacını, tema ve genel sağlayıcılarla kurar.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LibraryCubit>(create: (_) => getIt<LibraryCubit>()),
        BlocProvider<ReviewCubit>(create: (_) => getIt<ReviewCubit>()),
        BlocProvider<CommunityCubit>(
          create: (_) => getIt<CommunityCubit>(param1: null)..watchHomeFeed(),
        ),
      ],
      child: MaterialApp.router(
        title: AppStrings.appTitle,
        debugShowCheckedModeBanner: AppFrame.showDebugBanner,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
        builder: (context, child) => AppFrame.lockTextScale(
          child: KeyboardDismiss(child: child ?? const SizedBox.shrink()),
        ),
      ),
    );
  }
}
