import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveSession(UserModel user);
  Future<UserModel?> getSession();
  Future<void> clearSession();
}
