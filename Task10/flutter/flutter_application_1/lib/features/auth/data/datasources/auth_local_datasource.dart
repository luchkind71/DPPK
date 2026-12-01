import '../../../../core/storage/secure_storage.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCache();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl(this._storage);
  final SecureStorage _storage;

  @override
  Future<void> cacheUser(UserModel user) async {
    await _storage.saveToken(user.id);
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final token = await _storage.getToken();
    if (token == null) return null;
    return UserModel(id: token, email: '', name: '');
  }

  @override
  Future<void> clearCache() async {
    await _storage.clearAll();
  }
}