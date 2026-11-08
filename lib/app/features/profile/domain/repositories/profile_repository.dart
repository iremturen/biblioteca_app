import 'dart:typed_data';

import '../../../../../core/errors/result.dart';
import '../models/user_profile.dart';

/// Profil verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class ProfileRepository {
  UserProfile? cachedProfile(String userId);

  Future<void> clearCachedProfile(String userId);

  Future<Result<UserProfile>> loadProfile();

  Future<Result<UserProfile>> createProfile({
    required String firstName,
    required String lastName,
    required String username,
  });

  Future<Result<UserProfile>> updateProfile({
    required String firstName,
    required String lastName,
    required String username,
    String? bio,
  });

  Future<Result<UserProfile>> updatePhoto(Uint8List bytes);

  Future<Result<UserProfile>> updateAnnualReadingGoal(int goal);

  Future<Result<Unit>> deleteAccountData();
}
