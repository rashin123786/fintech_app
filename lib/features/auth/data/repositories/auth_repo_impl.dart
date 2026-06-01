import 'package:fintech_app/features/auth/data/datasources/auth_datasource.dart';

import '../../domain/repositories/auth_repo.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource storage;

  AuthRepositoryImpl(this.storage);

  @override
  Future<void> saveSession(String userId) {
    return storage.saveSession(userId);
  }

  @override
  Future<String?> getSession() {
    return storage.getSession();
  }

  @override
  Future<void> logout() {
    return storage.clearSession();
  }
}
