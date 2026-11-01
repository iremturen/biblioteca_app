/// Kimlik doğrulama alanında kullanılan temel iş modelidir.
class AuthUser {
  final String id;
  final String email;
  final bool emailVerified;

  const AuthUser({
    required this.id,
    required this.email,
    required this.emailVerified,
  });
}
