import 'dart:convert';
import 'dart:typed_data';

import '../../../../../../core/services/json_cache_store.dart';
import '../../../../../common/utils/json_values.dart';
import '../../../domain/models/user_profile.dart';

/// Profil verilerini yerel önbellekten okur ve yazar.
class ProfileLocalDataSource {
  const ProfileLocalDataSource(this._cacheStore);

  final JsonCacheStore _cacheStore;

  CachedJsonEntry<UserProfile>? read(String userId) {
    return _cacheStore.read(_cacheKey(userId), decode: _decode);
  }

  Future<void> write(String userId, UserProfile profile) {
    return _cacheStore.write(_cacheKey(userId), profile, encode: _encode);
  }

  Future<void> delete(String userId) => _cacheStore.delete(_cacheKey(userId));

  String _cacheKey(String userId) => 'user_profile_${userId}_v1';

  Map<String, Object?> _encode(UserProfile profile) => {
    'firstName': profile.firstName,
    'lastName': profile.lastName,
    'username': profile.username,
    'email': profile.email,
    'hasDisplayName': profile.hasDisplayName,
    'bio': profile.bio,
    'photoBase64': profile.photoBytes == null
        ? null
        : base64Encode(profile.photoBytes!),
    'emailVerified': profile.emailVerified,
    'memberSince': profile.memberSince?.toIso8601String(),
    'annualReadingGoal': profile.annualReadingGoal,
  };

  UserProfile _decode(Map<String, dynamic> json) {
    final username = stringOrEmpty(json['username']);
    return UserProfile(
      firstName: stringOrEmpty(json['firstName']),
      lastName: stringOrEmpty(json['lastName']),
      username: username,
      email: stringOrEmpty(json['email']),
      hasDisplayName: json['hasDisplayName'] is bool
          ? json['hasDisplayName'] as bool
          : username.isNotEmpty,
      bio: stringOrEmpty(json['bio']),
      photoBytes: _decodePhoto(json['photoBase64']),
      emailVerified: json['emailVerified'] == true,
      memberSince: DateTime.tryParse(stringOrEmpty(json['memberSince'])),
      annualReadingGoal: intOrNull(json['annualReadingGoal']),
    );
  }

  Uint8List? _decodePhoto(Object? value) {
    if (value is! String || value.isEmpty) return null;
    try {
      return base64Decode(value);
    } catch (_) {
      return null;
    }
  }
}
