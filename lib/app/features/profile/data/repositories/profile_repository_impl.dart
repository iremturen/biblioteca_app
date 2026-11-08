import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/photo_too_large_exception.dart';
import '../../../../../core/errors/result.dart';
import '../../../../../core/errors/username_taken_exception.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/local/profile_local_data_source.dart';
import '../datasources/profile_data_source.dart';

/// Profil verilerini data source katmanından alıp domain sonucuna dönüştürür.
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._dataSource, this._local);

  final ProfileDataSource _dataSource;
  final ProfileLocalDataSource _local;

  @override
  UserProfile? cachedProfile(String userId) => _local.read(userId)?.value;

  @override
  Future<void> clearCachedProfile(String userId) => _local.delete(userId);

  @override
  Future<Result<UserProfile>> loadProfile() =>
      _remembered(_dataSource.loadProfile);

  @override
  Future<Result<UserProfile>> createProfile({
    required String firstName,
    required String lastName,
    required String username,
  }) {
    return _remembered(
      () => _dataSource.createProfile(
        firstName: firstName,
        lastName: lastName,
        username: username,
      ),
    );
  }

  @override
  Future<Result<UserProfile>> updateProfile({
    required String firstName,
    required String lastName,
    required String username,
    String? bio,
  }) {
    return _remembered(
      () => _dataSource.updateProfile(
        firstName: firstName,
        lastName: lastName,
        username: username,
        bio: bio,
      ),
    );
  }

  @override
  Future<Result<UserProfile>> updatePhoto(Uint8List bytes) {
    return _remembered(() => _dataSource.updatePhoto(bytes));
  }

  @override
  Future<Result<UserProfile>> updateAnnualReadingGoal(int goal) =>
      _remembered(() => _dataSource.updateAnnualReadingGoal(goal));

  @override
  Future<Result<Unit>> deleteAccountData() {
    return _guard(() async {
      await _dataSource.deleteAccountData();
      return const Unit();
    });
  }

  Future<Result<UserProfile>> _remembered(
    Future<UserProfile> Function() action,
  ) {
    return _guard(() async {
      final profile = await action();
      await _remember(profile);
      return profile;
    });
  }

  Future<void> _remember(UserProfile profile) async {
    final userId = _dataSource.currentUserId;
    if (userId == null) return;
    await _local.write(userId, profile);
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success<T>(await action());
    } on PhotoTooLargeException {
      return Error<T>(const PhotoTooLargeFailure());
    } on UsernameTakenException {
      return Error<T>(const UsernameTakenFailure());
    } on FirebaseAuthException catch (error) {
      return Error<T>(_mapAuth(error));
    } on FirebaseException catch (error) {
      return Error<T>(_mapFirebase(error));
    } catch (_) {
      return Error<T>(const UnknownFailure());
    }
  }

  Failure _mapAuth(FirebaseAuthException error) {
    return switch (error.code) {
      'network-request-failed' => const NetworkFailure(),
      'no-current-user' => const UnauthenticatedFailure(),
      _ => const UnknownFailure(),
    };
  }

  Failure _mapFirebase(FirebaseException error) {
    return switch (error.code) {
      'unavailable' ||
      'network-request-failed' ||
      'deadline-exceeded' ||
      'retry-limit-exceeded' => const NetworkFailure(),
      'permission-denied' => const PermissionDeniedFailure(),
      _ => const UnknownFailure(),
    };
  }
}
