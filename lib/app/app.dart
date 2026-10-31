import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/constants/app_strings.dart';
import 'di/injection_container.dart';
import 'features/library/presentation/cubit/library_cubit.dart';
import 'features/review/presentation/cubit/review_cubit.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LibraryCubit>(
          create: (_) => getIt<LibraryCubit>()..load(),
        ),
        BlocProvider<ReviewCubit>(create: (_) => getIt<ReviewCubit>()),
      ],
      child: MaterialApp.router(
        title: AppStrings.appTitle,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
