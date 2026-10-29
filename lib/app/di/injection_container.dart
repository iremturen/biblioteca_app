import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/preferences_service.dart';
import '../features/auth/data/datasources/firebase_auth_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/cubit/email_verification_cubit.dart';
import '../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../features/auth/presentation/cubit/sign_in_cubit.dart';
import '../features/auth/presentation/cubit/sign_up_cubit.dart';
import '../features/explore/data/datasources/explore_data_source.dart';
import '../features/explore/data/repositories/explore_repository_impl.dart';
import '../features/explore/domain/repositories/explore_repository.dart';
import '../features/explore/presentation/cubit/explore_cubit.dart';
import '../features/main/presentation/cubit/main_navigation_cubit.dart';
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

Future<void> setupDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  getIt.registerSingleton<PreferencesService>(
    PreferencesService(getIt<SharedPreferences>()),
  );

  // Firebase Authentication and Firestore
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  getIt.registerLazySingleton<FirebaseAuthDataSource>(
    () => FirebaseAuthDataSource(getIt<FirebaseAuth>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<FirebaseAuthDataSource>()),
  );

  // Onboarding
  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(getIt<PreferencesService>()),
  );

  // Authentication Cubits
  getIt.registerFactory<SignInCubit>(
    () => SignInCubit(getIt<AuthRepository>()),
  );

  getIt.registerFactory<SignUpCubit>(
    () => SignUpCubit(getIt<AuthRepository>(), getIt<ProfileRepository>()),
  );
  getIt.registerFactory<MainNavigationCubit>(MainNavigationCubit.new);

  // Explore
  getIt.registerLazySingleton<ExploreDataSource>(ExploreDataSource.new);
  getIt.registerLazySingleton<ExploreRepository>(
    () => ExploreRepositoryImpl(getIt<ExploreDataSource>()),
  );
  getIt.registerFactory<ExploreCubit>(
    () => ExploreCubit(getIt<ExploreRepository>()),
  );

  // Profile
  getIt.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSource(getIt<FirebaseAuth>(), getIt<FirebaseFirestore>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(getIt<ProfileDataSource>()),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(getIt<ProfileRepository>()),
  );

  // Settings
  getIt.registerLazySingleton<SettingsDataSource>(
    () => SettingsDataSource(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(
      getIt<SettingsDataSource>(),
      getIt<ProfileRepository>(),
    ),
  );
  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<SettingsRepository>()),
  );
  getIt.registerFactory<EmailVerificationCubit>(
    () => EmailVerificationCubit(getIt<AuthRepository>()),
  );
  getIt.registerFactory<ForgotPasswordCubit>(
    () => ForgotPasswordCubit(getIt<AuthRepository>()),
  );
}
