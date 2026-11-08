import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/onboarding/data/services/onboarding_preferences_service.dart';
import '../features/profile/data/services/reading_goal_preferences_service.dart';
import '../../core/services/json_cache_store.dart';
import '../features/auth/data/datasources/firebase_auth_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/cubit/auth_cubit.dart';
import '../features/explore/data/datasources/explore_data_source.dart';
import '../features/explore/data/datasources/local/explore_local_data_source.dart';
import '../features/explore/data/datasources/remote/explore_remote_data_source.dart';
import '../features/explore/data/repositories/explore_repository_impl.dart';
import '../features/explore/domain/repositories/explore_repository.dart';
import '../features/explore/presentation/cubit/explore_cubit.dart';
import '../features/explore/data/datasources/open_library_rate_limit_interceptor.dart';
import '../features/book_detail/data/datasources/book_detail_data_source.dart';
import '../features/book_detail/data/datasources/remote/book_detail_remote_data_source.dart';
import '../features/book_detail/data/repositories/book_detail_repository_impl.dart';
import '../features/book_detail/domain/repositories/book_detail_repository.dart';
import '../features/book_detail/presentation/cubit/book_detail_cubit.dart';
import '../features/author_detail/data/datasources/author_detail_data_source.dart';
import '../features/author_detail/data/datasources/remote/author_detail_remote_data_source.dart';
import '../features/author_detail/data/repositories/author_detail_repository_impl.dart';
import '../features/author_detail/domain/models/author_reference.dart';
import '../features/author_detail/domain/repositories/author_detail_repository.dart';
import '../features/author_detail/presentation/cubit/author_detail_cubit.dart';
import '../features/library/data/datasources/library_remote_data_source.dart';
import '../features/library/data/datasources/local/library_local_data_source.dart';
import '../features/library/data/repositories/library_repository_impl.dart';
import '../features/library/domain/repositories/library_repository.dart';
import '../features/library/presentation/cubit/library_cubit.dart';
import '../features/review/data/datasources/review_remote_data_source.dart';
import '../features/review/data/repositories/review_repository_impl.dart';
import '../features/review/domain/repositories/review_repository.dart';
import '../features/review/presentation/cubit/review_cubit.dart';
import '../features/main/presentation/cubit/main_navigation_cubit.dart';
import '../features/home/presentation/cubit/community_cubit.dart';
import '../features/review/domain/models/reader_profile_preview.dart';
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
  // Yerel ayarları ve önbelleği başlat.
  final sharedPreferences = await SharedPreferences.getInstance();
  final onboardingPreferences = OnboardingPreferencesService(sharedPreferences);
  final readingGoalPreferences = ReadingGoalPreferencesService(
    sharedPreferences,
  );
  await _discardOrphanedAuthSession(sharedPreferences, onboardingPreferences);

  await Hive.initFlutter();
  final apiCacheBox = await Hive.openBox<String>('api_cache');
  final retiredAuthorCacheKeys = apiCacheBox.keys
      .whereType<String>()
      .where(
        (key) =>
            key.startsWith('author_detail_') || key.startsWith('author_works_'),
      )
      .toList();
  await apiCacheBox.deleteAll(retiredAuthorCacheKeys);

  getIt.registerLazySingleton<JsonCacheStore>(
    () => JsonCacheStore(apiCacheBox),
  );
  getIt.registerSingleton<OnboardingPreferencesService>(onboardingPreferences);
  getIt.registerSingleton<ReadingGoalPreferencesService>(
    readingGoalPreferences,
  );

  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  // Kullanıcının kitaplığı veri katmanlarını kaydet.
  getIt.registerLazySingleton<LibraryRemoteDataSource>(
    () => LibraryRemoteDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<LibraryLocalDataSource>(
    () => LibraryLocalDataSource(getIt<JsonCacheStore>()),
  );
  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(
      getIt<LibraryRemoteDataSource>(),
      getIt<LibraryLocalDataSource>(),
    ),
  );

  // Profil ve kimlik doğrulama katmanlarını birbirine bağla.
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
      libraryRepository: getIt<LibraryRepository>(),
    ),
  );
  // Ekranlarda kullanılacak Cubit'leri kaydet.
  getIt.registerSingleton<ProfileCubit>(
    ProfileCubit(
      getIt<ProfileRepository>(),
      getIt<ReadingGoalPreferencesService>(),
      userId: getIt<AuthRepository>().currentUser?.id,
    ),
  );

  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(
      getIt<OnboardingPreferencesService>(),
      getIt<ReadingGoalPreferencesService>(),
    ),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>(), getIt<ProfileRepository>()),
  );
  getIt.registerFactory<MainNavigationCubit>(
    () => MainNavigationCubit(getIt<LibraryCubit>()),
  );

  // Explore için HTTP istemcisini ve veri katmanlarını kaydet.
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

  // Kitap detayı veri katmanlarını kaydet.
  getIt.registerLazySingleton<BookDetailRemoteDataSource>(
    () => BookDetailRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<BookDetailDataSource>(
    () => BookDetailDataSource(getIt<BookDetailRemoteDataSource>()),
  );
  getIt.registerLazySingleton<BookDetailRepository>(
    () => BookDetailRepositoryImpl(getIt<BookDetailDataSource>()),
  );
  getIt.registerFactory<BookDetailCubit>(
    () => BookDetailCubit(
      getIt<BookDetailRepository>(),
      getIt<ReviewRepository>(),
    ),
  );

  // Yazar detayı veri katmanlarını kaydet.
  getIt.registerLazySingleton<AuthorDetailRemoteDataSource>(
    () => AuthorDetailRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<AuthorDetailDataSource>(
    () => AuthorDetailDataSource(getIt<AuthorDetailRemoteDataSource>()),
  );
  getIt.registerLazySingleton<AuthorDetailRepository>(
    () => AuthorDetailRepositoryImpl(getIt<AuthorDetailDataSource>()),
  );
  getIt.registerFactoryParam<AuthorDetailCubit, AuthorReference, void>(
    (reference, _) =>
        AuthorDetailCubit(getIt<AuthorDetailRepository>(), reference),
  );

  getIt.registerFactory<LibraryCubit>(
    () => LibraryCubit(
      getIt<LibraryRepository>(),
      userIds: getIt<AuthRepository>().userIds,
    ),
  );

  // Kitap değerlendirmeleri veri katmanlarını kaydet.
  getIt.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(getIt<ReviewRemoteDataSource>()),
  );
  getIt.registerFactoryParam<CommunityCubit, ReaderProfilePreview?, void>(
    (profile, _) => CommunityCubit(
      getIt<ReviewRepository>(),
      getIt<LibraryRepository>(),
      profile,
    ),
  );
  getIt.registerFactory<ReviewCubit>(
    () => ReviewCubit(getIt<ReviewRepository>()),
  );

  // Ayarlar veri katmanlarını kaydet.
  getIt.registerLazySingleton<SettingsDataSource>(
    () => SettingsDataSource(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(
      getIt<SettingsDataSource>(),
      getIt<ProfileRepository>(),
      getIt<ReadingGoalPreferencesService>(),
      libraryRepository: getIt<LibraryRepository>(),
    ),
  );
  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<SettingsRepository>()),
  );
}

Future<void> _discardOrphanedAuthSession(
  SharedPreferences sharedPreferences,
  OnboardingPreferencesService onboardingPreferences,
) async {
  final installationInitialized =
      sharedPreferences.getBool(_installationInitializedKey) ?? false;
  if (installationInitialized) return;

  // Yeniden kurulumda kalmış olabilecek eski oturumu temizle.
  if (!onboardingPreferences.onboardingCompleted) {
    if (FirebaseAuth.instance.currentUser != null) {
      await FirebaseAuth.instance.signOut();
    }
    await sharedPreferences.clear();
  }
  await sharedPreferences.setBool(_installationInitializedKey, true);
}
