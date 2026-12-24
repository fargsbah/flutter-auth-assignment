import '../models/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> login(String email, String password);
  Future<AuthUser> register(String name, String email, String password);
  Future<void> requestPasswordReset(String email);
  Future<void> resetPassword(String email, String code, String newPassword);
}
