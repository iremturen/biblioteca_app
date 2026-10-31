import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/photo_too_large_exception.dart';
import '../../../../../core/errors/result.dart';
import '../../../../../core/errors/username_taken_exception.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._dataSource);

  final ProfileDataSource _dataSource;

  @override
  Future<Result<UserProfile>> loadProfile() {
    return _guard(_dataSource.loadProfile);
  }

  @override
  Future<Result<UserProfile>> createProfile({
    required String firstName,
    required String lastName,
    required String username,
  }) {
    return _guard(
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
  }) {
    return _guard(
      () => _dataSource.updateProfile(
        firstName: firstName,
        lastName: lastName,
        username: username,
      ),
    );
  }

  @override
  Future<Result<UserProfile>> updatePhoto(Uint8List bytes) {
    return _guard(() => _dataSource.updatePhoto(bytes));
  }

  @override
  Future<Result<UserProfile>> updateAnnualReadingGoal(int goal) =>
      _guard(() => _dataSource.updateAnnualReadingGoal(goal));

  @override
  Future<Result<Unit>> deleteAccountData() {
    return _guard(() async {
      await _dataSource.deleteAccountData();
      return const Unit();
    });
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
