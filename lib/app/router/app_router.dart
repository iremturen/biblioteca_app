import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:biblioteca/app/features/onboarding/data/services/onboarding_preferences_service.dart';
import 'package:biblioteca/app/features/profile/data/services/reading_goal_preferences_service.dart';
import '../di/injection_container.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/auth_presentation_imports.dart';
import '../features/explore/presentation/cubit/explore_cubit.dart';
import '../features/explore/presentation/constants/explore_categories.dart';
import '../features/explore/presentation/pages/category_books_page.dart';
import '../features/explore/domain/models/explore_category.dart';
import '../features/book_detail/presentation/cubit/book_detail_cubit.dart';
import '../features/book_detail/presentation/book_detail_presentation_imports.dart';
import '../features/author_detail/domain/models/author_reference.dart';
import '../features/author_detail/presentation/cubit/author_detail_cubit.dart';
import '../features/author_detail/presentation/author_detail_presentation_imports.dart';
import '../common/domain/models/book_summary.dart';
import '../common/pages/privacy_policy_page.dart';
import '../common/pages/terms_of_use_page.dart';
import '../common/pages/help_center_page.dart';
import '../common/pages/contact_page.dart';
import '../features/main/presentation/cubit/main_navigation_cubit.dart';
import '../features/main/presentation/pages/main_page.dart';
import '../features/library/presentation/cubit/library_cubit.dart';
import '../features/home/presentation/cubit/community_cubit.dart';
import '../features/home/presentation/pages/community_page.dart';
import '../features/home/presentation/pages/reader_profile_page.dart';
import '../features/review/domain/models/reader_profile_preview.dart';
import '../features/profile/domain/repositories/profile_repository.dart';
import '../features/profile/presentation/profile_presentation_imports.dart';
import '../features/settings/presentation/cubit/settings_cubit.dart';
import '../features/settings/presentation/settings_presentation_imports.dart';
import '../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../features/onboarding/presentation/onboarding_presentation_imports.dart';
import '../common/constants/app_routes.dart';
import '../common/constants/app_strings.dart';

/// Uygulama rotalarını, sayfa sağlayıcılarını ve erişim yönlendirmelerini tanımlar.
abstract final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    redirect: (context, state) {
      final onboardingCompleted =
          getIt<OnboardingPreferencesService>().onboardingCompleted;
      final user = getIt<AuthRepository>().currentUser;
      final isAuthenticated = user != null && user.emailVerified;
      final location = state.matchedLocation;
      final isOnboarding = location == AppRoutes.onboarding;
      final isReadingGoalSetup = location == AppRoutes.readingGoalSetup;
      final isHome = location == AppRoutes.home;
      const guestOnlyRoutes = {
        AppRoutes.welcome,
        AppRoutes.signIn,
        AppRoutes.signUp,
      };

      if (!onboardingCompleted && !isOnboarding && !isReadingGoalSetup) {
        return AppRoutes.onboarding;
      }
      if (isAuthenticated && guestOnlyRoutes.contains(location)) {
        return AppRoutes.home;
      }
      if (!isAuthenticated && onboardingCompleted && (isOnboarding || isHome)) {
        return AppRoutes.welcome;
      }
      if (isReadingGoalSetup && user == null) return AppRoutes.welcome;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) {
          final profileCubit = getIt<ProfileCubit>();
          profileCubit.reloadForUser(getIt<AuthRepository>().currentUser?.id);
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<MainNavigationCubit>()),
              BlocProvider(create: (_) => getIt<ExploreCubit>()..load()),
              BlocProvider<ProfileCubit>.value(value: profileCubit),
            ],
            child: MainPage(onSettings: () => context.push(AppRoutes.settings)),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.community,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<CommunityCubit>(param1: null)..load(),
          child: const CommunityPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.readerProfile,
        builder: (context, state) {
          final profile = state.extra;
          final routeUsername = state.pathParameters['username']?.toLowerCase();
          if (profile is! ReaderProfilePreview ||
              profile.username.toLowerCase() != routeUsername) {
            return BlocProvider(
              create: (_) => getIt<CommunityCubit>(param1: null)..load(),
              child: const CommunityPage(),
            );
          }
          return BlocProvider(
            create: (_) =>
                getIt<CommunityCubit>(param1: profile)..loadReaderProfile(),
            child: ReaderProfilePage(
              key: ValueKey(profile.username.toLowerCase()),
            ),
          );
        },
      ),
      GoRoute(
        name: AppRoutes.exploreCategoryBooksName,
        path: AppRoutes.exploreCategoryBooks,
        builder: (context, state) {
          final categoryId = state.pathParameters['categoryId'];
          final category = exploreCategories.firstWhere(
            (item) => item.id == categoryId,
            orElse: () => const ExploreCategory(id: 'unknown', subjectKeys: []),
          );
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    getIt<ExploreCubit>()
                      ..loadCategoryBooks(category.subjectKeys),
              ),
            ],
            child: CategoryBooksPage(category: category),
          );
        },
      ),
      GoRoute(
        name: AppRoutes.bookDetailName,
        path: AppRoutes.bookDetail,
        builder: (context, state) {
          final workId = state.pathParameters['workId']!;
          final summary = state.extra is BookSummary
              ? state.extra! as BookSummary
              : null;
          final ownBook = context
              .read<LibraryCubit>()
              .state
              .books
              .where((book) => book.book.workId == workId)
              .firstOrNull;
          final profile = getIt<ProfileCubit>().state;
          final reviewBook =
              summary ??
              ownBook?.book ??
              BookSummary(workId: workId, title: '', authorNames: const []);
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) {
                  final cubit = getIt<BookDetailCubit>();
                  cubit.load(workId, summary: summary);
                  cubit.loadReviews(
                    workId: workId,
                    book: reviewBook,
                    ownBook: ownBook,
                    username: profile.username,
                    displayName: profile.fullName,
                    photoBytes: profile.photoBytes,
                  );
                  return cubit;
                },
              ),
              BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
            ],
            child: BookDetailPage(workId: workId, summary: summary),
          );
        },
      ),
      GoRoute(
        name: AppRoutes.authorDetailName,
        path: AppRoutes.authorDetail,
        builder: (context, state) {
          final authorId = state.pathParameters['authorId']!;
          final reference = state.extra is AuthorReference
              ? state.extra! as AuthorReference
              : AuthorReference(
                  authorId: authorId,
                  name: AppStrings.authorUnknown,
                );
          return BlocProvider(
            create: (_) => getIt<AuthorDetailCubit>(param1: reference)..load(),
            child: AuthorDetailPage(reference: reference),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<SettingsCubit>()),
              BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
            ],
            child: SettingsPage(
              onSignedOut: () => context.go(AppRoutes.welcome),
            ),
          );
        },
        routes: [
          GoRoute(
            path: 'edit-profile',
            builder: (context, state) => BlocProvider<ProfileCubit>.value(
              value: getIt<ProfileCubit>(),
              child: const EditProfilePage(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.termsOfUse,
        builder: (context, state) => const TermsOfUsePage(),
      ),
      GoRoute(
        path: AppRoutes.privacyPolicy,
        builder: (context, state) => const PrivacyPolicyPage(),
      ),
      GoRoute(
        path: AppRoutes.helpCenter,
        builder: (context, state) => const HelpCenterPage(),
      ),
      GoRoute(
        path: AppRoutes.contact,
        builder: (context, state) => const ContactPage(),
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
        path: AppRoutes.readingGoalSetup,
        builder: (context, state) => BlocProvider(
          create: (_) => OnboardingCubit(
            getIt<OnboardingPreferencesService>(),
            getIt<ReadingGoalPreferencesService>(),
            authRepository: getIt<AuthRepository>(),
            profileRepository: getIt<ProfileRepository>(),
            rememberDeviceGoal: false,
          ),
          child: ReadingGoalSetupPage(
            onCompleted: () => context.go(AppRoutes.home),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: SignInPage(
            onSignUp: () => context.pushReplacement(AppRoutes.signUp),
            onForgotPassword: () => context.push(AppRoutes.forgotPassword),
            onSignedIn: () => context.go(AppRoutes.home),
            onEmailNotVerified: () => context.go(AppRoutes.emailVerification),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: SignUpPage(
            onSignIn: () => context.pushReplacement(AppRoutes.signIn),
            onSignedUp: () =>
                context.go('${AppRoutes.emailVerification}?setupGoal=true'),
            onVerificationEmailFailed: (message) => context.go(
              Uri(
                path: AppRoutes.emailVerification,
                queryParameters: {
                  'setupGoal': 'true',
                  'verificationError': ?message,
                },
              ).toString(),
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.emailVerification,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>()
            ..setInitialVerificationError(
              state.uri.queryParameters['verificationError'],
            ),
          child: EmailVerificationPage(
            email: getIt<AuthRepository>().currentUser?.email ?? '',
            onVerified: () => context.go(
              state.uri.queryParameters['setupGoal'] == 'true'
                  ? AppRoutes.readingGoalSetup
                  : AppRoutes.home,
            ),
            onBackToSignIn: () => context.go(AppRoutes.signIn),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: ForgotPasswordPage(
            onResetLinkSent: () => context.pop(),
            onBackToSignIn: () => context.pop(),
          ),
        ),
      ),
    ],
  );
}
