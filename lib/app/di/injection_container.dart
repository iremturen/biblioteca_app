import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/preferences_service.dart';
import '../../core/services/json_cache_store.dart';
import '../features/auth/data/datasources/firebase_auth_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/cubit/email_verification_cubit.dart';
import '../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../features/auth/presentation/cubit/sign_in_cubit.dart';
import '../features/auth/presentation/cubit/sign_up_cubit.dart';
import '../features/explore/data/datasources/explore_data_source.dart';
import '../features/explore/data/datasources/local/explore_local_data_source.dart';
import '../features/explore/data/datasources/remote/explore_remote_data_source.dart';
import '../features/explore/data/repositories/explore_repository_impl.dart';
import '../features/explore/domain/repositories/explore_repository.dart';
import '../features/explore/presentation/cubit/explore_cubit.dart';
import '../features/explore/data/datasources/open_library_rate_limit_interceptor.dart';
import '../features/book_detail/data/datasources/book_detail_data_source.dart';
import '../features/book_detail/data/datasources/local/book_detail_local_data_source.dart';
import '../features/book_detail/data/datasources/remote/book_detail_remote_data_source.dart';
import '../features/book_detail/data/repositories/book_detail_repository_impl.dart';
import '../features/book_detail/domain/repositories/book_detail_repository.dart';
import '../features/book_detail/presentation/cubit/book_detail_cubit.dart';
import '../features/author_detail/data/datasources/author_detail_data_source.dart';
import '../features/author_detail/data/datasources/local/author_detail_local_data_source.dart';
import '../features/author_detail/data/datasources/remote/author_detail_remote_data_source.dart';
import '../features/author_detail/data/repositories/author_detail_repository_impl.dart';
import '../features/author_detail/domain/models/author_reference.dart';
import '../features/author_detail/domain/repositories/author_detail_repository.dart';
import '../features/author_detail/presentation/cubit/author_detail_cubit.dart';
import '../features/library/data/datasources/library_remote_data_source.dart';
import '../features/library/data/repositories/library_repository_impl.dart';
import '../features/library/domain/repositories/library_repository.dart';
import '../features/library/presentation/cubit/library_cubit.dart';
import '../features/review/data/datasources/review_remote_data_source.dart';
import '../features/review/data/repositories/review_repository_impl.dart';
import '../features/review/domain/repositories/review_repository.dart';
import '../features/review/presentation/cubit/review_cubit.dart';
import '../features/main/presentation/cubit/main_navigation_cubit.dart';
import '../features/profile/data/datasources/local/profile_local_data_source.dart';
import '../features/profile/data/datasources/profile_data_source.dart';
import '../features/profile/domain/repositories/profile_repository.dart';
import '../features/profile/data/repositories/profile_repository_impl.dart';
import '../features/profile/presentation/cubit/profile_cubit.dart';
import '../features/settings/data/datasources/settings_data_source.dart';
import '../features/settings/domain/repositories/settings_repository.dart';
import '../features/settings/data/repositories/settings_repository_impl.dart';
import '../features/settings/presentation/cubit/settings_cubit.dart';
import '../features/onboarding/presentation/cubit/onboarding_cubit.dart';

final GetIt getIt = GetIt.instance;

const _installationInitializedKey = 'installationInitialized';

Future<void> setupDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  final preferencesService = PreferencesService(sharedPreferences);
  await _discardOrphanedAuthSession(sharedPreferences, preferencesService);

  await Hive.initFlutter();
  final apiCacheBox = await Hive.openBox<String>('api_cache');

  getIt.registerLazySingleton<JsonCacheStore>(
    () => JsonCacheStore(apiCacheBox),
  );
  getIt.registerSingleton<PreferencesService>(preferencesService);

  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  getIt.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSource(getIt<FirebaseAuth>(), getIt<FirebaseFirestore>()),
  );
  getIt.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      getIt<ProfileDataSource>(),
      getIt<ProfileLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<FirebaseAuthDataSource>(
    () => FirebaseAuthDataSource(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<FirebaseAuthDataSource>(),
      getIt<ProfileRepository>(),
    ),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      getIt<ProfileRepository>(),
      getIt<PreferencesService>(),
      userId: getIt<AuthRepository>().currentUser?.id,
    ),
  );

  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(getIt<PreferencesService>()),
  );
  getIt.registerFactory<SignInCubit>(
    () => SignInCubit(getIt<AuthRepository>()),
  );
  getIt.registerFactory<SignUpCubit>(
    () => SignUpCubit(getIt<AuthRepository>(), getIt<ProfileRepository>()),
  );
  getIt.registerFactory<EmailVerificationCubit>(
    () => EmailVerificationCubit(getIt<AuthRepository>()),
  );
  getIt.registerFactory<ForgotPasswordCubit>(
    () => ForgotPasswordCubit(getIt<AuthRepository>()),
  );
  getIt.registerFactory<MainNavigationCubit>(MainNavigationCubit.new);

  // Explore
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://openlibrary.org',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: kIsWeb ? null : const Duration(seconds: 10),
        headers: {
          if (!kIsWeb)
            'User-Agent':
                'Biblioteca/1.0 (72929400+iremturen@users.noreply.github.com)',
        },
      ),
    );
    dio.interceptors.add(OpenLibraryRateLimitInterceptor());
    return dio;
  });
  getIt.registerLazySingleton<ExploreDataSource>(
    () => ExploreDataSource(
      getIt<ExploreRemoteDataSource>(),
      getIt<ExploreLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<ExploreRemoteDataSource>(
    () => ExploreRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<ExploreLocalDataSource>(
    () => ExploreLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<ExploreRepository>(
    () => ExploreRepositoryImpl(getIt<ExploreDataSource>()),
  );
  getIt.registerFactory<ExploreCubit>(
    () => ExploreCubit(getIt<ExploreRepository>()),
  );

  // Book detail
  getIt.registerLazySingleton<BookDetailRemoteDataSource>(
    () => BookDetailRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<BookDetailLocalDataSource>(
    () => BookDetailLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<BookDetailDataSource>(
    () => BookDetailDataSource(
      getIt<BookDetailRemoteDataSource>(),
      getIt<BookDetailLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<BookDetailRepository>(
    () => BookDetailRepositoryImpl(getIt<BookDetailDataSource>()),
  );
  getIt.registerFactory<BookDetailCubit>(
    () => BookDetailCubit(getIt<BookDetailRepository>()),
  );

  // Author detail
  getIt.registerLazySingleton<AuthorDetailRemoteDataSource>(
    () => AuthorDetailRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<AuthorDetailLocalDataSource>(
    () => AuthorDetailLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<AuthorDetailDataSource>(
    () => AuthorDetailDataSource(
      getIt<AuthorDetailRemoteDataSource>(),
      getIt<AuthorDetailLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<AuthorDetailRepository>(
    () => AuthorDetailRepositoryImpl(getIt<AuthorDetailDataSource>()),
  );
  getIt.registerFactoryParam<AuthorDetailCubit, AuthorReference, void>(
    (reference, _) =>
        AuthorDetailCubit(getIt<AuthorDetailRepository>(), reference),
  );

  // My Library
  getIt.registerLazySingleton<LibraryRemoteDataSource>(
    () => LibraryRemoteDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(getIt<LibraryRemoteDataSource>()),
  );
  getIt.registerFactory<LibraryCubit>(
    () => LibraryCubit(
      getIt<LibraryRepository>(),
      userIds: getIt<AuthRepository>().userIds,
    ),
  );

  // Reviews for books in the user's library.
  getIt.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(getIt<ReviewRemoteDataSource>()),
  );
  getIt.registerFactory<ReviewCubit>(
    () => ReviewCubit(getIt<ReviewRepository>()),
  );

  // Settings
  getIt.registerLazySingleton<SettingsDataSource>(
    () => SettingsDataSource(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(
      getIt<SettingsDataSource>(),
      getIt<ProfileRepository>(),
      getIt<PreferencesService>(),
    ),
  );
  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<SettingsRepository>()),
  );
}

Future<void> _discardOrphanedAuthSession(
  SharedPreferences sharedPreferences,
  PreferencesService preferencesService,
) async {
  final installationInitialized =
      sharedPreferences.getBool(_installationInitializedKey) ?? false;
  if (installationInitialized) return;

  // Firebase Auth can survive an iOS reinstall through Keychain. When local
  // onboarding state is gone, discard that orphaned session so the app starts
  // as a signed-out installation again. Keep sessions during app upgrades.
  if (!preferencesService.onboardingCompleted) {
    if (FirebaseAuth.instance.currentUser != null) {
      await FirebaseAuth.instance.signOut();
    }
    await sharedPreferences.clear();
  }
  await sharedPreferences.setBool(_installationInitializedKey, true);
}
