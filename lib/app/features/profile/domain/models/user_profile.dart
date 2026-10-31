import 'dart:typed_data';

class UserProfile {
  const UserProfile({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.hasDisplayName,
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
  final Uint8List? photoBytes;
  final bool emailVerified;
  final DateTime? memberSince;
  final int? annualReadingGoal;
}
