import 'dart:typed_data';

import '../../../../common/domain/value_equality.dart';

/// Profil alanında kullanılan temel iş modelidir.
class UserProfile {
  const UserProfile({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.hasDisplayName,
    this.bio = '',
    this.photoBytes,
    this.emailVerified = false,
    this.memberSince,
    this.annualReadingGoal,
  });

  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final bool hasDisplayName;
  final String bio;
  final Uint8List? photoBytes;
  final bool emailVerified;
  final DateTime? memberSince;
  final int? annualReadingGoal;

  @override
  bool operator ==(Object other) {
    return other is UserProfile &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.username == username &&
        other.email == email &&
        other.hasDisplayName == hasDisplayName &&
        other.bio == bio &&
        listEquals(other.photoBytes ?? const [], photoBytes ?? const []) &&
        other.emailVerified == emailVerified &&
        other.memberSince == memberSince &&
        other.annualReadingGoal == annualReadingGoal;
  }

  @override
  int get hashCode => Object.hash(
    firstName,
    lastName,
    username,
    email,
    hasDisplayName,
    bio,
    listHash(photoBytes ?? const []),
    emailVerified,
    memberSince,
    annualReadingGoal,
  );
}
