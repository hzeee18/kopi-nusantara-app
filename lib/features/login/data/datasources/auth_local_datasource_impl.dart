import '../../../../core/storage/local_storage_service.dart';
import '../models/user_model.dart';
import 'auth_local_datasource.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _keyUser = 'auth_user';

  final LocalStorageService _storage;

  AuthLocalDataSourceImpl(this._storage);

  @override
  Future<void> saveSession(UserModel user) async {
    await _storage.setObject(_keyUser, user.toJson());
  }

  @override
  Future<UserModel?> getSession() async {
    final data = _storage.getObject(_keyUser);
    if (data == null) return null;
    return UserModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<void> clearSession() async {
    await _storage.remove(_keyUser);
  }
}
