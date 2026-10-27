import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/services/preferences_service.dart';
import '../di/injection_container.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/auth/presentation/pages/welcome_page.dart';
import '../features/auth/presentation/cubit/sign_in_cubit.dart';
import '../features/auth/presentation/cubit/sign_up_cubit.dart';
import '../features/auth/presentation/pages/sign_in_page.dart';
import '../features/auth/presentation/pages/sign_up_page.dart';
import '../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';
import '../common/constants/app_routes.dart';

abstract final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    redirect: (context, state) {
      final onboardingCompleted =
          getIt<PreferencesService>().onboardingCompleted;
      final isOnboarding = state.matchedLocation == AppRoutes.onboarding;
      final isHome = state.matchedLocation == AppRoutes.home;

      if (!onboardingCompleted && !isOnboarding) return AppRoutes.onboarding;
      // Auth gelene kadar Home yerine welcome gösterilir.
      if (onboardingCompleted && (isOnboarding || isHome)) {
        return AppRoutes.welcome;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<OnboardingCubit>(),
          child: OnboardingPage(
            onCompleted: () => context.go(AppRoutes.welcome),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => WelcomePage(
          onSignUp: () => context.push(AppRoutes.signUp),
          onSignIn: () => context.push(AppRoutes.signIn),
        ),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<SignInCubit>(),
          child: SignInPage(
            onSignUp: () => context.pushReplacement(AppRoutes.signUp),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<SignUpCubit>(),
          child: SignUpPage(
            onSignIn: () => context.pushReplacement(AppRoutes.signIn),
          ),
        ),
      ),
    ],
  );
}
